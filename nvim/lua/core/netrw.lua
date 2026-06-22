vim.g.netrw_keepdir = 0 -- keep current direcotry and browsing directory in sync, can cause copy error otherwise
vim.g.netrw_winsize = 30 -- percentage the netrw window occoupies
vim.g.netrw_banner = 0 -- hide or show banner, I inside Netrw shows it on demand
-- vim.g.netrw_list_hide = '\(^\|\s\s\)\zs\.\S\+' -- Hide dotfiles on load.
vim.g.netrw_localcopydircmd = 'cp -r' -- Change the copy command. Mostly to enable recursive copy of directories
-- DEBUG hi! link netrwMarkFile Search -- Highlight marked files in the same way search matches are. This is the easiest way I could think of to highlight marks. This may cause some confusion if you begin a search in Netrw and have marked files. If you wish to apply other colors search information about the highlight command.

