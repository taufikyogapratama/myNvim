vim.g.mapleader = " "
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.cursorline = true
vim.opt.fillchars = { eob = " " }
vim.opt.termguicolors = true

-- Pengaturan tampilan error & warning (Diagnostics)
vim.diagnostic.config({
  virtual_text = {
    prefix = "●", -- Ikon titik di sebelah kanan kode sebelum pesan error
    spacing = 4,
  },
  underline = true,          -- Menggarisbawahi kode yang error
  update_in_insert = false,  -- Jangan ganggu saat masih mengetik; munculkan setelah keluar mode Insert
  severity_sort = true,      -- Urutkan error paling parah lebih dulu
})

