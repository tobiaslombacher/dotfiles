-- lua/user/copilot.lua

local status_ok, copilot = pcall(require, "copilot")
if not status_ok then
  return
end

copilot.setup({
  -- Using copilot-cmp, so disable inline ghost text & panel
  suggestion = {
    enabled = false,
  },
  panel = {
    enabled = false,
  },

  -- Make sure the Node version Copilot uses is $$\ge 16$$
  copilot_node_command = "node",

  -- Filetype rules (optional, adjust as desired)
  -- filetypes = {
  --   yaml = false,
  --   markdown = true,
  --   help = false,
  --   gitcommit = true,
  --   gitrebase = false,
  --   ["."] = false,
  --   ["*"] = true,
  -- },

  -- Optional: if you use copilot-lsp, override LSP server options here
  server_opts_overrides = {},
})

-- If you want to initialize copilot-lsp NES here, you can:
-- local lsp_ok, copilot_lsp = pcall(require, "copilot-lsp")
-- if lsp_ok then
--   copilot_lsp.setup({})
-- end
