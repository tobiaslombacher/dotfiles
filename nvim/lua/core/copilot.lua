return {
  {
    "github/copilot.vim",
    lazy = false,
    init = function()
      -- CRITICAL: Prevent copilot from binding to <Tab> automatically
      vim.g.copilot_no_tab_map = true
      vim.g.copilot_assume_mapped = true

      vim.g.copilot_proxy_strict_ssl = true
      vim.g.copilot_node_command = "/usr/bin/node"
      vim.g.copilot_auth_provider_url = "https://zeiss.ghe.com"
      vim.g.copilot_enterprise_uri = "https://zeiss.ghe.com"
    end,
    config = function()
      -- Leave empty
    end,
  },
  
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    dependencies = {
      { "github/copilot.vim" },
      { "nvim-lua/plenary.nvim" },
    },
    opts = {
      debug = false,
      copilot_privilege_provider = "copilot.vim",
    },
  }
}
