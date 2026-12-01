-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- -- Run current file with F6
vim.keymap.set("n", "<F6>", function()
  vim.cmd("write")

  local file = vim.fn.shellescape(vim.fn.expand("%:p"))
  local executable = vim.fn.shellescape(vim.fn.expand("%:p:r"))
  local ft = vim.bo.filetype

  local commands = {
    python = "python3 " .. file,
    javascript = "node " .. file,
    typescript = "npx tsx " .. file,
    java = "java " .. file,

    cpp = "clang++ -std=c++20 -g " .. file .. " -o " .. executable .. " && " .. executable,

    c = "clang -g " .. file .. " -o " .. executable .. " && " .. executable,

    sh = "bash " .. file,
    rust = "cargo run",
    go = "go run " .. file,
  }

  local command = commands[ft]

  if not command then
    vim.notify("Unsupported file type: " .. ft)
    return
  end

  vim.cmd("botright 12split")
  vim.cmd("terminal " .. command)
  vim.cmd("startinsert")
end, { desc = "Run current file" })
