-- lua/core/copilot_chat.lua

local ok, CopilotChat = pcall(require, "CopilotChat")
if not ok then
  return
end

CopilotChat.setup({
  -- set to true if you want to see debug logs
  debug = false,

  window = {
    layout = "float",    -- "float" | "vertical" | "horizontal" | "popup"
    width = 0.4,
    height = 0.4,
    border = "rounded",
    title = "Copilot Chat",
    footer = "",
  },

  -- Use the current buffer as the primary context
  context = "buffer",
  -- system_prompt = "You are an AI pair programmer. Answer briefly and precisely.",
})

-- Keymaps (defined here, not in plugins.lua)
local select_ok, select = pcall(require, "CopilotChat.select")
if not select_ok then
  return
end

-- Normal mode: toggle chat window
vim.keymap.set(
  "n",
  "<leader>cc",
  CopilotChat.toggle,
  { desc = "CopilotChat - Toggle" }
)

-- Visual mode: open chat explaining the selected code
vim.keymap.set(
  "v",
  "<leader>ce",
  function()
    CopilotChat.open({ selection = select.visual })
  end,
  { desc = "CopilotChat - Explain selection" }
)

-- Normal mode: ask about the current buffer
vim.keymap.set(
  "n",
  "<leader>cb",
  function()
    CopilotChat.open({ selection = select.buffer })
  end,
  { desc = "CopilotChat - Ask about buffer" }
)



