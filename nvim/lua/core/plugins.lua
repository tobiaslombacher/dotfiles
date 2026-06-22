-- Bootstrap Lazy vim package manager
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Plugging the plugins into the editor
require("lazy").setup({
  -- Highlight todo in comments
  {
    'folke/todo-comments.nvim',
    dependencies = { "nvim-lua/plenary.nvim" },
  },
  
  -- Find and highlight todo in project
  {
    "folke/trouble.nvim",
    dependencies = { "folke/todo-comments.nvim" },
  },

  -- Treesitter
--  {
--    'nvim-treesitter/nvim-treesitter',
--  },
--
  -- Fuzzy finder
--  {
--    'nvim-telescope/telescope.nvim', 
--    dependencies = { 'nvim-lua/plenary.nvim' }
--  },
--  { 
--    'nvim-telescope/telescope-fzf-native.nvim', 
--    build = 'make' 
--  },
  {
    "ibhagwan/fzf-lua",
    -- optional for icon support
    dependencies = { "nvim-tree/nvim-web-devicons" },
  },

  -- Colorschemes
  { 'lunarvim/onedarker.nvim' },
  { 'lunarvim/darkplus.nvim' },
  { 'folke/tokyonight.nvim' },
  { 'Mofiqul/dracula.nvim' },
  { 'catppuccin/nvim' },
  { 'fenetikm/falcon' },
  { 'projekt0n/github-nvim-theme' },
  { 'bluz71/vim-nightfly-colors' },
  { 'bluz71/vim-moonfly-colors' },
  { 'ellisonleao/gruvbox.nvim' },
  { 'tanvirtin/monokai.nvim' },
  { 'EdenEast/nightfox.nvim' },
  { 'navarasu/onedark.nvim' },

  -- Statusline
  {
    'nvim-lualine/lualine.nvim',
    dependencies = {
      { 'nvim-tree/nvim-web-devicons', lazy = true },
    },
  },
  {
    'archibate/lualine-time'
  },

  -- 1. Swap to the official self-contained client
  {
    "github/copilot.vim",
    lazy = false,
    init = function()
      -- Disable default <Tab> maps to avoid clashing with your completion menus
      vim.g.copilot_no_tab_map = true
      
      -- Force the engine to respect the active system proxy certificates
      vim.g.copilot_proxy_strict_ssl = true
      vim.g.copilot_node_command = "node"
      vim.g.copilot_node_command = "/usr/bin/node"
      vim.g.copilot_auth_provider_url = "https://zeiss.ghe.com"
      vim.g.copilot_enterprise_uri = "https://zeiss.ghe.com"
      vim.env.GITHUB_ENTERPRISE_HOST = "zeiss.ghe.com"
      vim.env.GITHUB_API_URL = "https://zeiss.ghe.com/api/v3"
      vim.env.COPILOT_ENTERPRISE_HOST = "zeiss.ghe.com"
      vim.env.COPILOT_API_URL = "https://zeiss.ghe.com/api/v3"
    end,
    config = function()
      -- Map Ctrl + J to accept suggestions inline cleanly
      vim.keymap.set('i', '<C-J>', 'copilot#Accept("\\<CR>")', {
        expr = true,
        replace_keycodes = false,
        desc = "Accept Copilot Suggestion"
      })
    end,
  },

  -- 2. Keep CopilotChat, but tell it to use the official vim engine as its backend provider
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    dependencies = {
      { "github/copilot.vim" }, 
      { "nvim-lua/plenary.nvim" },
    },
    opts = {
      debug = false,
      -- This forces the chat window to talk to the official engine instead of a Lua LSP
      copilot_privilege_provider = "copilot.vim", 
    },
    keys = {
      { "<leader>cc", "<cmd>CopilotChatToggle<cr>", desc = "Toggle Copilot Chat" },
    },
  },

  -- AutoClose Brackets
  {
    'windwp/nvim-autopairs',
  },

  -- Tables in vim
  {
    'dhruvasagar/vim-table-mode',
  },

  -- CMP Plugins
  {
    'hrsh7th/nvim-cmp',
    dependencies = {
      -- 'neovim/nvim-lspconfig',
      -- 'hrsh7th/cmp-nvim-lsp',
      'hrsh7th/cmp-buffer',
      'hrsh7th/cmp-path',
      'hrsh7th/cmp-cmdline',
      'f3fora/cmp-spell',
      'L3MON4D3/LuaSnip',
      'saadparwaiz1/cmp_luasnip',
      -- 'rafamadriz/friendly-snippets', -- Uncommented
    },
  },

  -- Distraction free writing
  {
    'folke/zen-mode.nvim',
  },

  -- TrueZen
  {
    'folke/twilight.nvim',
  },
})
