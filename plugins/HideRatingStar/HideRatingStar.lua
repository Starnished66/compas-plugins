-- Hides the rating star in Now Playing. No UI: it is active while the plugin is enabled.
plugin.define({
    id = "compas.hide_rating_star",
    name = "Hide Rating Star",
    version = "1.0.0",
    api_min = 21,
})

if plugin.has_capability("ui.now_playing.rating") then
    plugin.set_now_playing_rating_visible(false)
end
