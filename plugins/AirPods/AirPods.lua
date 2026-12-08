plugin.define({ id = "compas.airpods", name = "AirPods", version = "1.0.2", api_min = 20 })

local T = {
    de = {
        ["These settings are unavailable."] = "Diese Einstellungen sind nicht verfügbar.",
        ["Holding a stem moves between these modes. Choose at least two."] = "Gedrückthalten des Stiels wechselt zwischen diesen Modi. Wähle mindestens zwei.",
        ["Press and hold"] = "Gedrückt halten",
    },
    es = {
        ["These settings are unavailable."] = "Estos ajustes no están disponibles.",
        ["Holding a stem moves between these modes. Choose at least two."] = "Mantener presionado un tallo alterna entre estos modos. Elige al menos dos.",
        ["Press and hold"] = "Mantener presionado",
    },
    fi = {
        ["These settings are unavailable."] = "Nämä asetukset eivät ole käytettävissä.",
        ["Holding a stem moves between these modes. Choose at least two."] = "Varren pitkä painallus vaihtaa näiden tilojen välillä. Valitse vähintään kaksi.",
        ["Press and hold"] = "Paina pitkään",
    },
    fr = {
        ["These settings are unavailable."] = "Ces réglages ne sont pas disponibles.",
        ["Holding a stem moves between these modes. Choose at least two."] = "Maintenir une tige appuyée passe d’un mode à l’autre. Choisissez-en au moins deux.",
        ["Press and hold"] = "Maintenir appuyé",
    },
    it = {
        ["These settings are unavailable."] = "Queste impostazioni non sono disponibili.",
        ["Holding a stem moves between these modes. Choose at least two."] = "Tenendo premuto lo stelo si passa da una modalità all'altra. Scegline almeno due.",
        ["Press and hold"] = "Tieni premuto",
    },
    ja = {
        ["These settings are unavailable."] = "これらの設定は利用できません。",
        ["Holding a stem moves between these modes. Choose at least two."] = "ステムの軸を長押しすると、これらのモードが切り替わります。2つ以上選んでください。",
        ["Press and hold"] = "長押し",
    },
    nl = {
        ["These settings are unavailable."] = "Deze instellingen zijn niet beschikbaar.",
        ["Holding a stem moves between these modes. Choose at least two."] = "Door een steeltje ingedrukt te houden wissel je tussen deze modi. Kies er minstens twee.",
        ["Press and hold"] = "Ingedrukt houden",
    },
    pt_BR = {
        ["These settings are unavailable."] = "Estas configurações não estão disponíveis.",
        ["Holding a stem moves between these modes. Choose at least two."] = "Manter uma haste pressionada alterna entre estes modos. Escolha pelo menos dois.",
        ["Press and hold"] = "Manter pressionado",
    },
    pt_PT = {
        ["These settings are unavailable."] = "Estas definições não estão disponíveis.",
        ["Holding a stem moves between these modes. Choose at least two."] = "Manter uma haste premida alterna entre estes modos. Escolha pelo menos dois.",
        ["Press and hold"] = "Manter premido",
    },
    ru = {
        ["These settings are unavailable."] = "Эти настройки недоступны.",
        ["Holding a stem moves between these modes. Choose at least two."] = "Удержание ножки переключает между этими режимами. Выберите хотя бы два.",
        ["Press and hold"] = "Нажатие и удержание",
    },
    uk = {
        ["These settings are unavailable."] = "Ці налаштування недоступні.",
        ["Holding a stem moves between these modes. Choose at least two."] = "Утримання ніжки перемикає між цими режимами. Виберіть щонайменше два.",
        ["Press and hold"] = "Натиснути й утримувати",
    },
    vi = {
        ["These settings are unavailable."] = "Không thể sử dụng các cài đặt này.",
        ["Holding a stem moves between these modes. Choose at least two."] = "Nhấn giữ thân tai nghe để chuyển giữa các chế độ này. Chọn ít nhất hai.",
        ["Press and hold"] = "Nhấn và giữ",
    },
    zh_CN = {
        ["These settings are unavailable."] = "这些设置不可用。",
        ["Holding a stem moves between these modes. Choose at least two."] = "长按耳机柄可在这些模式间切换。请至少选择两项。",
        ["Press and hold"] = "长按",
    },
}

local cycle_page, cycle_serial, cycle_tr

local function open_cycle(tr, update)
    local state = plugin.headset_get_state()
    local items = {}
    local available = state.connected and state.capabilities.cycle
    if not available then
        items[1] = {type = "text", wrap = true, label = state.connected
            and tr("These settings are unavailable.")
            or string.format(tr("Connect your %s to see their settings."), "AirPods")}
    end
    for mode = 2, available and (state.capabilities.adaptive and 4 or 3) or 1 do
        items[#items + 1] = {
            type = "toggle", label = tr(({[2] = "ANC On", [3] = "Transparency", [4] = "Adaptive"})[mode]),
            value = (state.cycle & (1 << (mode - 1))) ~= 0,
            on_change = function(enabled)
                local current = plugin.headset_get_state()
                if not current.connected or not current.capabilities.cycle
                    or (mode == 4 and not current.capabilities.adaptive) then
                    open_cycle(tr, true)
                    return
                end
                local bit = 1 << (mode - 1)
                local mask = enabled and (current.cycle | bit) or (current.cycle & ~bit)
                if mask == 0 or (mask & (mask - 1)) == 0 then
                    plugin.show_toast(tr("Holding a stem moves between these modes. Choose at least two."))
                elseif not plugin.headset_set_cycle(mask) then
                    if plugin.headset_get_state().connected then
                        plugin.show_toast(tr("These settings are unavailable."))
                    end
                end
                open_cycle(tr, true)
            end,
        }
    end
    cycle_page = plugin.show_settings_list(tr("Press and hold"), items, { update = update == true })
    cycle_serial, cycle_tr = state.serial, tr
end

plugin.set_interval(1, function()
    if cycle_page and plugin.is_settings_showing(cycle_page)
        and plugin.headset_get_state().serial ~= cycle_serial then
        open_cycle(cycle_tr, true)
    end
end)

plugin.headset_page({
    name = "AirPods", backend = "aap", images = "AirPods/images/", locales = T, first_mode = 2,
    family = function(state)
        if state.model == 6 then return "headset", true end
        return (state.model == 3 or state.model == 4) and "short" or "stem"
    end,
    rows = function(state, tr)
        if not state.capabilities.cycle then return {} end
        return {{type = "row", label = tr("Press and hold"), on_select = function() open_cycle(tr) end}}
    end,
})
