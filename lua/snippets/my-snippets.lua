local ls = require("luasnip")

-- Shorthands for snippet nodes
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local c = ls.choice_node
local d = ls.dynamic_node

-- Setup LuaSnip
ls.setup({
	history = true,
	update_events = "TextChanged,TextChangedI",
	delete_check_events = "TextChanged",
	ext_opts = {
		[require("luasnip.util.types").choiceNode] = {
			active = {
				virt_text = { { "choiceNode", "Comment" } },
			},
		},
	},
	ext_base_prio = 300,
	ext_prio_increase = 1,
	enable_autosnippets = true,
	store_selection_keys = "<Tab>",
	ft_func = function()
		return vim.split(vim.bo.filetype, ".", true)
	end,
})

-- Date and time functions
local function formatted_date()
	local date_table = os.date("*t")
	local month_name = os.date("%B", os.time(date_table))
	local week_number = os.date("%V", os.time(date_table))
	local day_name = os.date("%a", os.time(date_table))
	local formatted_date = string.format("%s %02d, %d w%s %s %s", month_name, date_table.day, date_table.year, week_number, day_name, os.date("%H:%M"))
	return { formatted_date }
end

-- NEW FUNCTION FOR SHORT DATE
local function formatted_short_date()
	local date_table = os.date("*t")
	local month_name = os.date("%B", os.time(date_table))
	local short_date = string.format("%s %02d, %d", month_name, date_table.day, date_table.year)
	return { short_date }  -- Return the computed short_date
end

-- Calculate tomorrow's date
local function calculate_tomorrow()
	local timestamp = os.time()
	local dt1 = os.date("*t", timestamp)
	local endtime = os.time({ day = dt1.day + 1, month = dt1.month, year = dt1.year })
	return endtime
end

local function formatted_tomorrow_date()
	local tomorrow = calculate_tomorrow()
	local month_name = os.date("%B", tomorrow)
	local week_number = os.date("%V", tomorrow)
	local day_name = os.date("%a", tomorrow)
	local formatted_date = string.format("%s %02d, %d w%s %s %s", month_name, os.date("%d", tomorrow), os.date("%Y", tomorrow), week_number, day_name, os.date("%H:%M", tomorrow))
	return { formatted_date }
end

-- Recursive dynamic snippet
local rec_ls
rec_ls = function()
  return s(nil, c(1, {
    t(""),
    s(nil, { t({ "", "\t\\item " }), i(1), d(2, rec_ls, {}) }),
  }))
end

-- Snippet definitions
ls.add_snippets("all", {
  s("jd", {
    t({"## "}), f(formatted_date, {}),
    t({"", "", ""}),
    t({"---"}),
--    t({"", ""}),
  }, { desc = 'day today' }),

  s("jt", {
    t({"## "}), f(formatted_tomorrow_date, {}),
  }, { desc = 'day tomorrow' }),

  s("js", {
    t({""}), f(formatted_short_date, {}),
  }, { desc = 'day short' }),

  s("je", {
    t({"## "}), i(1, "header"), t({"", "", ""}),
    f(formatted_date, {}),
    t({"", "", ""}), i(2, "notes"),
    t({"", "", ""}),
    t({"---"}),
    t({"", ""}),
  }, { desc = 'journal entry' }),

  s("ai", {
    t({'- ['}), i(1, ' '), t({'] '}),
  }, { desc = 'insert a checkbox' }),

  s("td", { t({"TODO:"}) }, { desc = 'TODO:' }),
  s("tp", { t({"PLAN:"}) }, { desc = 'PLAN:' }),
  s("ti", { t({"INFO:"}) }, { desc = 'INFO:' }),
  s("tt", { t({"TRACK:"}) }, { desc = 'TRACK:' }),
  s("tc", { t({"DECIS:"}) }, { desc = 'DECISion:' }),
})

-- Autosnippets
ls.add_snippets("all", {
	s("autotrigger", { t("autosnippet") }),
}, {
	type = "autosnippets",
	key = "all_auto",
})

-- Extend filetypes
ls.filetype_extend("lua", { "c" })
ls.filetype_set("cpp", { "c" })

-- Load snippets from VSCode-like packages
-- require("luasnip.loaders.from_vscode").load({ include = { "all", "python" } })
-- require("luasnip.loaders.from_vscode").load({ paths = { "~/.config/nvim/lua/snippets" } })
-- require("luasnip.loaders.from_vscode").lazy_load()

-- Extend filetypes for snipmate format
ls.filetype_extend("all", { "_" })

