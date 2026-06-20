-- vim.g.mapleader = ' '
--vim.g.maplocalleader = ' '

vim.opt.backup = false                          -- creates a backup file
vim.opt.autochdir = true                        -- changes directory automatically to current file 
vim.opt.writebackup = false 
vim.opt.showmatch = true                        -- show matching brackets
vim.opt.clipboard = "unnamedplus"               -- allows neovim to access the system clipboard
vim.opt.cmdheight = 1                           -- more space in the neovim command line for displaying messages
vim.opt.completeopt = { "menuone", "noselect" } -- mostly just for cmp
vim.opt.conceallevel = 0                        -- so that `` is visible in markdown files
vim.opt.fileencoding = "utf-8"                  -- the encoding written to a file
vim.opt.hlsearch = true                         -- highlight all matches on previous search pattern
vim.opt.ignorecase = true                       -- ignore case in search patterns
vim.opt.mouse = "a"                             -- allow the mouse to be used in neovim
vim.opt.pumheight = 10                          -- pop up menu height
vim.opt.showmode = true				                  -- we want to see things like -- INSERT -- anymore
vim.opt.showtabline = 0                         -- always show tabs
vim.opt.smartcase = true                        -- smart case
vim.opt.smartindent = true                      -- make indenting smarter again
vim.opt.splitbelow = true                       -- force all horizontal splits to go below current window
vim.opt.splitright = true                       -- force all vertical splits to go to the right of current window
vim.opt.swapfile = false                        -- creates a swapfile
vim.opt.termguicolors = true                    -- set term gui colors (most terminals support this)
vim.opt.timeout = true
vim.opt.timeoutlen = 500                        -- time to wait for a mapped sequence to complete (in milliseconds)
vim.opt.undofile = true                         -- enable persistent undo
vim.opt.updatetime = 300                        -- faster completion (4000ms default)
vim.opt.writebackup = false                     -- if a file is being edited by another program (or was written to file while editing with another program), it is not allowed to be edited
vim.opt.expandtab = true                        -- convert tabs to spaces
vim.opt.shiftwidth = 2                          -- the number of spaces inserted for each indentation
vim.opt.tabstop = 2                             -- insert 2 spaces for a tab
vim.opt.cursorline = false                      -- highlight the current line
vim.opt.cursorcolumn = false                    -- highlight the current column for easier indentation
vim.opt.number = true                           -- set numbered lines
vim.opt.scrolloff = 999                         -- to keep the cursor centerd in the middle of the screen
vim.opt.relativenumber = false                  -- set hybrid numbers
vim.opt.laststatus = 3                          -- only the last window will always have a status line
vim.opt.showcmd = false                         -- hide (partial) command in the last line of the screen (for performance)
vim.opt.ruler = false                           -- hide the line and column number of the cursor position
vim.opt.numberwidth = 4                         -- minimal number of columns to use for the line number {default 4}
vim.opt.signcolumn = "yes"                      -- always show the sign column, otherwise it would shift the text each time
vim.opt.wrap = false                            -- display lines as one long line
vim.opt.encoding="utf-8"                        -- The encoding displayed
vim.opt.fileencoding="utf-8"                    -- The encoding written to file
vim.opt.fileformats="unix,dos"
-- vim.opt.scrolloff = 8                        -- minimal number of screen lines to keep above and below the cursor
vim.opt.sidescrolloff = 8                       -- minimal number of screen columns to keep to the left and right of the cursor if wrap is `false`
vim.opt.guifont = "monospace:h17"               -- the font used in graphical neovim applications
vim.opt.fillchars.eob = " "                     -- show empty lines at the end of a buffer as ` ` {default `~`}
vim.opt.shortmess:append "c"                    -- hide all the completion messages, e.g. "-- XXX completion (YYY)", "match 1 of 2", "The only match", "Pattern not found"
vim.opt.whichwrap:append "<,>,[,],h,l"          -- keys allowed to move to the previous/next line when the beginning/end of line is reached
vim.opt.iskeyword:append "-"                    -- treats words with `-` as single words
vim.opt.spelllang = 'en_us,de_de'               -- spellcheck language
-- add a custom dictionary path
-- vim.opt.dictionary = 'C:/path/to/your/dictionary.txt'
-- OR for a Unix-like path (if using WSL or a system dictionary):
-- vim.opt.dictionary = '/usr/share/dict/words'
--
-- i: Current file (include), w: Other buffers (window), k: Dictionary (keyword), b: Buffers in the current directory (buffer), u: Tags files (user tags), t: Tag files (tags)
-- Modify the complete option to include 's' (Spell check keywords)
-- Use 'k' only if you still want a custom dictionary file.
-- Example: '.,w,b,u,t,i,s' (removes 'k', adds 's')
vim.opt.complete = '.,w,b,u,t,i,s'              -- 
vim.opt.spell = true                            -- use spellcheck
-- vim.opt.spellsuggest = 10	                  -- FIX: show only the 9 best options, does not work
vim.opt.foldenable = false                      -- Permanently disables folding (equivalent to :nofoldenable)
vim.opt.foldmethod = "manual"                   -- manual, indent or syntax based (try fastfold plugin)
vim.opt.foldcolumn = "1"                        -- not clear what it does, maybe better to comment out
vim.opt.foldlevelstart = 10                     -- set the fold level at start, default is -1
vim.opt.lazyredraw = true                       -- Prevents redrawing while executing macros
vim.opt.timeoutlen = 300                        -- Shorter timeout for mapped sequences
vim.cmd("syntax on")                            -- enable or disable syntax highlighting on, off
-- vim.opt.foldclose = "all"                    -- all closes automatically when outside the fold, default ""

-- make the OS Clipboard accessible
-- https://ramezanpour.net/post/2022/07/24/access-os-clipboard-in-neovim
--
-- vim.opt.clipboard = vim.opt.clipboard + 'unnamedplus'
vim.opt.linebreak = true

-- remove trailing whitespaces in all files upon save, changed it from the standard to ignore two trailing white spaces such that line breaks in markdown files are kept.
--
vim.api.nvim_create_autocmd("BufWritePre", {
  group = vim.api.nvim_create_augroup("WhitespaceTrim", { clear = true }), -- Use an Augroup
  desc = "Trim trailing whitespace on markdown files",
  pattern = { "*.md" },
  nested = true, -- CRITICAL: Allows the autocmd to run safely within the save event
  -- Recommended command pattern: uses "no file changed" flag (&) and no error (e)
  command = [[%s/\s\+$//e | redraw!]],
})
