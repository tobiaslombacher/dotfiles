-- lua/core/copilot_cmp.lua

local status_ok, copilot_cmp = pcall(require, "copilot_cmp")
if not status_ok then
  return
end

copilot_cmp.setup({
  method = "getCompletionsCycling",
  formatters = {
    insert_text = require("copilot_cmp.format").remove_existing,
  },
})
