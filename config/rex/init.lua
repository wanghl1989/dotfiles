require("keys")
require("grab")
local data = os.getenv('XDG_DATA_HOME') or (os.getenv('HOME') .. '/.local/share')
-- if using pack
local plugin = data .. '/nvim/site/pack/core/opt/rex-navigator.nvim'
-- if using lazy.nvim
-- local plugin = data .. '/nvim/lazy/rex-navigator.nvim'

local ok, err = pcall(function()
  dofile(plugin .. '/rex/navigator.lua').setup()
end)
if not ok then
  rex.log('warn', 'rex-navigator not loaded: ' .. tostring(err))
  rex.bind("ctrl+h", "pane.focus.left")
  rex.bind("ctrl+j", "pane.focus.down")
  rex.bind("ctrl+k", "pane.focus.up")
  rex.bind("ctrl+l", "pane.focus.right")
end
