local alacrittyApp = hs.application.find('Alacritty')
local lastFocusedWindow = nil

-- This watcher is slightly improved to be more reliable.
-- It checks that the window is a "standard" window, preventing it
-- from saving palettes or other non-window UI elements.
local windowWatcher = hs.window.filter.new(false)
windowWatcher:subscribe(hs.window.filter.windowFocused, function(window, appName)
  -- We only care about standard windows that are not from Alacritty
  if window:isStandard() and appName ~= "Alacritty" then
    lastFocusedWindow = window
  end
end)

hs.hotkey.bind({ 'cmd' }, 'escape', function()
  if not alacrittyApp or not alacrittyApp:isRunning() then
    -- If so, try to find the application again.
    alacrittyApp = hs.application.find('Alacritty')

    -- If we still can't find it, it's definitely not running, so we stop.
    if not alacrittyApp then
      return
    end
  end

  -- From this point on, we know 'alacrittyApp' is a valid, running application.
  if alacrittyApp:isFrontmost() then
    alacrittyApp:hide()

    hs.timer.doAfter(0.05, function()
      if lastFocusedWindow and not lastFocusedWindow:isDestroyed() and lastFocusedWindow:application():isRunning() then
        lastFocusedWindow:focus()
      end
    end)
  else
    alacrittyApp:activate()
  end
end)
