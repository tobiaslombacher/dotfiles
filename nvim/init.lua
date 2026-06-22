-- Basic configuration
require('core.keymaps')
require('core.options')
require('core.netrw') -- some configs for Netrw

-- Plugins
require('core.plugins')

-- Search and highlight
require('core.todo-comments')
require('core.trouble')

-- Colorscheme
require('core.colorscheme')

-- Alignment and Table
require('core.align')
require('core.vim-table-mode')
-- require('core.autopairs')

-- Lualine
require('core.lualine')

-- CMP
require('core.cmp')

-- Snippets
-- require("core.luasnip")
-- require("luasnip.loaders.from_lua").load({ paths = { "c:/lombacher/PortableApps/_neovim/nvim/lua/snippets/" } })
-- require("luasnip.loaders.from_lua").load({ paths = { "~/.config/nvim/lua/snippets/" } })

require("core.luasnip")

local ls = require("luasnip.loaders.from_lua")
local home = vim.fn.expand("~")
local is_windows = vim.loop.os_uname().version:match("Windows")

if is_windows then
  -- Windows-specific snippets path
  ls.load({ paths = { "c:/lombacher/PortableApps/_neovim/nvim/lua/snippets/" } })
else
  -- Unix-like path
  ls.load({ paths = { home .. "/.config/nvim/lua/snippets/" } })
end

-- fzf standalone
require('core.fzf')

-- Telescope
-- require('telescope').load_extension('fzf')
-- require('core.telescope')

-- Distraction free writing
require('core.zen-mode')
require('core.twilight')

-- Load the MarkdownTemplate
require('core.markdowntemplate').setup()

local autocommit = require('core.autocommit')
-- Start the auto-commit timer
autocommit.start_auto_commit_timer()

-- Create an autocommand group
vim.api.nvim_create_augroup("MyAutoCmdGroup", { clear = true })

-- Define the autocommand
--vim.api.nvim_create_autocmd("VimEnter", {
--  group = "MyAutoCmdGroup",
--  callback = function()
--    -- Ensure todo-comments is set up before calling TodoTrouble
--    require('todo-comments').setup {}
--    vim.cmd("TodoTrouble")
--  end
--})
--
