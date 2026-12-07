return { 
  "catppuccin/nvim", 
  name = "catppuccin", 
  priority = 1000, 
  lazy = false, 
  config = function()
    require("catppuccin").setup({
      flavour = "macchiato",
      transparent_background = true,
      styles = {
        comments = { "italic" },
        conditionals = { "italic" },
      },
      lsp_styles = {
        virtual_text = {
            errors = { "italic" },
            hints = { "italic" },
            warnings = { "italic" },
            information = { "italic" },
            ok = { "italic" },
        },
        underlines = {
            errors = { "underline" },
            hints = { "underline" },
            warnings = { "underline" },
            information = { "underline" },
            ok = { "underline" },
        },
        inlay_hints = {
            background = true,
        },
      },  
    })
    vim.cmd.colorscheme "catppuccin-nvim"
  end
}
