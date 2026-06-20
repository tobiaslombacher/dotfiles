-- core/twilight.lua
local status_ok, twilight = pcall(require, "twilight")
if not status_ok then
  return
end

twilight.setup({
  dimming = {
    alpha = 0.25, -- amount of dimming
    color = { "Normal", "#ffffff" }, -- color to dim to (default is Normal)
    inactive = true, -- dim inactive windows
  },
  context = 15, -- number of lines around the cursor to keep visible
  treesitter = true, -- use treesitter when available for the filetype
  expand = { -- for treesitter, expand these nodes
    "function",
    "method",
    "table",
    "if_statement",
  },
  exclude = {}, -- exclude these filetypes
})

