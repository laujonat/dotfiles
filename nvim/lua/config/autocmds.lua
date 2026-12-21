local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- Trim trailing whitespace on save
autocmd("BufWritePre", {
  group = augroup("TrimWhitespace", { clear = true }),
  pattern = "*",
  callback = function()
    local pos = vim.api.nvim_win_get_cursor(0)
    vim.cmd([[%s/\s\+$//e]])
    vim.api.nvim_win_set_cursor(0, pos)
  end,
})

-- Restore cursor position on file open
autocmd("BufReadPost", {
  group = augroup("RestoreCursor", { clear = true }),
  pattern = "*",
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local line_count = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= line_count then
      vim.api.nvim_win_set_cursor(0, mark)
    end
  end,
})

-- Force markdown filetype for .md files
autocmd({ "BufRead", "BufNewFile" }, {
  group = augroup("MarkdownFt", { clear = true }),
  pattern = "*.md",
  command = "set filetype=markdown",
})

-- Text files: wider textwidth
autocmd("FileType", {
  group = augroup("TextWidth", { clear = true }),
  pattern = "text",
  command = "setlocal textwidth=108",
})
