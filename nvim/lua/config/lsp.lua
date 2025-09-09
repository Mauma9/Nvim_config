-- Configura o Mason para gerenciar instalações dos LSPs
require("mason").setup()

-- Configura o Mason-lspconfig para garantir instalação dos LSPs essenciais
require("mason-lspconfig").setup({
  ensure_installed = { "lua_ls", "pyright", "clangd", "jdtls" }
})

local lspconfig = require("lspconfig")

-- Importa as capacidades padrão do nvim-cmp para passar ao LSP
local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- Configuração do servidor Lua (lua_ls)
lspconfig.lua_ls.setup({
  capabilities = capabilities, -- habilita autocomplete e outros recursos do nvim-cmp
  settings = {
    Lua = {
      diagnostics = {
        globals = { "vim" }, -- permite reconhecer global 'vim' para não dar erro
      },
      workspace = {
        library = vim.api.nvim_get_runtime_file("", true), -- adiciona runtime neovim para completions
        checkThirdParty = false,
      },
      telemetry = { enable = false },
    },
  },
})

-- Configuração do servidor Python (pyright)
lspconfig.pyright.setup({
  capabilities = capabilities,
})

-- Configuração do servidor C/C++ (clangd)
lspconfig.clangd.setup({
  capabilities = capabilities,
})

-- Configuração do servidor Java (jdtls)
local home = os.getenv("HOME")
local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")  -- nome da pasta do projeto
local workspace_dir = home .. "/.local/share/jdtls/" .. project_name

lspconfig.jdtls.setup({
  cmd = { "jdtls", "-data", workspace_dir },  -- comando para iniciar o servidor com o workspace específico
  root_dir = lspconfig.util.root_pattern(".git", "mvnw", "gradlew", "pom.xml", "build.gradle"),  -- define raiz do projeto
  capabilities = capabilities,  -- ativa autocomplete e outros recursos do nvim-cmp
  -- Aqui você pode adicionar mais configurações específicas do jdtls se quiser
})

