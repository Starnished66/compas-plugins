--[[
Pause After Current plugin.

What it does: enable the mode while a track is playing. The current track
finishes normally; the next track is loaded by the player but immediately
paused, so it stays silent. The user presses Play to start it.

Version 1.2.0 adds a custom Now Playing screen based on the stock HiBy layout,
with a standalone toggle button right next to the native playback-order button.
The button only turns "Pause After Current" on or off. It never changes the
native play order (sequential / repeat all / repeat one / shuffle) - that
button keeps its own native behavior.

Internals: track_started event + toggle_pause(). Native play modes cannot do
this.

Install:
  .plugins/PauseAfterCurrent.lua
  .plugins/PauseAfterCurrent/icon.png
  .plugins/PauseAfterCurrent/layouts/pause_after.xml
  .plugins/PauseAfterCurrent/layouts/pause_after_320x480.xml
  .plugins/PauseAfterCurrent/layouts/pause_after/pause_after_icon.png
Then select "Pause After Current" in Settings > Personalize > Player Layout,
or tap the plugin row in the same menu to apply the layout for this session.
]]

plugin.define({
    id = "org.compasmusic.pause_after_current",
    name = "Pause After Current",
    version = "1.2.2",
    api_min = 19,
})

-- ---------------------------------------------------------------------------
-- Capability checks: older firmware may not have part of the API.
-- ---------------------------------------------------------------------------
local function callable(value)
    -- On the device these are Lua functions; in the lupa test mock Python
    -- callables appear as userdata with __call, which is fine too.
    local kind = type(value)
    return kind == "function" or kind == "userdata"
end

local function fn(name)
    return callable(plugin[name])
end

local function has(name)
    if not fn("has_capability") then return false end
    local ok, value = pcall(plugin.has_capability, name)
    return ok and value == true
end

local function toast(text)
    if fn("show_toast") then pcall(plugin.show_toast, text) end
end

-- ---------------------------------------------------------------------------
-- State: plugin.storage (internal memory), with an ASCII file in .plugins as
-- a fallback. Cyrillic paths do not work with io.open on the firmware.
-- ---------------------------------------------------------------------------
local function sd_root()
    local ok, p = pcall(plugin.sd_root)
    if ok and type(p) == "string" then return p end
    return ""
end

local STATE_PATH = sd_root() .. "/.plugins/.pause_after_current_state"

local function read_state_file()
    local f = io.open(STATE_PATH, "r")
    if not f then return nil end
    local enabled_line = f:read("*l")
    local once_line = f:read("*l")
    f:close()
    if enabled_line == nil then return nil end
    return {
        enabled = enabled_line == "1",
        once = once_line == "1",
    }
end

local function write_state_file(s)
    local tmp = STATE_PATH .. ".tmp"
    local f = io.open(tmp, "w")
    if not f then return false end
    local ok = f:write(s.enabled and "1\n" or "0\n", s.once and "1\n" or "0\n")
    local closed = f:close()
    if not ok or not closed then
        os.remove(tmp)
        return false
    end
    return os.rename(tmp, STATE_PATH) ~= nil
end

local function load_state()
    local stored = nil
    if type(plugin.storage) == "table" and callable(plugin.storage.get) then
        local ok_e, e = pcall(plugin.storage.get, "enabled", nil)
        local ok_o, o = pcall(plugin.storage.get, "once", nil)
        if ok_e and ok_o and e ~= nil then
            stored = {
                enabled = tostring(e) == "1",
                once = (o ~= nil) and (tostring(o) == "1"),
            }
        end
    end
    if not stored then stored = read_state_file() end
    if not stored then stored = { enabled = false, once = false } end
    return stored
end

local state = load_state()

local function save_state()
    if type(plugin.storage) == "table" and callable(plugin.storage.set) then
        pcall(plugin.storage.set, "enabled", state.enabled and "1" or "0")
        pcall(plugin.storage.set, "once", state.once and "1" or "0")
    end
    write_state_file(state)
end

-- armed = true means: the current track should finish, and the next track
-- should be paused as soon as it loads.
local armed = false

-- The plugin may have been reloaded with enabled=true. If something is already
-- playing, treat that track as the current one so the first transition is not
-- missed.
if state.enabled then
    local loaded = false
    if fn("is_playing") then
        local ok, playing = pcall(plugin.is_playing)
        loaded = ok and playing == true
    end
    if not loaded and fn("is_paused") then
        local ok, paused = pcall(plugin.is_paused)
        loaded = ok and paused == true
    end
    armed = loaded
end

-- ---------------------------------------------------------------------------
-- Pause control.
-- ---------------------------------------------------------------------------
local function pause_current()
    if not fn("is_paused") or not fn("is_playing") or not fn("toggle_pause") then
        return false
    end
    local ok_paused, paused = pcall(plugin.is_paused)
    if ok_paused and paused then return true end -- already paused

    local ok_playing, playing = pcall(plugin.is_playing)
    if ok_playing and playing then
        pcall(plugin.toggle_pause)
        local ok_after, after = pcall(plugin.is_paused)
        return ok_after and after == true
    end
    return false -- transitional state, try again later
end

local function pause_with_retry(ticks_left)
    if pause_current() then return end
    if ticks_left <= 0 or not fn("set_interval") then return end
    local handle
    handle = plugin.set_interval(1, function()
        if handle then pcall(plugin.clear_interval, handle) end
        pause_with_retry(ticks_left - 1)
    end)
end

-- ---------------------------------------------------------------------------
-- Quick toggle and the button on the custom player screen.
-- ---------------------------------------------------------------------------
local QUICK_ID = "pause_after_track"
-- A known path from the stock firmware resources: registering with it is
-- reliable. The custom PNG is used only on the player-screen button.
local ICON = "/usr/resource/litegui/theme2/launcher/music.png"

local function sync_quick_toggle()
    if has("ui.quick_toggle") and fn("set_quick_toggle") then
        pcall(plugin.set_quick_toggle, QUICK_ID, state.enabled)
    end
end

-- The player button is an independent toggle. It never reads or changes the
-- native play order.
local BUTTON_ON = "STP"
local BUTTON_OFF = "OFF"

local function sync_player_button()
    if not has("ui.now_playing.set_text") then return end
    local text = state.enabled and BUTTON_ON or BUTTON_OFF
    pcall(plugin.now_playing.set_text, "plugin_pause_after_label", text)
end

local function set_enabled(on, once_override)
    state.enabled = on and true or false
    if once_override ~= nil then state.once = once_override and true or false end
    if state.enabled then
        -- If something is playing (or paused), that track finishes and the
        -- next one is paused. If nothing is loaded, armed=false: the first
        -- track the user starts should play normally.
        local loaded = false
        if fn("is_playing") then
            local ok, playing = pcall(plugin.is_playing)
            loaded = ok and playing == true
        end
        if not loaded and fn("is_paused") then
            local ok, paused = pcall(plugin.is_paused)
            loaded = ok and paused == true
        end
        armed = loaded
    else
        armed = false
    end
    save_state()
    sync_quick_toggle()
    sync_player_button()
end

-- ---------------------------------------------------------------------------
-- Events.
-- ---------------------------------------------------------------------------
local function on(event, callback)
    if fn("on") then pcall(plugin.on, event, callback) end
end

on("track_started", function()
    if not state.enabled then return end

    if not armed then
        -- The user started this track themselves; it should sound.
        -- The next one will be paused.
        armed = true
        return
    end

    -- We got here after the previous track ended naturally.
    armed = false
    pause_with_retry(3)
    if state.once then
        state.enabled = false
        save_state()
        sync_quick_toggle()
        sync_player_button()
    end
end)

-- Pressing Play on the track we paused: it should finish, and the next track
-- should be paused again.
on("resumed", function()
    if state.enabled then armed = true end
end)

on("stopped", function()
    armed = false
end)

-- ---------------------------------------------------------------------------
-- The button on the custom player screen: a plain independent toggle.
-- It never calls get_play_mode() / set_play_mode().
-- ---------------------------------------------------------------------------
local function toggle_pause_after()
    local new_value = not state.enabled
    set_enabled(new_value)
    sync_player_button()
    toast("Pause after current: " .. (new_value and "ON" or "OFF"))
end

if has("ui.player_actions") and fn("register_player_action") then
    pcall(plugin.register_player_action, "pause_after_mode", toggle_pause_after)
end

-- ---------------------------------------------------------------------------
-- Custom player screen.
-- ---------------------------------------------------------------------------
local LAYOUT = {
    id = "org.compasmusic.pause_after_current.layout",
    name = "Pause After Current",
    xml = "PauseAfterCurrent/layouts/pause_after.xml",
}

if has("ui.player_layout_xml") and fn("set_player_layout") then
    -- Top-level call: only adds the layout to the picker.
    pcall(plugin.set_player_layout, LAYOUT)
end

-- ---------------------------------------------------------------------------
-- Settings and quick toggle.
-- ---------------------------------------------------------------------------
local function open_menu()
    local items = {
        {
            type = "toggle",
            label = "Enable mode",
            value = state.enabled,
            on_change = function(value) set_enabled(value) end,
        },
        {
            type = "toggle",
            label = "Only once (not every track)",
            value = state.once,
            on_change = function(value)
                state.once = value and true or false
                save_state()
            end,
        },
        {
            type = "row",
            label = "What it does",
            on_select = function()
                toast("The STP/OFF button next to the order icon only toggles this feature. It does not change the playback order")
            end,
        },
    }
    if fn("show_settings_list") then
        pcall(plugin.show_settings_list, "Pause After Current", items)
    end
end

if fn("register_list_item") then
    pcall(plugin.register_list_item, "playback", "Pause After Current", open_menu)
    if has("ui.player_layout_xml") then
        pcall(plugin.register_list_item, "display", "Pause After Current Player", function()
            if not fn("set_player_layout") then return end
            local ok, err = pcall(plugin.set_player_layout, LAYOUT)
            if ok then
                toast("Layout applied. To keep it after a restart, select it in Settings > Personalize > Player Layout")
                sync_player_button()
            else
                toast("Could not apply the layout: " .. tostring(err))
            end
        end, { group = "player_layout" })
    end
end

if has("ui.quick_toggle") and fn("register_quick_toggle") then
    pcall(plugin.register_quick_toggle, QUICK_ID, "Pause", function(value)
        set_enabled(value)
    end, {
        icon = ICON,
        on_text = "On",
        off_text = "Off",
    })
end

-- The button is recreated when the layout changes, so restore its caption
-- periodically.
if fn("set_interval") then
    pcall(plugin.set_interval, 3, sync_player_button)
end

sync_quick_toggle()
sync_player_button()
