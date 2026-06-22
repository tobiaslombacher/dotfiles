local status_ok, fzf = pcall(require, "fzf-lua")
if not status_ok then
    return
end

local function is_windows()
    return package.config:sub(1, 1) == '\\'
end

local quote = is_windows() and '"' or "'"
local rg_arg_quote = is_windows() and '"' or "'"

-- Define your journal root path here
local journal_path = is_windows() and 'C:\\journal\\journal' or '~/journal/journal'

local base_rg_opts =
    '--hidden --line-number --column --smart-case '
    .. '--glob ' .. quote .. '*.md' .. quote
    .. ' --glob ' .. quote .. '*.lua' .. quote
    .. ' --glob ' .. quote .. '*.txt' .. quote
    .. ' --glob ' .. quote .. '!.git/' .. quote
    .. ' --glob ' .. quote .. '!node_modules/' .. quote
    .. ' --glob ' .. quote .. '!build/' .. quote
    .. ' --glob ' .. quote .. '!dist/' .. quote
    .. ' --glob ' .. quote .. '!target/' .. quote

fzf.setup({
    grep = {
        rg_opts = base_rg_opts,
        -- KEY CHANGE: Always search within journal_path instead of cwd
        cwd = journal_path,
    },
    actions = {
        ['default'] = {
            match_mode = 'fuzzy',
            match_params = {
                ['case'] = 'ignore',
            },
        },
    },
})

fzf.search_yaml_tags = function()
    local search_opts = base_rg_opts
        .. ' -e ' .. rg_arg_quote .. '^\\s*tags:' .. rg_arg_quote

    vim.notify("YAML Tags Search", vim.log.levels.INFO)
    fzf.grep({
        prompt = 'YAML Tag > ',
        rg_opts = search_opts,
        search = '',
        silent = true,
        -- KEY CHANGE: scope the search to journal_path
        cwd = journal_path,
    })
end

fzf.search_inline_tags = function()
    local search_opts = base_rg_opts
        .. ' -e ' .. rg_arg_quote .. ':\\w+' .. rg_arg_quote

    vim.notify("Inline Tags Search", vim.log.levels.INFO)
    fzf.grep({
        prompt = 'Inline Tag > ',
        rg_opts = search_opts,
        search = '',
        silent = true,
        -- KEY CHANGE: scope the search to journal_path
        cwd = journal_path,
    })
end
