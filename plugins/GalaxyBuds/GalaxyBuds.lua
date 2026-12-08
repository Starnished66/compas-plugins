plugin.define({ id = "compas.galaxybuds", name = "Galaxy Buds", version = "1.0.3", api_min = 20 })

local T = {
    de = {
        ["Touch lock"] = "Berührungssperre",
    },
    es = {
        ["Touch lock"] = "Bloqueo táctil",
    },
    fi = {
        ["Touch lock"] = "Kosketuslukitus",
    },
    fr = {
        ["Touch lock"] = "Verrouillage tactile",
    },
    it = {
        ["Touch lock"] = "Blocco tocco",
    },
    ja = {
        ["Touch lock"] = "タッチ操作をロック",
    },
    nl = {
        ["Touch lock"] = "Aanraakvergrendeling",
    },
    pt_BR = {
        ["Touch lock"] = "Bloqueio de toque",
    },
    pt_PT = {
        ["Touch lock"] = "Bloqueio de toque",
    },
    ru = {
        ["Touch lock"] = "Блокировка касаний",
    },
    uk = {
        ["Touch lock"] = "Блокування дотиків",
    },
    vi = {
        ["Touch lock"] = "Khóa cảm ứng",
    },
    zh_CN = {
        ["Touch lock"] = "触控锁定",
    },
}
local families = {"classic", "classic", "live", "round", "round", "round", "round", "stem", "stem"}
plugin.headset_page({
    name = "Galaxy Buds", backend = "galaxy", images = "GalaxyBuds/images/", locales = T,
    family = function(state) return families[state.model] or "round", false, state.model == 1 end,
    rows = function(state, tr, refresh)
        if state.settings.touch_lock == nil then return {} end
        return {{type = "toggle", label = tr("Touch lock"), value = state.settings.touch_lock == 1,
            on_change = function(value)
                plugin.headset_set_setting("touch_lock", value and 1 or 0)
                refresh()
            end}}
    end,
})
