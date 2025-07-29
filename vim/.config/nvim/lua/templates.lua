-- templates.lua

-- Java template
vim.api.nvim_create_autocmd("BufNewFile", {
  pattern = "*.java",
  callback = function()
    local filename = vim.fn.expand("%:t:r")
    local lines = {
      "public class " .. filename .. " {",
      "    ",
      "}"
    }
    vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
    vim.cmd("normal! 2G4l")
  end
})

-- Markdown checklist tylko dla 'wcd*.md'
vim.api.nvim_create_autocmd("BufNewFile", {
  pattern = "wcd*.md",
  command = "0r ~/.config/nvim/templates/markdown.md"
})
