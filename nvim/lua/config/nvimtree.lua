require("nvim-tree").setup()

-- Abrir automaticamente ao iniciar
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    require("nvim-tree.api").tree.open()
  end,
})

