-- A left-to-right swipe on Home opens a page of your choice: the queue at first.
-- Choose it in Settings > Personalize. The swipe is off while the plugin is disabled.
local ID = "compas.home_swipe"
plugin.define({ id = ID, name = "Home Swipe", version = "1.0.0", api_min = 21 })

if not plugin.has_capability("ui.home_swipe_page") then return end

local T = {
    de = { ["Swipe right on Home"] = "Auf der Startseite nach rechts wischen" },
    es = { ["Swipe right on Home"] = "Deslizar a la derecha en Inicio" },
    fi = { ["Swipe right on Home"] = "Pyyhkäisy oikealle aloitusnäytössä" },
    fr = { ["Swipe right on Home"] = "Balayer vers la droite sur l'accueil" },
    it = { ["Swipe right on Home"] = "Scorri a destra nella Home" },
    ja = { ["Swipe right on Home"] = "ホームで右にスワイプ" },
    ko = { ["Swipe right on Home"] = "홈에서 오른쪽으로 밀기" },
    nl = { ["Swipe right on Home"] = "Naar rechts vegen op startscherm" },
    pt = { ["Swipe right on Home"] = "Deslizar para a direita no início" },
    ru = { ["Swipe right on Home"] = "Свайп вправо на главном экране" },
    uk = { ["Swipe right on Home"] = "Свайп праворуч на головному екрані" },
    vi = { ["Swipe right on Home"] = "Vuốt sang phải ở màn hình chính" },
    zh_CN = { ["Swipe right on Home"] = "在主屏幕右滑" },
}
local TITLE = plugin.tr("Swipe right on Home", T)

plugin.set_home_swipe_page(plugin.storage.get("page", "queue"))

plugin.register_list_item("display", TITLE, function()
    local keys, labels, selected = {}, {}, nil
    for _, page in ipairs(plugin.get_home_swipe_pages()) do
        if page.key ~= "plugin:" .. ID then
            keys[#keys + 1], labels[#labels + 1] = page.key, page.label
            if page.key == plugin.get_home_swipe_page() then selected = #keys end
        end
    end
    plugin.show_list(TITLE, labels, function(index)
        if plugin.set_home_swipe_page(keys[index]) then plugin.storage.set("page", keys[index]) end
    end, { selected = selected })
end)
