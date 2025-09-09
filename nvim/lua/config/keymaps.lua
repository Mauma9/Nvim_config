-- Mapear <F5> para compilar/rodar C, Python e Java usando toggleterm.nvim
vim.keymap.set("n", "<F5>", function()
  local filename = vim.fn.expand("%:t")       -- Nome do arquivo (ex: main.c)
  local filepath = vim.fn.expand("%:p")       -- Caminho completo
  local ext = vim.fn.expand("%:e")            -- Extensão do arquivo (ex: c, py, java)

  local cmd = ""

  if ext == "c" then
    -- Compila e roda o executável no /tmp para evitar conflitos
    cmd = string.format("gcc \"%s\" -o /tmp/main && /tmp/main", filepath)
  elseif ext == "py" then
    -- Roda o script Python
    cmd = string.format("python3 \"%s\"", filepath)
  elseif ext == "java" then
    -- Para Java, compila e executa a classe no diretório do arquivo
    local classname = filename:gsub("%.java$", "")
    local dir = vim.fn.expand("%:p:h")         -- Diretório do arquivo
    cmd = string.format("cd \"%s\" && javac \"%s\" && java %s", dir, filename, classname)
  else
    vim.notify("Arquivo com extensão ." .. ext .. " não suportado para execução com <F5>", vim.log.levels.WARN)
    return
  end

  -- Executa o comando no terminal flutuante usando toggleterm.nvim
  vim.cmd("TermExec cmd='" .. cmd .. "' direction=float")
end, { desc = "Compilar/rodar C, Python ou Java", noremap = true, silent = true })

-- Atalho para abrir/fechar terminal flutuante manualmente (opcional)
vim.keymap.set("n", "<leader>t", "<cmd>ToggleTerm<CR>", { desc = "Toggle terminal", noremap = true, silent = true })

