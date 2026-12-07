local map = vim.keymap.set

-- Neotree
map("n", "<leader>e", "<cmd>Neotree toggle<cr>", {desc = "Toggle neotree"})
map("n", "<C-f>", "<cmd>noh<cr>", {desc = "clear highlight search"})
