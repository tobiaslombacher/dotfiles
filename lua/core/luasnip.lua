-- File: lua/core/luasnip.lua

-- 1. Load the LuaSnip module
local status_ok, ls = pcall(require, "luasnip")
if not status_ok then
    -- If LuaSnip is not installed or failed to load, stop here.
    return
end

-- 2. Define keymaps (using the global vim.keymap.set)
-- Navigate forward through snippet placeholders
vim.keymap.set({"i", "s"}, "<C-L>", function() ls.jump(1) end, {silent = true})

-- Navigate backward through snippet placeholders
vim.keymap.set({"i", "s"}, "<C-J>", function() ls.jump(-1) end, {silent = true})

-- Change the current choice in a choice node
vim.keymap.set({"i", "s"}, "<C-E>", function()
	if ls.choice_active() then
		ls.change_choice(1)
	end
end, {silent = true})

-- 3. Load friendly snippets (optional, but commonly done here)
require("luasnip.loaders.from_vscode").lazy_load()
