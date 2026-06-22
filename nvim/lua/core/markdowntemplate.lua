local M = {}

function M.setup()
  vim.api.nvim_create_augroup("MarkdownTemplate", { clear = true })

  -- Autocommand for new Markdown files
  vim.api.nvim_create_autocmd("BufNewFile", {
    pattern = "*.md",
    callback = function()
      local filename = vim.fn.expand('%:t')
      local date = os.date("%B %d, %Y")
      local time = os.date("%H:%M")
      local template = string.format([[
---
title: %s
author: Tobias Lombacher
date: %s
time: %s
tags: []
---
]], filename, date, time)

      vim.api.nvim_buf_set_lines(0, 0, 0, false, vim.split(template, "\n"))
      vim.cmd("normal! G")
      vim.cmd("normal! k")
    end,
  })

  -- Autocommand for opening existing Markdown files
  vim.api.nvim_create_autocmd("BufReadPost", {
    pattern = "*.md",
    callback = function()
      -- Find the line number of the end of the YAML header
      local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
      for i, line in ipairs(lines) do
        if line:match("^---$") and i > 1 then
          vim.cmd(string.format("normal! %dG", i + 1))
          break
        end
      end
    end,
  })
end

return M

