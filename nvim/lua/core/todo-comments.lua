local status_ok, todo_comments = pcall(require, "todo-comments")
if not status_ok then
  return
end

-- Platform-Specific Glob Definitions
local is_windows = package.config:sub(1, 1) == '\\'
local temp_file_exclude = {
  '--glob=!*~',       -- Exclude files ending with ~ (Vim/Emacs backups)
  '--glob=!*#',       -- Exclude files starting with # (Emacs auto-save)
  '--glob=!*.s[w|o|p]*', -- Exclude common swap files (.swp, .swo)
}

local rg_globs
if is_windows then
  -- Windows explicit arguments
  rg_globs = temp_file_exclude
else
  -- Linux/Unix uses the same temp file exclusions
  rg_globs = temp_file_exclude
end

-- Define the core file inclusion glob based on OS
local file_type_glob
if is_windows then
  -- Windows needs separate globs in the list
  file_type_glob = {
    '--glob=*.md',
    '--glob=*.txt',
    '--glob=*.lua'
  }
else
  -- Linux/Unix can use the single, braced glob
  file_type_glob = {
    '--glob=*.{md,txt,lua}'
  }
end

todo_comments.setup({
  signs = true,
  sign_priority = 8,
  -- FILE TYPE FILTERING INTEGRATION
  extra_args = rg_globs,

  -- Keywords recognized as todo comments
  keywords = {
    TODO = { icon = "T ", color = "#ED3A7C", alt = { "FIX", "FIXME", "BUG"} },
    PLAN = { icon = "P ", color = "#FBBF24", alt = { "HACK"} },
    WARN = { icon = "W ", color = "#761D3E", alt = { "WARNING", "IDEA" } },
    PERF = { icon = "O ", color = "#DC2626", alt = { "WIP", "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
    NOTE = { icon = "I ", color = "#D3BDF9", alt = { "INFO" } },
    TEST = { icon = "T ", color = "#C1E288", alt = { "TESTING", "PASSED", "FAILED" } },
    TRACK = {icon = "W ", color = "#7C3AED", alt = { ""} },
    --TODO = { icon = "T", color = "#FA6775", alt = { "FIX", "FIXME", "BUG" } },
    --PLAN = { icon = "P", color = "#0080C0", alt = { "TASK", "WARN" } },
    --WIP = { icon = "R", color = "#80C060", alt = { } },
    --WATCH = { icon = "w", color = "#80C060", alt = { } } 
    --INFO = { icon = "I", color = "#3FB498", alt = { "IDEA", "WATCH" } },
  },
  gui_style = {
    fg = "NONE",
    bg = "BOLD",
  },
  merge_keywords = true,

  highlight = {
    multiline = false,
    multiline_pattern = "^.",
    multiline_context = 10,
    before = "",
    keyword = "wide_bg",
    after = "",
    pattern = [[.*<(KEYWORDS)\s*:]],
    -- pattern = [[.*<(KEYWORDS)\b]],  -- Matches keywords without a colon
    comments_only = false,
    max_line_len = 400,
  },
    -- Note: This 'exclude' is for *highlighting*, not searching.
    exclude = { },

  -- DIRECTORY AND FILE EXCLUSION LIST
  exclude = {
    -- Common project directories
    "node_modules",
    "target",
    ".git",
    "vendor",
    "build",
    "deps",
    -- Temporary and cache directories
    "__pycache__",
    "dist",
    "out",
    "temp",
    -- Common temporary/lock file patterns (mostly redundant due to rg_globs, but good for cleanup)
    "*.bak",   -- Backup files
    "*.tmp",   -- Temp files
    "*.cache", -- Cache files
  },

  search = {
    command = "rg",
    args = {
--      "--max-depth=0", -- NEW: Limits search to current directory only
      "--u",
      "--follow",
      "--color=never",
      "--no-heading",
      "--with-filename",
      "--line-number",
      "--column",
      -- Inject file types here
      unpack(file_type_glob)
    },
    pattern = [[\b(KEYWORDS):]],
    -- pattern = [[\b(KEYWORDS)\b]],  -- Matches keywords without a colon
  },
})

