return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" }, -- Dimuat tepat sebelum file disimpan
  cmd = { "ConformInfo" },
  keys = {
    {
      "<leader>f",
      function()
        require("conform").format({ async = true, lsp_fallback = true })
      end,
      mode = "",
      desc = "Format file sekarang",
    },
  },
  opts = {
    -- Tentukan formatter untuk tiap bahasa
    formatters_by_ft = {
      lua = { "stylua" },
      python = { "ruff_format" }, -- Langsung pakai ruff yang sudah kamu install!
      javascript = { "biome" },   -- Langsung pakai biome yang sudah kamu install!
      typescript = { "biome" },
      javascriptreact = { "biome" },
      typescriptreact = { "biome" },
      json = { "biome" },
      html = { "prettier" },
      css = { "prettier" },
    },
    -- Otomatis merapikan kode saat menyimpan file (:w)
    format_on_save = {
      timeout_ms = 500,
      lsp_fallback = true,
    },
  },
}

