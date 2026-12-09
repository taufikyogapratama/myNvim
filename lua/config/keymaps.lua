local map = vim.keymap.set

map("n", "<C-f>w", "<cmd>noh<cr>", { desc = "clear highlight search" })

-- Snacks Start
-- File Explorer
map("n", "<leader>e", function()
	Snacks.explorer()
end, { desc = "File Explorer" })

map("n", "<C-e>F", function()
	Snacks.picker.buffers()
end, { desc = "Buffers" })

map("n", "<C-e>f", function()
	Snacks.picker.files()
end, { desc = "Find Files" })

map("n", "<C-f>a", function()
	Snacks.picker.grep()
end, { desc = "Grep" })

map("n", "<C-g>s", function()
	Snacks.picker.git_status()
end, { desc = "Git Status" })

map("n", "<C-g>b", function()
	Snacks.picker.git_branches()
end, { desc = "Git Branches" })

map("n", "<C-t>", function()
	Snacks.terminal()
end, { desc = "Toggle Terminal" })

--keluar dari mode terminal
vim.keymap.set("t", "<C-t>c", "<C-\\><C-n>", { desc = "Keluar dari Terminal Mode" })

map("n", "<C-e>d", function()
	Snacks.bufdelete()
end, { desc = "Delete Buffer" })
-- Snack end

-- Buffers
map("n", "<S-Tab>", "<cmd>bn<cr>", { desc = "next buffer" })
