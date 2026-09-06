-- General
vim.opt.fillchars = { eob = " " }
vim.g.mapleader = " "
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.cursorline = true
-- for nvim tree start
-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
-- optionally enable 24-bit colour
vim.opt.termguicolors = true
-- nvim tree end
vim.diagnostic.config({
  virtual_text = true, -- Menampilkan pesan error langsung di samping baris kode
  signs = true,        -- Menampilkan ikon di margin kiri (gutter)
  underline = true,    -- Garis bawah merah/kuning pada teks yang error
  update_in_insert = false, -- Tidak memperbarui error saat sedang mengetik (agar tidak mengganggu)
})

-- lazy
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    {
      "nvim-tree/nvim-tree.lua",
      config = function()
        require("nvim-tree").setup()
      end
    },
    {
      "nvim-tree/nvim-web-devicons"
    },
    {
      'akinsho/bufferline.nvim',
      version = "*", 
      dependencies = 'nvim-tree/nvim-web-devicons',
      config = function()
        require("bufferline").setup{}
      end
    },
    {
      'windwp/nvim-autopairs',
      event = "InsertEnter",
      config = true
    },
    {
      "mason-org/mason.nvim",
      opts = {}
    },
    {
      "mason-org/mason-lspconfig.nvim",
      opts = {},
      dependencies = {
        { "mason-org/mason.nvim", opts = {} },
        "neovim/nvim-lspconfig",
      },
      config = function()
        require("mason-lspconfig").setup {
        automatic_enable = {
          "ts_ls"
        }
      }
      end
    },
    { 
      "catppuccin/nvim", 
      name = "catppuccin", 
      priority = 1000,
      config = function()
        require("catppuccin").setup({
          flavour = macchiato
        })
        vim.cmd.colorscheme "catppuccin-nvim"
      end
    },
  },
  defaults = {
    -- By default, only LazyVim plugins will be lazy-loaded. Your custom plugins will load during startup.
    -- If you know what you're doing, you can set this to `true` to have all your custom plugins lazy-loaded by default.
    lazy = false,
    -- It's recommended to leave version=false for now, since a lot the plugin that support versioning,
    -- have outdated releases, which may break your Neovim install.
    version = false, -- always use the latest git commit
    -- version = "*", -- try installing the latest stable version for plugins that support semver
  },
  -- install = { colorscheme = { "tokyonight", "habamax" } },
  checker = {
    enabled = false, -- check for plugin updates periodically
    notify = false, -- notify on update
  }, -- automatically check for plugin updates
})


-- keymaps
vim.keymap.set("n", "<C-s>", ":w<CR>", {silent = true})
vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", {silent = true})
vim.keymap.set("n", "<C-h>", "<C-w>h", {silent = true})
vim.keymap.set("n", "<C-l>", "<C-w>l", {silent = true})
vim.keymap.set("n", "<Tab>", ":BufferLineCycleNext<CR>", {silent = true})
vim.keymap.set("n", "<S-Tab>", ":BufferLineCyclePrev<CR>", {silent = true})
vim.keymap.set("n", "<leader>x", ":bdelete<CR>", {silent = true})
vim.keymap.set("n", "<leader>f", ":noh<CR>", {silent = true})
