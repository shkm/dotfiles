hs.window.animationDuration = 0
hs.loadSpoon("WindowManager"):bindHotkeys()

-- bb (Electron) reloads its window on Cmd+R, which no app setting can
-- unbind. While bb is frontmost, send its right-panel toggle (Cmd+J) instead.
local bbBundleID = "dev.bb.desktop"
local bbPanelToggle = hs.hotkey.new({ "cmd" }, "r", function()
  hs.eventtap.keyStroke({ "cmd" }, "j", 0)
end)
local function updateBbHotkeys(app)
  if app and app:bundleID() == bbBundleID then
    bbPanelToggle:enable()
  else
    bbPanelToggle:disable()
  end
end
BbAppWatcher = hs.application.watcher.new(function(_, event, app)
  if event == hs.application.watcher.activated then updateBbHotkeys(app) end
end):start()
updateBbHotkeys(hs.application.frontmostApplication())
