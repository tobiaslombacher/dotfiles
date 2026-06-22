local colorscheme = "github_dark_default"
-- "tokyonight"
-- "catppuccin-mocha"
-- "github-nvim-theme"
local status_ok, _ = pcall(vim.cmd, "colorscheme " .. colorscheme)
if not status_ok then
  return
end
