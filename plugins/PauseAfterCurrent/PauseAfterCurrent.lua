-- Pause after the current track, with an optional HiBy-style player layout.
-- Install PauseAfterCurrent.lua in .plugins/ and the assets from store.json
-- in .plugins/PauseAfterCurrent/. Choose the layout in Personalize > Player Layout.
plugin.define({
    id = "org.compasmusic.pause_after_current",
    name = "Pause After Current",
    version = "1.3.0",
    api_min = 19,
})

local T = {
    de = {
        ["Pause After Current"] = "Pause nach diesem Titel",
        ["Enable mode"] = "Modus aktivieren",
        ["Only once (not every track)"] = "Nur einmal (nicht jeden Titel)",
        ["What it does"] = "Funktion",
        ["Finishes the current track, then pauses the next. Playback order stays unchanged."] = "Spielt den aktuellen Titel zu Ende und pausiert den nächsten. Die Reihenfolge bleibt unverändert.",
        ["Pause"] = "Pause",
        ["On"] = "Ein",
        ["Off"] = "Aus",
        ["STP"] = "STP",
        ["OFF"] = "AUS",
    },
    es = {
        ["Pause After Current"] = "Pausa tras la pista actual",
        ["Enable mode"] = "Activar modo",
        ["Only once (not every track)"] = "Solo una vez (no cada pista)",
        ["What it does"] = "Cómo funciona",
        ["Finishes the current track, then pauses the next. Playback order stays unchanged."] = "Termina la pista actual y pausa la siguiente. No cambia el orden de reproducción.",
        ["Pause"] = "Pausa",
        ["On"] = "On",
        ["Off"] = "Off",
        ["STP"] = "STP",
        ["OFF"] = "OFF",
    },
    fi = {
        ["Pause After Current"] = "Tauko nykyisen kappaleen jälkeen",
        ["Enable mode"] = "Ota käyttöön",
        ["Only once (not every track)"] = "Vain kerran (ei joka kappaleella)",
        ["What it does"] = "Toiminta",
        ["Finishes the current track, then pauses the next. Playback order stays unchanged."] = "Soittaa nykyisen kappaleen loppuun ja keskeyttää seuraavan. Toistojärjestys ei muutu.",
        ["Pause"] = "Tauko",
        ["On"] = "Käytössä",
        ["Off"] = "Pois käytöstä",
        ["STP"] = "STP",
        ["OFF"] = "EI",
    },
    fr = {
        ["Pause After Current"] = "Pause après le morceau actuel",
        ["Enable mode"] = "Activer le mode",
        ["Only once (not every track)"] = "Une seule fois (pas à chaque morceau)",
        ["What it does"] = "Fonctionnement",
        ["Finishes the current track, then pauses the next. Playback order stays unchanged."] = "Termine le morceau actuel puis met le suivant en pause. L’ordre de lecture reste inchangé.",
        ["Pause"] = "Pause",
        ["On"] = "Activé",
        ["Off"] = "Désactivé",
        ["STP"] = "STP",
        ["OFF"] = "NON",
    },
    it = {
        ["Pause After Current"] = "Pausa dopo il brano attuale",
        ["Enable mode"] = "Attiva modalità",
        ["Only once (not every track)"] = "Solo una volta (non a ogni brano)",
        ["What it does"] = "Come funziona",
        ["Finishes the current track, then pauses the next. Playback order stays unchanged."] = "Termina il brano attuale e mette in pausa il successivo. L’ordine di riproduzione non cambia.",
        ["Pause"] = "Pausa",
        ["On"] = "On",
        ["Off"] = "Off",
        ["STP"] = "STP",
        ["OFF"] = "OFF",
    },
    ja = {
        ["Pause After Current"] = "現在の曲の後で一時停止",
        ["Enable mode"] = "モードを有効にする",
        ["Only once (not every track)"] = "一度だけ（毎曲ではない）",
        ["What it does"] = "機能の説明",
        ["Finishes the current track, then pauses the next. Playback order stays unchanged."] = "現在の曲を最後まで再生し、次の曲を一時停止します。再生順序は変わりません。",
        ["Pause"] = "一時停止",
        ["On"] = "オン",
        ["Off"] = "オフ",
        ["STP"] = "停止",
        ["OFF"] = "切",
    },
    nl = {
        ["Pause After Current"] = "Pauze na huidig nummer",
        ["Enable mode"] = "Modus inschakelen",
        ["Only once (not every track)"] = "Slechts eenmaal (niet elk nummer)",
        ["What it does"] = "Werking",
        ["Finishes the current track, then pauses the next. Playback order stays unchanged."] = "Speelt het huidige nummer uit en pauzeert het volgende. De afspeelvolgorde blijft gelijk.",
        ["Pause"] = "Pauze",
        ["On"] = "Aan",
        ["Off"] = "Uit",
        ["STP"] = "STP",
        ["OFF"] = "UIT",
    },
    pt = {
        ["Pause After Current"] = "Pausa após a faixa atual",
        ["Enable mode"] = "Ativar modo",
        ["Only once (not every track)"] = "Só uma vez (não a cada faixa)",
        ["What it does"] = "Como funciona",
        ["Finishes the current track, then pauses the next. Playback order stays unchanged."] = "Termina a faixa atual e pausa a seguinte. A ordem de reprodução não muda.",
        ["Pause"] = "Pausa",
        ["On"] = "Ligado",
        ["Off"] = "Desligado",
        ["STP"] = "STP",
        ["OFF"] = "NÃO",
    },
    ru = {
        ["Pause After Current"] = "Пауза после текущего трека",
        ["Enable mode"] = "Включить режим",
        ["Only once (not every track)"] = "Только один раз (не каждый трек)",
        ["What it does"] = "Как это работает",
        ["Finishes the current track, then pauses the next. Playback order stays unchanged."] = "Доигрывает текущий трек и ставит следующий на паузу. Порядок воспроизведения не меняется.",
        ["Pause"] = "Пауза",
        ["On"] = "Вкл.",
        ["Off"] = "Выкл.",
        ["STP"] = "СТП",
        ["OFF"] = "ВЫК",
    },
    uk = {
        ["Pause After Current"] = "Пауза після поточного треку",
        ["Enable mode"] = "Увімкнути режим",
        ["Only once (not every track)"] = "Лише раз (не кожен трек)",
        ["What it does"] = "Як це працює",
        ["Finishes the current track, then pauses the next. Playback order stays unchanged."] = "Дограє поточний трек і ставить наступний на паузу. Порядок відтворення не змінюється.",
        ["Pause"] = "Пауза",
        ["On"] = "Увімкнено",
        ["Off"] = "Вимкнено",
        ["STP"] = "СТП",
        ["OFF"] = "ВИК",
    },
    vi = {
        ["Pause After Current"] = "Tạm dừng sau bài hiện tại",
        ["Enable mode"] = "Bật chế độ",
        ["Only once (not every track)"] = "Chỉ một lần (không phải mỗi bài)",
        ["What it does"] = "Cách hoạt động",
        ["Finishes the current track, then pauses the next. Playback order stays unchanged."] = "Phát hết bài hiện tại rồi tạm dừng bài tiếp theo. Thứ tự phát không thay đổi.",
        ["Pause"] = "Dừng",
        ["On"] = "Bật",
        ["Off"] = "Tắt",
        ["STP"] = "STP",
        ["OFF"] = "TẮT",
    },
    zh_CN = {
        ["Pause After Current"] = "当前曲目后暂停",
        ["Enable mode"] = "启用模式",
        ["Only once (not every track)"] = "仅一次（并非每首曲目）",
        ["What it does"] = "功能说明",
        ["Finishes the current track, then pauses the next. Playback order stays unchanged."] = "播放完当前曲目后暂停下一首。播放顺序保持不变。",
        ["Pause"] = "暂停",
        ["On"] = "开启",
        ["Off"] = "关闭",
        ["STP"] = "停",
        ["OFF"] = "关",
    },
}
local function tr(s)
    return plugin.tr(s, T)
end

local state = {
    enabled = plugin.storage.get("enabled", "0") == "1",
    once = plugin.storage.get("once", "0") == "1",
}
local QUICK_ID = "pause_after_track"
local sample
local pending_pause
local pending_timer
local has_progress = plugin.has_capability("playback.progress")

local function save_state()
    plugin.storage.set("enabled", state.enabled and "1" or "0")
    plugin.storage.set("once", state.once and "1" or "0")
end

local function sync_controls()
    plugin.set_quick_toggle(QUICK_ID, state.enabled)
    -- The player retains this value when the layout is rebuilt.
    plugin.now_playing.set_text("plugin_pause_after_label",
        tr(state.enabled and "STP" or "OFF"))
end

local function sample_playback()
    if not state.enabled or plugin.is_paused() then
        sample = nil
        return
    end
    local format = plugin.get_playback_format()
    -- Keep the old sample until track_started; seeks also change the generation.
    if sample and format and sample.generation ~= format.generation
        and (sample.path ~= format.path or os.time() - sample.time <= 4) then return end
    if not plugin.is_playing() then
        if sample and os.time() - sample.time > 4 then sample = nil end
        return
    end
    local duration = plugin.get_duration()
    if duration <= 0 then sample = nil; return end
    sample = {
        position = plugin.get_position(), duration = duration, time = os.time(),
        speed = format and format.playback_speed or 1,
        generation = format and format.generation,
        path = format and format.path,
    }
end

local function clear_pending()
    pending_pause = nil
    if pending_timer then
        plugin.clear_interval(pending_timer)
        pending_timer = nil
    end
end

local function reset_playback()
    sample = nil
    clear_pending()
end

local function pause_pending()
    if not pending_pause then return end
    local format = plugin.get_playback_format()
    local elapsed = os.time() - pending_pause.time
    if not state.enabled or elapsed < 0 or elapsed > 4 or not format
        or format.generation ~= pending_pause.generation or plugin.is_paused() then
        clear_pending()
        return
    end
    if not plugin.is_playing() then return end
    clear_pending()
    plugin.toggle_pause()
    if state.once then
        state.enabled = false
        save_state()
        sync_controls()
    end
end

local function set_enabled(value)
    state.enabled = value == true
    reset_playback()
    sample_playback()
    save_state()
    sync_controls()
end

plugin.on("track_started", function()
    local previous = sample
    reset_playback()
    local elapsed = previous and os.time() - previous.time or -1
    local progress = has_progress and previous and previous.path
        and plugin.get_playback_progress(previous.path)
    -- Two seconds cover rounding, but a late manual skip or unsampled seek can match.
    local ended = previous and elapsed >= 0 and elapsed <= 4
        and not (progress and progress.terminal == "manual_stop")
        and ((progress and progress.terminal == "natural_eof")
            or previous.position + elapsed * previous.speed >= previous.duration - 2)
    if state.enabled and ended then
        local format = plugin.get_playback_format()
        if format and format.generation then
            pending_pause = { generation = format.generation, time = os.time() }
            pause_pending()
            if pending_pause then
                local ok, timer = pcall(plugin.set_interval, 1, pause_pending)
                if ok then pending_timer = timer end
            end
        end
    end
    sample_playback()
end)

plugin.on("paused", reset_playback)
plugin.on("resumed", function()
    reset_playback()
    sample_playback()
end)
plugin.on("stopped", reset_playback)
plugin.on("queue_exhausted", reset_playback)
plugin.on("suspending", reset_playback)
plugin.on("system_resumed", sample_playback)

plugin.register_player_action("pause_after_mode", function()
    set_enabled(not state.enabled)
    plugin.show_toast(tr("Pause After Current") .. ": " .. tr(state.enabled and "On" or "Off"))
end)

plugin.set_player_layout({
    id = "org.compasmusic.pause_after_current.layout",
    name = tr("Pause After Current"),
    xml = "PauseAfterCurrent/layouts/pause_after.xml",
})

local function open_menu()
    plugin.show_settings_list(tr("Pause After Current"), {
        { type = "toggle", label = tr("Enable mode"), value = state.enabled,
          on_change = set_enabled },
        { type = "toggle", label = tr("Only once (not every track)"), value = state.once,
          on_change = function(value)
              state.once = value == true
              save_state()
          end },
        { type = "row", label = tr("What it does"), on_select = function()
              plugin.show_toast(tr("Finishes the current track, then pauses the next. Playback order stays unchanged."))
          end },
    })
end

plugin.register_list_item("playback", tr("Pause After Current"), open_menu)
plugin.register_quick_toggle(QUICK_ID, tr("Pause"), set_enabled, {
    icon = "PauseAfterCurrent/icon.png",
    icon_selected = "PauseAfterCurrent/icon.png",
    value = state.enabled,
    on_text = tr("On"), off_text = tr("Off"),
})

-- Retry here too if the shared timer pool has no room for the one-second timer.
plugin.set_interval(3, function()
    pause_pending()
    sample_playback()
end)
sample_playback()
sync_controls()
