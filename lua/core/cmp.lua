local cmp_status_ok, cmp = pcall(require, "cmp")
if not cmp_status_ok then return end

local snip_status_ok, luasnip = pcall(require, "luasnip")
if not snip_status_ok then
  return
end

-- require("luasnip/loaders/from_vscode").lazy_load()
require("luasnip/loaders/from_lua").load({paths = {"C:/lombacher/PortableApps/_neovim/nvim/lua/snippets/my-snippets.lua"} })

local check_backspace = function()
  local col = vim.fn.col "." - 1
  return col == 0 or vim.fn.getline("."):sub(col, col):match "%s"
end

--   פּ ﯟ   some other good icons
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

-- find more here: https://www.nerdfonts.com/cheat-sheet
cmp.setup {
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body) -- For `luasnip` users.
    end,
  },
  mapping = {
    ["<Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item() -- Select the next item in the completion list.
      elseif luasnip.expandable() then
        luasnip.expand()
      elseif luasnip.expand_or_jumpable() then
        luasnip.expand_or_jump()
      elseif check_backspace() then
        fallback()
      else
        fallback()
      end
    end, {
      "i",
      "s",
    }),
    ["<S-Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item() -- Select the previous item in the completion list.
      else
        fallback()
      end
    end, {
      "i",
      "s",
    }),
    ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Confirm the selected item.
  },

  formatting = {
    fields = { "kind", "abbr", "menu" },
    format = function(entry, vim_item)
      -- Kind icons
      vim_item.kind = string.format("%s", kind_icons[vim_item.kind])
      vim_item.menu = ({
        nvim_lsp = "[LSP]",
        luasnip = "[Snippet]",
        buffer = "[Buffer]",
        path = "[Path]",
        spell = "[spell]",
        all = "[all]",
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
      -- --- CRITICAL FIX: Explicit Path Options ---
      {
          name = "path",
          option = {
            -- Ensures path completion is active across all filetypes
            filetypes = { "*" }, 
            -- Optional: Adds a trailing slash when completing directories
            trailing_slash = true, 
          }
      },
      -- ---------------------------------------------
      { name = "spell"},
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
    ghost_text = false,
    native_menu = false,
  },
}
