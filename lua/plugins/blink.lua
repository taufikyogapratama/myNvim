return {
  "saghen/blink.cmp",
  version = "*",
  dependencies = { "rafamadriz/friendly-snippets" }, -- Kumpulan snippet bawaan banyak bahasa
  opts = {
    keymap = {
      preset = "default",
      ["<CR>"] = { "accept", "fallback" }, -- Enter untuk pilih
      ["<Tab>"] = { "select_next", "fallback" }, -- Tab untuk geser kebawah
      ["<S-Tab>"] = { "select_prev", "fallback" }, -- Shift tab untuk geser keatas
    },
    appearance = {
      nerd_font_variant = "mono",
    },
    completion = {
      documentation = { auto_show = true }, -- Tampilkan dokumentasi fungsi di sebelahnya
    },
  },
}
