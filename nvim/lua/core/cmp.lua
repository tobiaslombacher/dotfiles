local cmp_status_ok, cmp = pcall(require, "cmp")
if not cmp_status_ok then return end

local snip_status_ok, luasnip = pcall(require, "luasnip")
if not snip_status_ok then
  return
end

-- Load local custom snippet files
require("luasnip/loaders/from_lua").load({ paths = { "C:/lombacher/PortableApps/_neovim/nvim/lua/snippets/my-snippets.lua" } })

local check_backspace = function()
  local col = vim.fn.col "." - 1
  return col == 0 or vim.fn.getline("."):sub(col, col):match "%s"
end

local kind_icons = {
  Text = "",
  Method = "m",
  Function = "",
  Constructor = "",
  Field = "",
  Variable = "",
  Class = "",
  Interface = "",
  Module = "",
  Property = "",
  Unit = "",
  Value = "",
  Enum = "",
  Keyword = "",
  Snippet = "",
  Color = "",
  File = "",
  Reference = "",
  Folder = "",
  EnumMember = "",
  Constant = "",
  Struct = "",
  Event = "",
  Operator = "",
  TypeParameter = "",
}

cmp.setup({
  -- Explicitly bind LuaSnip as the required engine handler
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },

  mapping = cmp.mapping.preset.insert({
    ['<C-b>'] = cmp.mapping.scroll_docs(-4),
    ['<C-f>'] = cmp.mapping.scroll_docs(4),
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<C-e>'] = cmp.mapping.abort(),
    
    -- Accept the current highlighted item in the dropdown menu
    ['<CR>'] = cmp.mapping.confirm({ select = true }), 

-- Unified Navigation Routing Engine
    ['<Tab>'] = cmp.mapping(function(fallback)
      -- Fetch the internal structured suggestion object
      local copilot_suggestion = vim.fn['copilot#GetDisplayedSuggestion']()

      -- 1. If dropdown choices are open, step down the menu
      if cmp.visible() then
        cmp.select_next_item()
        
      -- 2. Extract the .text element and check if characters are actively rendered
      elseif copilot_suggestion and copilot_suggestion.text and copilot_suggestion.text ~= "" then
        -- Execute the raw internal copilot acceptance injection
        vim.fn.feedkeys(vim.fn['copilot#Accept'](), '')

      -- 3. If inside a template snippet, jump to the next slot
      elseif luasnip.expand_or_jumpable() then
        luasnip.expand_or_jump()

      -- 4. Otherwise, perform standard text layout indentation
      else
        fallback()
      end
    end, { 'i', 's' }),

    ['<S-Tab>'] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      elseif luasnip.jumpable(-1) then
        luasnip.jump(-1)
      else
        fallback()
      end
    end, { 'i', 's' }),
  }),
 
  formatting = {
    fields = { "kind", "abbr", "menu" },
    format = function(entry, vim_item)
      -- Kind icons
      vim_item.kind = string.format("%s", kind_icons[vim_item.kind])
      vim_item.menu = ({
        nvim_lsp = "[LSP]",
        luasnip  = "[Snippet]",
        buffer   = "[Buffer]",
        path     = "[Path]",
        spell    = "[Spell]",
        all      = "[All]",
      })[entry.source.name]
      return vim_item
    end,
  },

  sources = {
    { name = "nvim_lsp" },
    { name = "luasnip" },
    { 
      name = "buffer",
      option = {
        get_words = function(opts)
          return require('cmp.sources.buffer').get_words(opts)
        end,
        keyword_length = 1,
      }
    },
    {
      name = "path",
      option = {
        filetypes = { "*" }, 
        trailing_slash = true, 
      }
    },
    { name = "spell" },
  },

  confirm_opts = {
    behavior = cmp.ConfirmBehavior.Replace,
    select = false,
  },

  window = {
    documentation = {
      border = { "╭", "─", "╮", "│", "╯", "─", "╰", "│" },
    },
  },

  experimental = {
    -- CRITICAL: Kept false so cmp dropdown never battles copilot's ghost text
    ghost_text = false,
    native_menu = false,
  },
})
