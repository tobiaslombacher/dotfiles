-- somehow the sequence plays a role, so maybe play around with it if the results are not as expected.:

-- vim.g.table_mode_corner_corner = '+'
-- vim.g.table_mode_separator = '|'
vim.g.table_mode_header_fillchar = '-'
-- vim.g.table_mode_fillchar = '-'
vim.g.table_mode_align_char = ':'
vim.g.table_mode_corner = '+'
--
-- for + tables
-- local function start_table()
  -- here comes the function
-- end
-- function! s:isAtStartOfLine(mapping)
--  vim.text_before_cursor = getline('.')[0 : col('.')-1]
--  vim.mapping_pattern = '\V' . escape(a:mapping, '\')
--  vim.comment_pattern = '\V' . escape(substitute(&l:commentstring, '%s.*$', '', ''), '\')
--  return (text_before_cursor =~? '^' . ('\v(' . comment_pattern . '\v)?') . '\s*\v' . mapping_pattern . '\v$')
-- endfunction
--
-- inoreabbrev <expr> <bar><bar>
--	    \ <SID>isAtStartOfLine('\|\|') ?
--          \ '<c-o>:TableModeEnable<cr><bar><space><bar><left><left>' : '<bar><bar>'
-- inoreabbrev <expr> __
--          \ <SID>isAtStartOfLine('__') ?
--          \ '<c-o>:silent! TableModeDisable<cr>' : '__'
