-- Setup goyo plugin.
local status_ok, goyo = pcall(require, "goyo")
if not status_ok then
  return
end

-- No need to copy this inside `setup()`. Will be used automatically.
goyo.setup({
  -- Options for Goyo
  width = 100,  -- Width of the Goyo window
  height = 0,   -- Height of the Goyo window (0 means full height)
  min_width = 80,  -- Minimum width of the Goyo window
  min_height = 20, -- Minimum height of the Goyo window
  max_width = 120, -- Maximum width of the Goyo window
  max_height = 0,  -- Maximum height of the Goyo window (0 means no limit)
  style = "dark",  -- Style of the Goyo window (options: "dark", "light")
  cursorline = true, -- Enable cursor line
  number = false,  -- Show line numbers
  relativenumber = false, -- Show relative line numbers
  signcolumn = "no", -- Control the sign column visibility
  foldcolumn = "0", -- Control the fold column visibility
  conceallevel = 2, -- Control the conceal level
  wrap = true, -- Enable line wrapping
  spell = false, -- Enable spell checking
  -- spelllang = "en_us", -- Language for spell checking
  -- Add any additional options here
})

-- Optional: Key mappings for toggling Goyo
vim.api.nvim_set_keymap('n', '<Leader>g', ':Goyo<CR>', { noremap = true, silent = true })
