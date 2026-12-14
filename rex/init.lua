-- Rex config — keybindings ported from ghostty.conf.
-- Docs: https://www.superlogical.com/rex/docs/customize/config
-- Apply with `rex config reload`; validate with `rex config check`;
-- inspect with `rex keymap`. List actions: `rex -C <client> actions`.
--
-- Appearance (theme, transparency, blur, padding, font) isn't configurable
-- from Lua — it lives in Rex Settings (Themes / Interface > Override Window
-- Appearance). Ghostty equivalents to set there:
--   theme = Flexoki Dark          -> Settings > Themes > Dark theme
--   background-opacity = 0.9      -> Interface > Window transparency
--   background-blur-radius = 10   -> Interface > Background blur

-- Leader key: ctrl+a, tmux-style (Rex uses `>` for key sequences, like Ghostty).

-- pane management
rex.bind("ctrl+a>shift+-", "pane.split.right")
rex.bind("ctrl+a>-", "pane.split.down")
rex.bind("ctrl+a>x", "pane.close")
rex.bind("ctrl+a>h", "pane.focus.left")
rex.bind("ctrl+a>l", "pane.focus.right")
rex.bind("ctrl+a>k", "pane.focus.up")
rex.bind("ctrl+a>j", "pane.focus.down")

-- resize amount units differ from Ghostty's pixels — tune to taste.
rex.bind("ctrl+a>shift+h", "pane.resize", { direction = "left", amount = 5 })
rex.bind("ctrl+a>shift+j", "pane.resize", { direction = "down", amount = 5 })
rex.bind("ctrl+a>shift+k", "pane.resize", { direction = "up", amount = 5 })
rex.bind("ctrl+a>shift+l", "pane.resize", { direction = "right", amount = 5 })

-- tab management
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>ctrl+h", "client.tab.previous")
rex.bind("ctrl+a>ctrl+l", "client.tab.next")
rex.bind("cmd+shift+left", "client.tab.move.backward")
rex.bind("cmd+shift+right", "client.tab.move.forward")
rex.bind("cmd+shift+r", "client.tab.rename")
