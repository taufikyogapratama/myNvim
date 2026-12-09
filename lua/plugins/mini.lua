return {
	"nvim-mini/mini.nvim",
	version = false,
	config = function()
		require("mini.ai").setup() -- Textobjects lebih pintar (around/inside)
		require("mini.surround").setup() -- Tambah/hapus/ganti tanda kurung atau kutip (sa, sd, sr)
		require("mini.comment").setup() -- Komentar cepat (gcc / gc)
		require("mini.statusline").setup() -- Statusline ringan di bagian bawah
	end,
}
