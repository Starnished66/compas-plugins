-- Bit Perfect Toggle: one switch that turns off everything that changes the
-- samples (EQ, mono, crossfeed, balance, ReplayGain, crossfade, MSEB,
-- Soundstage, speed) and restores your own settings when switched off.
plugin.define({ id = "compas.bit_perfect_toggle", name = "Bit Perfect Toggle", version = "1.0.0", api_min = 21 })

--------------------------------------------------------------------------------
-- Translations
--------------------------------------------------------------------------------
local T = {
    de = { ["Paused while Bit Perfect is on"] = "Pausiert, solange Bit Perfect an ist",
        ["Bit Perfect status"] = "Bit-Perfect-Status",
        ["Turns off sound processing and restores your settings when off"] = "Schaltet die Klangbearbeitung aus und stellt beim Ausschalten Ihre Einstellungen wieder her",
        ["Play a song to check the output"] = "Zum Prüfen des Ausgangs einen Titel abspielen",
        ["No issues found"] = "Keine Probleme gefunden",
        ["Bluetooth output is not bit-perfect"] = "Bluetooth-Ausgabe ist nicht bitgenau",
        ["Output is resampled"] = "Ausgabe wird neu abgetastet",
        ["Digital volume is below full"] = "Digitale Lautstärke unter Maximum",
        ["Bit depth is reduced"] = "Bittiefe wird verringert",
        ["DSD is converted to PCM"] = "DSD wird in PCM umgewandelt",
        ["Could not turn on Bit Perfect"] = "Bit Perfect konnte nicht eingeschaltet werden",
        ["Could not turn off all processing"] = "Nicht alle Klangbearbeitungen konnten ausgeschaltet werden",
        ["Could not restore all settings"] = "Nicht alle Einstellungen konnten wiederhergestellt werden" },
    es = { ["Paused while Bit Perfect is on"] = "En pausa mientras Bit Perfect está On",
        ["Bit Perfect status"] = "Estado de Bit Perfect",
        ["Turns off sound processing and restores your settings when off"] = "Desactiva el procesado de sonido y restaura tus ajustes al apagarlo",
        ["Play a song to check the output"] = "Reproduce una canción para comprobar la salida",
        ["No issues found"] = "No se encontraron problemas",
        ["Bluetooth output is not bit-perfect"] = "La salida Bluetooth no es bit-perfect",
        ["Output is resampled"] = "La salida se remuestrea",
        ["Digital volume is below full"] = "El volumen digital no está al máximo",
        ["Bit depth is reduced"] = "Se reduce la profundidad de bits",
        ["DSD is converted to PCM"] = "DSD se convierte a PCM",
        ["Could not turn on Bit Perfect"] = "No se pudo activar Bit Perfect",
        ["Could not turn off all processing"] = "No se pudo desactivar todo el procesado",
        ["Could not restore all settings"] = "No se pudieron restaurar todos los ajustes" },
    fi = { ["Paused while Bit Perfect is on"] = "Tauolla, kun Bit Perfect on päällä",
        ["Bit Perfect status"] = "Bit Perfect -tila",
        ["Turns off sound processing and restores your settings when off"] = "Poistaa äänenkäsittelyn käytöstä ja palauttaa asetukset, kun se kytketään pois",
        ["Play a song to check the output"] = "Tarkista ulostulo soittamalla kappale",
        ["No issues found"] = "Ongelmia ei löytynyt",
        ["Bluetooth output is not bit-perfect"] = "Bluetooth-ulostulo ei ole bittitarkka",
        ["Output is resampled"] = "Ulostulo näytteistetään uudelleen",
        ["Digital volume is below full"] = "Digitaalinen äänenvoimakkuus ei ole täysi",
        ["Bit depth is reduced"] = "Bittisyvyyttä pienennetään",
        ["DSD is converted to PCM"] = "DSD muunnetaan PCM:ksi",
        ["Could not turn on Bit Perfect"] = "Bit Perfectiä ei voitu kytkeä päälle",
        ["Could not turn off all processing"] = "Kaikkea äänenkäsittelyä ei voitu poistaa käytöstä",
        ["Could not restore all settings"] = "Kaikkia asetuksia ei voitu palauttaa" },
    fr = { ["Paused while Bit Perfect is on"] = "En pause tant que Bit Perfect est activé",
        ["Bit Perfect status"] = "État de Bit Perfect",
        ["Turns off sound processing and restores your settings when off"] = "Désactive le traitement du son et rétablit vos réglages à l'arrêt",
        ["Play a song to check the output"] = "Lancez un titre pour vérifier la sortie",
        ["No issues found"] = "Aucun problème détecté",
        ["Bluetooth output is not bit-perfect"] = "La sortie Bluetooth n'est pas bit-perfect",
        ["Output is resampled"] = "La sortie est rééchantillonnée",
        ["Digital volume is below full"] = "Le volume numérique n'est pas au maximum",
        ["Bit depth is reduced"] = "La profondeur de bits est réduite",
        ["DSD is converted to PCM"] = "Le DSD est converti en PCM",
        ["Could not turn on Bit Perfect"] = "Impossible d'activer Bit Perfect",
        ["Could not turn off all processing"] = "Impossible de désactiver tout le traitement",
        ["Could not restore all settings"] = "Impossible de rétablir tous les réglages" },
    it = { ["Paused while Bit Perfect is on"] = "In pausa finché Bit Perfect è attivo",
        ["Bit Perfect status"] = "Stato di Bit Perfect",
        ["Turns off sound processing and restores your settings when off"] = "Disattiva l'elaborazione del suono e ripristina le impostazioni quando è spento",
        ["Play a song to check the output"] = "Riproduci un brano per controllare l'uscita",
        ["No issues found"] = "Nessun problema trovato",
        ["Bluetooth output is not bit-perfect"] = "L'uscita Bluetooth non è bit-perfect",
        ["Output is resampled"] = "L'uscita viene ricampionata",
        ["Digital volume is below full"] = "Il volume digitale non è al massimo",
        ["Bit depth is reduced"] = "La profondità di bit è ridotta",
        ["DSD is converted to PCM"] = "Il DSD viene convertito in PCM",
        ["Could not turn on Bit Perfect"] = "Impossibile attivare Bit Perfect",
        ["Could not turn off all processing"] = "Impossibile disattivare tutta l'elaborazione",
        ["Could not restore all settings"] = "Impossibile ripristinare tutte le impostazioni" },
    ja = { ["Paused while Bit Perfect is on"] = "ビットパーフェクトがオンの間は一時停止",
        ["Bit Perfect status"] = "ビットパーフェクトの状態",
        ["Turns off sound processing and restores your settings when off"] = "音声処理をオフにし、オフにすると設定を元に戻します",
        ["Play a song to check the output"] = "出力を確認するには曲を再生してください",
        ["No issues found"] = "問題は見つかりませんでした",
        ["Bluetooth output is not bit-perfect"] = "Bluetooth出力はビットパーフェクトではありません",
        ["Output is resampled"] = "出力はリサンプリングされています",
        ["Digital volume is below full"] = "デジタルボリュームが最大ではありません",
        ["Bit depth is reduced"] = "ビット深度が下げられています",
        ["DSD is converted to PCM"] = "DSDはPCMに変換されています",
        ["Could not turn on Bit Perfect"] = "ビットパーフェクトをオンにできませんでした",
        ["Could not turn off all processing"] = "すべての音声処理をオフにできませんでした",
        ["Could not restore all settings"] = "すべての設定を元に戻せませんでした" },
    ko = { ["Paused while Bit Perfect is on"] = "비트 퍼펙트가 켜져 있어 일시정지됨",
        ["Bit Perfect status"] = "비트 퍼펙트 상태",
        ["Turns off sound processing and restores your settings when off"] = "소리 처리를 끄고, 끄면 설정을 되돌립니다",
        ["Play a song to check the output"] = "출력을 확인하려면 곡을 재생하세요",
        ["No issues found"] = "문제가 없습니다",
        ["Bluetooth output is not bit-perfect"] = "블루투스 출력은 비트 퍼펙트가 아닙니다",
        ["Output is resampled"] = "출력이 리샘플링됩니다",
        ["Digital volume is below full"] = "디지털 볼륨이 최대가 아닙니다",
        ["Bit depth is reduced"] = "비트 심도가 줄어듭니다",
        ["DSD is converted to PCM"] = "DSD가 PCM으로 변환됩니다",
        ["Could not turn on Bit Perfect"] = "비트 퍼펙트를 켤 수 없습니다",
        ["Could not turn off all processing"] = "모든 소리 처리를 끌 수 없습니다",
        ["Could not restore all settings"] = "모든 설정을 되돌릴 수 없습니다" },
    nl = { ["Paused while Bit Perfect is on"] = "Gepauzeerd zolang Bit Perfect aan staat",
        ["Bit Perfect status"] = "Bit Perfect-status",
        ["Turns off sound processing and restores your settings when off"] = "Schakelt geluidsbewerking uit en zet je instellingen terug als het uit is",
        ["Play a song to check the output"] = "Speel een nummer af om de uitvoer te controleren",
        ["No issues found"] = "Geen problemen gevonden",
        ["Bluetooth output is not bit-perfect"] = "Bluetooth-uitvoer is niet bit-perfect",
        ["Output is resampled"] = "Uitvoer wordt opnieuw gesampled",
        ["Digital volume is below full"] = "Digitaal volume staat niet op maximum",
        ["Bit depth is reduced"] = "Bitdiepte wordt verlaagd",
        ["DSD is converted to PCM"] = "DSD wordt omgezet naar PCM",
        ["Could not turn on Bit Perfect"] = "Bit Perfect kon niet worden ingeschakeld",
        ["Could not turn off all processing"] = "Niet alle geluidsbewerking kon worden uitgeschakeld",
        ["Could not restore all settings"] = "Niet alle instellingen konden worden teruggezet" },
    pt = { ["Paused while Bit Perfect is on"] = "Em pausa enquanto o Bit Perfect estiver ativado",
        ["Bit Perfect status"] = "Estado do Bit Perfect",
        ["Turns off sound processing and restores your settings when off"] = "Desativa o processamento de som e restaura as suas definições ao desligar",
        ["Play a song to check the output"] = "Reproduza uma música para verificar a saída",
        ["No issues found"] = "Nenhum problema encontrado",
        ["Bluetooth output is not bit-perfect"] = "A saída Bluetooth não é bit-perfect",
        ["Output is resampled"] = "A saída é reamostrada",
        ["Digital volume is below full"] = "O volume digital não está no máximo",
        ["Bit depth is reduced"] = "A profundidade de bits é reduzida",
        ["DSD is converted to PCM"] = "O DSD é convertido em PCM",
        ["Could not turn on Bit Perfect"] = "Não foi possível ativar o Bit Perfect",
        ["Could not turn off all processing"] = "Não foi possível desativar todo o processamento",
        ["Could not restore all settings"] = "Não foi possível restaurar todas as definições" },
    ru = { ["Paused while Bit Perfect is on"] = "На паузе, пока включён Bit Perfect",
        ["Bit Perfect status"] = "Состояние Bit Perfect",
        ["Turns off sound processing and restores your settings when off"] = "Отключает обработку звука и возвращает ваши настройки при выключении",
        ["Play a song to check the output"] = "Включите песню, чтобы проверить вывод",
        ["No issues found"] = "Проблем не найдено",
        ["Bluetooth output is not bit-perfect"] = "Вывод по Bluetooth не bit-perfect",
        ["Output is resampled"] = "Вывод передискретизируется",
        ["Digital volume is below full"] = "Цифровая громкость ниже максимума",
        ["Bit depth is reduced"] = "Разрядность снижается",
        ["DSD is converted to PCM"] = "DSD преобразуется в PCM",
        ["Could not turn on Bit Perfect"] = "Не удалось включить Bit Perfect",
        ["Could not turn off all processing"] = "Не удалось отключить всю обработку",
        ["Could not restore all settings"] = "Не удалось восстановить все настройки" },
    uk = { ["Paused while Bit Perfect is on"] = "Призупинено, поки ввімкнено Bit Perfect",
        ["Bit Perfect status"] = "Стан Bit Perfect",
        ["Turns off sound processing and restores your settings when off"] = "Вимикає обробку звуку й повертає ваші налаштування після вимкнення",
        ["Play a song to check the output"] = "Увімкніть пісню, щоб перевірити вивід",
        ["No issues found"] = "Проблем не знайдено",
        ["Bluetooth output is not bit-perfect"] = "Вивід через Bluetooth не bit-perfect",
        ["Output is resampled"] = "Вивід передискретизується",
        ["Digital volume is below full"] = "Цифрова гучність нижча за максимум",
        ["Bit depth is reduced"] = "Розрядність знижується",
        ["DSD is converted to PCM"] = "DSD перетворюється на PCM",
        ["Could not turn on Bit Perfect"] = "Не вдалося ввімкнути Bit Perfect",
        ["Could not turn off all processing"] = "Не вдалося вимкнути всю обробку",
        ["Could not restore all settings"] = "Не вдалося відновити всі налаштування" },
    vi = { ["Paused while Bit Perfect is on"] = "Tạm dừng khi Bit Perfect đang bật",
        ["Bit Perfect status"] = "Trạng thái Bit Perfect",
        ["Turns off sound processing and restores your settings when off"] = "Tắt xử lý âm thanh và khôi phục cài đặt của bạn khi tắt",
        ["Play a song to check the output"] = "Hãy phát một bài hát để kiểm tra đầu ra",
        ["No issues found"] = "Không phát hiện vấn đề",
        ["Bluetooth output is not bit-perfect"] = "Đầu ra Bluetooth không bit-perfect",
        ["Output is resampled"] = "Đầu ra bị lấy mẫu lại",
        ["Digital volume is below full"] = "Âm lượng số chưa ở mức tối đa",
        ["Bit depth is reduced"] = "Độ sâu bit bị giảm",
        ["DSD is converted to PCM"] = "DSD được chuyển sang PCM",
        ["Could not turn on Bit Perfect"] = "Không thể bật Bit Perfect",
        ["Could not turn off all processing"] = "Không thể tắt toàn bộ xử lý",
        ["Could not restore all settings"] = "Không thể khôi phục tất cả cài đặt" },
    zh_CN = { ["Paused while Bit Perfect is on"] = "Bit Perfect 开启时已暂停",
        ["Bit Perfect status"] = "Bit Perfect 状态",
        ["Turns off sound processing and restores your settings when off"] = "关闭音效处理，关闭后恢复你的设置",
        ["Play a song to check the output"] = "播放歌曲以检查输出",
        ["No issues found"] = "未发现问题",
        ["Bluetooth output is not bit-perfect"] = "蓝牙输出不是 bit-perfect",
        ["Output is resampled"] = "输出被重采样",
        ["Digital volume is below full"] = "数字音量未满",
        ["Bit depth is reduced"] = "位深被降低",
        ["DSD is converted to PCM"] = "DSD 被转换为 PCM",
        ["Could not turn on Bit Perfect"] = "无法开启 Bit Perfect",
        ["Could not turn off all processing"] = "无法关闭所有音效处理",
        ["Could not restore all settings"] = "无法恢复所有设置" },
}

local function tr(s) return plugin.tr(s, T) end

--------------------------------------------------------------------------------
-- Saved state: "on" and the settings to put back
--------------------------------------------------------------------------------
local TITLE = "Bit Perfect"
local function has(cap) return plugin.has_capability(cap) end

-- JSON gives every number back as a float; setters such as mseb_apply_state
-- need whole numbers as integers again.
local function whole_numbers(t)
    for k, v in pairs(t) do
        if type(v) == "table" then whole_numbers(v)
        elseif math.type(v) == "float" then t[k] = math.tointeger(v) or v end
    end
    return t
end

local function load_snapshot()
    local raw = plugin.storage.get("snapshot")
    if type(raw) ~= "string" then return nil end
    local t = plugin.json_decode(raw)
    return type(t) == "table" and whole_numbers(t) or nil
end

local function is_on() return plugin.storage.get("on") == "1" end

-- Everything this plugin changes, read before the first change. Only features
-- the player has are listed, and only the ones a restore can bring back.
local function take_snapshot()
    local s = {}
    if has("audio.peq") and has("audio.peq.state") then s.eq_bypass = plugin.get_eq_state().bypass end
    if has("audio.mono") then s.mono = plugin.eq_get_mono() end
    if has("audio.crossfeed") then s.crossfeed = plugin.eq_get_crossfeed() end
    if has("audio.balance") then s.balance = plugin.get_balance() end
    if has("playback.settings") then
        s.replaygain = plugin.get_replaygain_mode()
        s.crossfade = plugin.get_crossfade()
    end
    if has("audio.mseb.stock") then
        local m = plugin.get_mseb_state()
        if m.enabled then s.mseb = m end
    end
    if has("audio.soundstage") then
        local g = plugin.get_soundstage_state()
        if g.enabled then s.soundstage = g end
    end
    return s
end

-- Runs one setter; false if it threw or returned false (native failure).
local function step(fn, ...)
    local ok, res = pcall(fn, ...)
    return ok and res ~= false
end

local function apply_state(fn, state, enabled)
    local copy = {}
    for k, v in pairs(state) do copy[k] = v end
    copy.enabled = enabled
    return step(fn, copy)
end

-- True only while this plugin holds the EQ lock; a refused lock is not a failure.
local lock_held = false

-- Every stage runs even if an earlier one failed; true only if all succeeded.
local function apply_bit_perfect()
    local ok = true
    local function run(...) if not step(...) then ok = false end end
    if has("audio.peq") and has("audio.peq.state") then run(plugin.eq_set_bypass, true) end
    if has("audio.mono") then run(plugin.eq_set_mono, false) end
    if has("audio.crossfeed") then run(plugin.eq_set_crossfeed, 0) end
    if has("audio.balance") then run(plugin.set_balance, 0) end
    if has("playback.settings") then
        run(plugin.set_replaygain_mode, "off")
        run(plugin.set_crossfade, false)
    end
    if has("audio.mseb.stock") then
        local m = plugin.get_mseb_state()
        if m.enabled and not apply_state(plugin.mseb_apply_state, m, false) then ok = false end
    end
    if has("audio.soundstage") then
        local g = plugin.get_soundstage_state()
        if g.enabled and not apply_state(plugin.soundstage_apply_state, g, false) then ok = false end
    end
    if has("playback.speed") then run(plugin.set_playback_speed, nil, 1.0) end
    if has("audio.peq.lock") then
        lock_held = step(plugin.eq_set_locked, true, tr("Paused while Bit Perfect is on")) or lock_held
    end
    return ok
end

-- Puts back everything it can; true only if all of it succeeded.
local function restore(s)
    local ok = true
    local function run(...) if not step(...) then ok = false end end
    if s.eq_bypass ~= nil then run(plugin.eq_set_bypass, s.eq_bypass) end
    if s.mono ~= nil then run(plugin.eq_set_mono, s.mono) end
    if s.crossfeed ~= nil then run(plugin.eq_set_crossfeed, s.crossfeed) end
    if s.balance ~= nil then run(plugin.set_balance, s.balance) end
    if s.replaygain ~= nil then run(plugin.set_replaygain_mode, s.replaygain) end
    if s.crossfade ~= nil then run(plugin.set_crossfade, s.crossfade) end
    if s.mseb then run(plugin.mseb_apply_state, s.mseb) end
    if s.soundstage then run(plugin.soundstage_apply_state, s.soundstage) end
    return ok
end

-- Releases the EQ lock only if this plugin holds it; the result is not a failure.
local function release_lock()
    if lock_held and step(plugin.eq_set_locked, false) then lock_held = false end
end

-- On changes nothing unless the snapshot and the On flag are both saved. A
-- snapshot found while Off is stale (its restore already succeeded): overwritten.
local function turn_on()
    local raw = plugin.json_encode(take_snapshot())
    if not raw or not plugin.storage.set("snapshot", raw) then return false end
    -- A failed write may still have landed (only the disk sync failed), so the
    -- stored flag, not the return value, decides whether On took effect.
    plugin.storage.set("on", "1")
    if not is_on() then
        plugin.storage.delete("snapshot")
        return false
    end
    if not apply_bit_perfect() then plugin.show_toast(tr("Could not turn off all processing")) end
    return true
end

local function set_on(on)
    if on == is_on() then return end
    if on then
        if not turn_on() then plugin.show_toast(tr("Could not turn on Bit Perfect")) end
    elseif restore(load_snapshot() or {}) and (plugin.storage.delete("on") or not is_on()) then
        plugin.storage.delete("snapshot")
        release_lock()
    else
        -- Still On: put the bit-perfect state back so a half restore never lingers.
        apply_bit_perfect()
        plugin.show_toast(tr("Could not restore all settings"))
    end
    if has("ui.quick_toggle") then plugin.set_quick_toggle("bit_perfect", is_on()) end
end

--------------------------------------------------------------------------------
-- Status: what still keeps the output from being bit-perfect
--------------------------------------------------------------------------------
local function problems()
    local list = {}
    local f = has("playback.format") and plugin.get_playback_format() or nil
    local o = has("playback.output_info") and plugin.get_output_info() or nil
    if not f then return nil end
    if o then
        if o.route == "bluetooth" then list[#list + 1] = tr("Bluetooth output is not bit-perfect") end
        if o.resampling then list[#list + 1] = tr("Output is resampled") end
    end
    if math.abs((f.software_volume_gain or 1) - 1) > 1e-6 then list[#list + 1] = tr("Digital volume is below full") end
    if (f.bit_depth or 0) > 0 and (f.output_bit_depth or 0) > 0 and f.output_bit_depth < f.bit_depth then
        list[#list + 1] = tr("Bit depth is reduced")
    end
    if f.is_dsd and not f.dop then list[#list + 1] = tr("DSD is converted to PCM") end
    return list
end

local function open_status()
    local rows = {}
    local list = problems()
    if not list then
        rows[1] = { type = "text", label = tr("Play a song to check the output"), wrap = true }
    elseif #list == 0 then
        rows[1] = { type = "text", label = tr("No issues found"), wrap = true }
    else
        for i, text in ipairs(list) do rows[i] = { type = "text", label = text, wrap = true } end
    end
    plugin.show_settings_list(tr("Bit Perfect status"), rows)
end

local function open_settings()
    plugin.show_settings_list(TITLE, {
        { type = "toggle", label = TITLE, value = is_on(), on_change = set_on },
        { type = "row", label = tr("Bit Perfect status"), on_select = open_status },
        { type = "text", label = tr("Turns off sound processing and restores your settings when off"), wrap = true },
    })
end

--------------------------------------------------------------------------------
-- Start-up: On survives a restart; the original snapshot is kept, never replaced
--------------------------------------------------------------------------------
if is_on() then apply_bit_perfect() end

plugin.register_list_item("music_audio", TITLE, open_settings, { icon = "BitPerfectToggle/icon.png" })
if has("ui.quick_toggle") then
    plugin.register_quick_toggle("bit_perfect", TITLE, set_on,
        { icon = "BitPerfectToggle/icon.png", value = is_on() })
end
