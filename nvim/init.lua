require("config.lazy")
require("config.theme")
require("config.lsp")
require("config.cmp")

-- Terminal integrado com <leader>t
vim.keymap.set("n", "<leader>t", ":terminal<CR>", { noremap = true, silent = true })

-- Indentação padrão
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.number = true


--keymap
function _G.run_c()
  local filename = vim.fn.expand("%:t")
  local output = vim.fn.expand("%:r")
  local cmd = "gcc " .. filename .. " -o " .. output .. " && ./" .. output
  require("toggleterm.terminal").Terminal
    :new({ cmd = cmd, close_on_exit = false, direction = "float" })
    :toggle()
end

vim.keymap.set("n", "<F5>", function()
  local filename = vim.fn.expand("%")
  vim.cmd("TermExec cmd='gcc \"" .. filename .. "\" -o main && ./main'")
end)

require("config.lazy")
require("config.theme")
require("config.lsp")
require("config.cmp")

-- Terminal integrado com <leader>t
vim.keymap.set("n", "<leader>t", ":terminal<CR>", { noremap = true, silent = true })

-- Indentação padrão
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.number = true

-- Executar arquivos C, Python ou Java com <F5>
vim.keymap.set("n", "<F5>", function()
local filename = vim.fn.expand("%:t")       -- ex: main.c
local filepath = vim.fn.expand("%:p")       -- ex: /home/user/proj/main.c
local ext = vim.fn.expand("%:e")            -- ex: c, py, java, cob, cbl
local cmd = ""

if ext == "c" then
  local output = "/tmp/main"
  cmd = string.format("gcc \"%s\" -o \"%s\" && \"%s\"", filepath, output, output)

  elseif ext == "py" then
    cmd = string.format("python3 \"%s\"", filepath)

    elseif ext == "java" then
      local class = filename:gsub("%.java$", "")
      local dir = vim.fn.expand("%:p:h")
      cmd = string.format("cd \"%s\" && javac \"%s\" && java \"%s\"", dir, filename, class)

      elseif ext == "cob" or ext == "cbl" then
        local output = "/tmp/cobol_exec"
        cmd = string.format("cobc -x \"%s\" -o \"%s\" && \"%s\"", filepath, output, output)

        else
          vim.notify("Extensão ." .. ext .. " não suportada com <F5>", vim.log.levels.WARN)
          return
          end

          require("toggleterm.terminal").Terminal
          :new({ cmd = cmd, close_on_exit = false, direction = "float" })
          :toggle()
          end, { desc = "Compilar/rodar C, Python, Java ou COBOL", noremap = true, silent = true })

-- Abrir NvimTree automaticamente ao iniciar o Neovim
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    local api = require("nvim-tree.api")
    local bufname = vim.api.nvim_buf_get_name(0)

    -- Se nenhum arquivo foi aberto diretamente (ex: `nvim` ou `nvim .`)
    if bufname == "" and vim.fn.argc() == 0 then
      api.tree.open()
    elseif vim.fn.isdirectory(bufname) == 1 then
      -- Se Neovim foi aberto com um diretório (ex: `nvim ~/meuProjeto`)
      vim.cmd.cd(bufname)
      api.tree.open()
    end
  end
})

