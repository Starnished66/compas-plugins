-- With the screen off, any built-in key only wakes it. No UI: it is active while the plugin is enabled.
plugin.define({
    id = "compas.wake_any_key",
    name = "Wake With Any Key",
    version = "1.0.0",
    api_min = 21,
})

if plugin.has_capability("input.wake_any_key") then
    plugin.set_wake_screen_any_key(true)
end
