-- Speed & Pitch: Now Playing menu item with two sliders for the whole SD
-- music folder. Pitch needs the playback.pitch capability; older players
-- change speed only.
plugin.define({ id = "compas.speed_pitch", name = "Speed & Pitch", version = "1.0.0", api_min = 16 })

local T = {
    de = { ["Speed & Pitch"] = "Tempo & Tonhöhe", ["Speed (%)"] = "Tempo (%)", ["Pitch (%)"] = "Tonhöhe (%)", ["Reset"] = "Zurücksetzen", ["Not available for this track"] = "Für diesen Titel nicht verfügbar" },
    es = { ["Speed & Pitch"] = "Velocidad y tono", ["Speed (%)"] = "Velocidad (%)", ["Pitch (%)"] = "Tono (%)", ["Reset"] = "Restablecer", ["Not available for this track"] = "No disponible para esta canción" },
    fi = { ["Speed & Pitch"] = "Nopeus ja sävelkorkeus", ["Speed (%)"] = "Nopeus (%)", ["Pitch (%)"] = "Sävelkorkeus (%)", ["Reset"] = "Palauta", ["Not available for this track"] = "Ei käytettävissä tälle kappaleelle" },
    fr = { ["Speed & Pitch"] = "Vitesse et tonalité", ["Speed (%)"] = "Vitesse (%)", ["Pitch (%)"] = "Tonalité (%)", ["Reset"] = "Réinitialiser", ["Not available for this track"] = "Indisponible pour ce titre" },
    it = { ["Speed & Pitch"] = "Velocità e intonazione", ["Speed (%)"] = "Velocità (%)", ["Pitch (%)"] = "Intonazione (%)", ["Reset"] = "Ripristina", ["Not available for this track"] = "Non disponibile per questo brano" },
    ja = { ["Speed & Pitch"] = "速度とピッチ", ["Speed (%)"] = "速度 (%)", ["Pitch (%)"] = "ピッチ (%)", ["Reset"] = "リセット", ["Not available for this track"] = "この曲では使用できません" },
    ko = { ["Speed & Pitch"] = "속도 및 피치", ["Speed (%)"] = "속도 (%)", ["Pitch (%)"] = "피치 (%)", ["Reset"] = "초기화", ["Not available for this track"] = "이 곡에서는 사용할 수 없습니다" },
    nl = { ["Speed & Pitch"] = "Snelheid en toonhoogte", ["Speed (%)"] = "Snelheid (%)", ["Pitch (%)"] = "Toonhoogte (%)", ["Reset"] = "Herstellen", ["Not available for this track"] = "Niet beschikbaar voor dit nummer" },
    pt = { ["Speed & Pitch"] = "Velocidade e tom", ["Speed (%)"] = "Velocidade (%)", ["Pitch (%)"] = "Tom (%)", ["Reset"] = "Repor", ["Not available for this track"] = "Indisponível para esta música" },
    ru = { ["Speed & Pitch"] = "Скорость и тон", ["Speed (%)"] = "Скорость (%)", ["Pitch (%)"] = "Тон (%)", ["Reset"] = "Сбросить", ["Not available for this track"] = "Недоступно для этого трека" },
    uk = { ["Speed & Pitch"] = "Швидкість і тон", ["Speed (%)"] = "Швидкість (%)", ["Pitch (%)"] = "Тон (%)", ["Reset"] = "Скинути", ["Not available for this track"] = "Недоступно для цього треку" },
    vi = { ["Speed & Pitch"] = "Tốc độ và cao độ", ["Speed (%)"] = "Tốc độ (%)", ["Pitch (%)"] = "Cao độ (%)", ["Reset"] = "Đặt lại", ["Not available for this track"] = "Không khả dụng cho bài này" },
    zh_CN = { ["Speed & Pitch"] = "速度与音调", ["Speed (%)"] = "速度 (%)", ["Pitch (%)"] = "音调 (%)", ["Reset"] = "重置", ["Not available for this track"] = "此曲目不可用" },
}
local function tr(s) return plugin.tr(s, T) end

local HAS_PITCH = plugin.has_capability("playback.pitch")
local MIN, MAX, CENTRE = 50, 200, 100 -- percent

local function load_percent(key)
    local v = tonumber(plugin.storage.get(key, tostring(CENTRE)))
    if not v then return CENTRE end
    return math.max(MIN, math.min(MAX, math.floor(v + 0.5)))
end

local speed, pitch = load_percent("speed"), load_percent("pitch")

local pending = false -- saved preference the current track could not take

local function apply()
    local sd = plugin.sd_root()
    local ok
    if speed == CENTRE and pitch == CENTRE then
        ok = plugin.set_playback_speed(nil, 1.0)
    elseif HAS_PITCH then
        ok = plugin.set_playback_speed(sd, speed / 100, pitch / 100)
    else
        ok = plugin.set_playback_speed(sd, speed / 100)
    end
    if not ok and not pending then
        plugin.show_toast(tr("Not available for this track"))
    end
    pending = not ok
end

local function save()
    plugin.storage.set("speed", tostring(speed))
    plugin.storage.set("pitch", tostring(pitch))
    apply()
end

local show
local function slider(label, get, set)
    return { type = "slider", label = label, min = MIN, max = MAX, value = get(),
             on_change = function(v) set(v); save() end }
end

show = function(update)
    local items = { slider(tr("Speed (%)"), function() return speed end, function(v) speed = v end) }
    if HAS_PITCH then
        items[#items + 1] = slider(tr("Pitch (%)"), function() return pitch end, function(v) pitch = v end)
    end
    items[#items + 1] = { type = "row", label = tr("Reset"), on_select = function()
        speed, pitch = CENTRE, CENTRE
        save()
        show(true)
    end }
    plugin.show_settings_list(tr("Speed & Pitch"), items, update and { update = true } or nil)
end

-- At 100%/100% there is nothing to apply, and a reset here would undo another
-- plugin's speed (Audiobooks, Podcasts) every time plugins load.
if speed ~= CENTRE or pitch ~= CENTRE then apply() end
plugin.on("track_started", function()
    if pending then apply() end
end)
if plugin.has_capability("ui.player_menu") then
    plugin.register_list_item("player", tr("Speed & Pitch"), function() show(false) end)
end
