vim.cmd.compiler "gcc"
vim.opt_local.makeprg = "build %:p:S"

vim.keymap.set("n", "<leader>r", function()
  vim.cmd "write"

  local src = vim.fn.expand "%:p"
  local out = vim.fn.expand "%:p:r"
  local cmd = string.format("%s", vim.fn.shellescape(out))

  Snacks.terminal.open(cmd, {
    cwd = vim.fn.expand "%:p:h",
    auto_close = false,
    win = {
      position = "float",
      border = "rounded",
      width = 0.8,
      height = 0.8,
    },
  })
end, { buffer = true, desc = "C++ run current file" })
