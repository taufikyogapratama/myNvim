return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		-- Aktifkan mesin animasi bawaan snacks
		animate = {
			enabled = true,
			duration = { step = 15, total = 250 }, -- Kecepatan animasi halus (ms)
			easing = "outCubic",
		},
		-- Garis panduan indentasi & kotak blok beranimasi
		indent = {
			enabled = true,
			indent = {
				char = "│", -- Garis tipis untuk indentasi biasa
			},
			scope = {
				enabled = true,
				char = "│",
			},
			-- Ini yang membuat garis melengkung dari kurung buka ke kurung tutup!
			chunk = {
				enabled = true,
				only_current = true, -- Hanya animasikan blok tempat kursor berada
				char = {
					corner_top = "╭",
					corner_bottom = "╰",
					horizontal = "─",
					vertical = "│",
					arrow = ">",
				},
			},
		},
	},
}
