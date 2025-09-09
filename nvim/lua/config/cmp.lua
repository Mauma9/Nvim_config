local cmp = require("cmp")

cmp.setup({
  -- Configura o snippet engine (usando luasnip)
  snippet = {
    expand = function(args)
      -- Expande os snippets recebidos do LSP ou de outros plugins
      require("luasnip").lsp_expand(args.body)
    end,
  },

  -- Mapeamentos de teclado para navegar e confirmar sugestões no autocomplete
  mapping = cmp.mapping.preset.insert({
    -- <Tab> para ir para a próxima sugestão (só se a janela de sugestões estiver aberta)
    ['<Tab>'] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
      elseif require("luasnip").expand_or_jumpable() then
        require("luasnip").expand_or_jump()
      else
        fallback()  -- Se não tiver sugestão, executa o comportamento normal do Tab
      end
    end, { "i", "s" }),

    -- <S-Tab> para ir para a sugestão anterior (shift+tab)
    ['<S-Tab>'] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      elseif require("luasnip").jumpable(-1) then
        require("luasnip").jump(-1)
      else
        fallback()  -- Comportamento normal se nada estiver disponível
      end
    end, { "i", "s" }),

    -- <Enter> para confirmar a sugestão selecionada
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
  }),

  -- Fontes que fornecem as sugestões do autocomplete
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },   -- Sugestões do Language Server Protocol (LSP)
    { name = 'buffer' },     -- Sugestões do texto presente no buffer aberto
    { name = 'path' },       -- Sugestões de caminhos e arquivos do sistema
  }),
})

