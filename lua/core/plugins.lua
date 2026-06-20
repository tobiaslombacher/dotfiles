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

  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "InsertEnter", -- load when you enter Insert mode
    dependencies = {
      -- Optional NES backend; keep or remove depending on need
      "copilotlsp-nvim/copilot-lsp",
    },
    init = function()
      -- Enterprise / GHES config that worked for github/copilot.vim
      vim.g.copilot_enterprise_url      = "https://zeiss.ghe.com/"
      vim.g.copilot_auth_provider_url   = "https://zeiss.ghe.com/"
      vim.env.COPILOT_ENTERPRISE_URL    = "https://zeiss.ghe.com/"
      vim.env.COPILOT_AUTH_PROVIDER_URL = "https://zeiss.ghe.com/"
    end,
    config = function()
      -- CHANGED: from user.copilot to core.copilot
      require("core.copilot")
    end,
  },

  {
    "zbirenbaum/copilot-cmp",
    dependencies = { "zbirenbaum/copilot.lua" },
    config = function()
      -- CHANGED: from user.copilot_cmp to core.copilot_cmp
      require("core.copilot_cmp")
    end,
  },

  {
    "CopilotC-Nvim/CopilotChat.nvim",
    dependencies = {
      { "nvim-lua/plenary.nvim", branch = "master" },
      { "zbirenbaum/copilot.lua" },
    },
    cmd = {
      "CopilotChat",
      "CopilotChatOpen",
      "CopilotChatClose",
      "CopilotChatToggle",
      "CopilotChatReset",
      "CopilotChatSave",
      "CopilotChatLoad",
      "CopilotChatPrompts",
      "CopilotChatModels",
    },
    config = function()
      require("core.copilotchat")
    end,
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
