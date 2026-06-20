-- Shorten function name
local keymap = vim.keymap.set
local opts = { silent = true }

-- Remap space as leader key
keymap("", "<Space>", "<Nop>", opts)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Normal Mode Keymaps
keymap("n", "<C-h>", "<C-w>h", opts)
keymap("n", "<C-j>", "<C-w>j", opts)
keymap("n", "<C-k>", "<C-w>k", opts)
keymap("n", "<C-l>", "<C-w>l", opts)

keymap("n", "<leader>c", ":Lex 30<CR>", opts)

-- Resize with arrows
keymap("n", "<C-Up>", ":resize -2<CR>", opts)
keymap("n", "<C-Down>", ":resize +2<CR>", opts)
keymap("n", "<C-Left>", ":vertical resize -2<CR>", opts)
keymap("n", "<C-Right>", ":vertical resize +2<CR>", opts)

-- Navigate buffers
keymap("n", "<S-l>", ":bnext<CR>", opts)
keymap("n", "<S-h>", ":bprevious<CR>", opts)

-- Clear highlights
keymap("n", "<leader>h", "<cmd>nohlsearch<CR>", opts)

-- Close buffers
keymap("n", "<S-q>", "<cmd>Bdelete!<CR>", opts)

-- Visual Mode Keymaps
keymap("v", "<", "<gv", opts)
keymap("v", ">", ">gv", opts)

-- Move text up and down
keymap("v", "<A-j>", ":m .+1<CR>==", opts)
keymap("v", "<A-k>", ":m .-2<CR>==", opts)
keymap("v", "p", '"_dP', opts)

-- Visual Block Mode Keymaps
keymap("x", "J", ":move '>+1<CR>gv-gv", opts)
keymap("x", "K", ":move '<-2<CR>gv-gv", opts)
keymap("x", "<A-j>", ":move '>+1<CR>gv-gv", opts)
keymap("x", "<A-k>", ":move '<-2<CR>gv-gv", opts)

-- Plugins --

-- NvimTree
keymap("n", "<leader>e", ":Lexplore<CR>", opts)

-- Git
keymap("n", "<leader>gg", "<cmd>lua _LAZYGIT_TOGGLE()<CR>", opts)

-- LuaSnip
vim.keymap.set({"i", "s"}, "<C-L>", function() ls.jump(1) end, {silent = true})
vim.keymap.set({"i", "s"}, "<C-J>", function() ls.jump(-1) end, {silent = true})
vim.keymap.set({"i", "s"}, "<C-E>", function()
	if ls.choice_active() then
		ls.change_choice(1)
	end
end, {silent = true})

-- Comment
keymap("n", "<leader>/", "<cmd>lua require('Comment.api').toggle.linewise.current()<CR>", opts)
keymap("x", "<leader>/", "<esc><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<CR>", opts)

-- DAP
keymap("n", "<leader>db", "<cmd>lua require'dap'.toggle_breakpoint()<cr>", opts)
keymap("n", "<leader>dc", "<cmd>lua require'dap'.continue()<cr>", opts)
keymap("n", "<leader>di", "<cmd>lua require'dap'.step_into()<cr>", opts)
keymap("n", "<leader>do", "<cmd>lua require'dap'.step_over()<cr>", opts)
keymap("n", "<leader>dO", "<cmd>lua require'dap'.step_out()<cr>", opts)
keymap("n", "<leader>dr", "<cmd>lua require'dap'.repl.toggle()<cr>", opts)
keymap("n", "<leader>dl", "<cmd>lua require'dap'.run_last()<cr>", opts)
keymap("n", "<leader>du", "<cmd>lua require'dapui'.toggle()<cr>", opts)
keymap("n", "<leader>dt", "<cmd>lua require'dap'.terminate()<cr>", opts)

-- LSP
keymap("n", "<leader>lf", "<cmd>lua vim.lsp.buf.format{ async = true }<cr>", opts)

-- Tabularize
keymap("n", "<leader>t", ":Tabularize /|<cr>", opts)
keymap("v", "<leader>t", ":Tabularize /|<cr>", opts)

-- Pandoc
keymap("n", "<leader>pan", "<cmd>execute '! pandoc -s --pdf-engine=pdflatex --verbose --from markdown-yaml_metadata_block --variable mainfont=IBMPlexMono --template eisvogel --number-sections --toc --listings --highlight-style kate -V colorlinks=true -V linkcolor=blue -V urlcolor=blue -V toccolor=gray -o ' .. expand('%:r') .. '.pdf %'<cr>", opts)
keymap("n", "<leader>panh", "<cmd>! fileout=$(echo %|sed 's|.md|.html|'); pandoc -c jez-theme.css --standalone --number-sections --toc --listings --template jez-template.html6 --highlight-style kate --columns 120 -V colorlinks=true -V linkcolor=blue -V urlcolor=blue -V toccolor=gray -f markdown-tex_math_dollars -o $fileout % <cr>", opts)

-- Colorscheme
keymap("n", "<leader>dt", "<cmd>colorscheme github_dark_high_contrast<cr>", opts)
keymap("n", "<leader>lt", "<cmd>colorscheme github_light<cr>", opts)

-- Keymaps for fzf-lua
keymap('n', '<leader>ff', ":lua require('fzf-lua').files()<CR>", { noremap = true, silent = true })
keymap('n', '<leader>fg', ":lua require('fzf-lua').live_grep()<CR>", { noremap = true, silent = true })
keymap('n', '<leader>fb', ":lua require('fzf-lua').buffers()<CR>", { noremap = true, silent = true })
keymap('n', '<leader>fh', ":lua require('fzf-lua').help_tags()<CR>", { noremap = true, silent = true })
keymap('n', '<leader>fy', ":lua require('fzf-lua').search_yaml_tags()<CR>", { noremap = true, silent = true })
keymap('n', '<leader>fi', ":lua require('fzf-lua').search_inline_tags()<CR>", { noremap = true, silent = true })

-- Markdown settings
-- vim.g.markdown_recommended_style = 1
-- vim.g.markdown_folding = 2
-- vim.g.markdown_enable_folding = 2

-- Macros
vim.fn.setreg("r", "f;i [x]f;a ")  
vim.fn.setreg("t", "$a tag:f;a ") 
