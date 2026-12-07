return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "saghen/blink.cmp",
  },
  config = function()
    -- 1. Jalankan Mason (untuk mengunduh Language Server)
    require("mason").setup()

    -- 2. Daftar bahasa yang ingin otomatis terpasang (bisa kamu tambah/kurangi)
    local servers = {
      "lua_ls",      -- Lua
      "ts_ls",       -- JavaScript / TypeScript
      "pyright",     -- Python
      "html",        -- HTML
      "cssls",       -- CSS
    }

    require("mason-lspconfig").setup({
      ensure_installed = servers,
    })

    -- 3. Hubungkan LSP dengan blink.cmp agar saran method/variabel akurat
    local capabilities = require("blink.cmp").get_lsp_capabilities()

    for _, server in ipairs(servers) do
      vim.lsp.config(server, {
        capabilities = capabilities,
      })
      vim.lsp.enable(server)
    end

    -- 4. Keymap pintar saat kursor berada di atas variabel/fungsi
    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(args)
        local opts = { buffer = args.buf }
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)       -- Lompat ke definisi fungsi/variabel
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)             -- Lihat dokumentasi/tipe data
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts) -- Perbaikan cepat (Quick Fix)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)      -- Rename variabel di seluruh proyek
      end,
    })
  end,
}

