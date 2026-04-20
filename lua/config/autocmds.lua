vim.filetype.add({
  extension = {
    erb = "eruby",
  },
  pattern = {
    [".*%.html%.erb"] = "eruby",
  },
})

local yank_group = vim.api.nvim_create_augroup("user_yank_highlight", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
  group = yank_group,
  callback = function()
    vim.highlight.on_yank()
  end,
})
