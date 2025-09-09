vim.cmd("colorscheme solarized")
vim.o.background = "dark"

require("lualine").setup {
  options = { theme = "solarized_dark" }
}

