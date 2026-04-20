local map = vim.keymap.set

map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Find files" })
map("n", "<leader>fs", "<cmd>Telescope live_grep<cr>", { desc = "Find string" })
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Find buffers" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>", { desc = "Recent files" })
map("n", "<leader>fc", "<cmd>Telescope commands<cr>", { desc = "Find commands" })
map("n", "<leader>fk", "<cmd>Telescope keymaps<cr>", { desc = "Find keymaps" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", { desc = "Help tags" })
map("n", "<leader>ee", "<cmd>Neotree filesystem position=right toggle<cr>", { desc = "Explorer toggle" })
map("n", "<leader>ef", "<cmd>Neotree source=filesystem position=right action=show reveal<cr>", { desc = "Explorer reveal file" })

map("n", "<leader>tn", "<cmd>tabnew<cr>", { desc = "New tab" })
map("n", "<leader>tl", "<cmd>tabnext<cr>", { desc = "Next tab" })
map("n", "<leader>th", "<cmd>tabprevious<cr>", { desc = "Previous tab" })
map("n", "<leader>tc", "<cmd>tabclose<cr>", { desc = "Close tab" })
map("n", "<leader>ts", function()
  require("utils.tabs").pick()
end, { desc = "Show tabs" })

map("n", "<leader>?", "<cmd>WhichKey <leader><cr>", { desc = "Show keymaps" })
