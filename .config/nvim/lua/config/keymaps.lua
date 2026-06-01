-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Use lazygit in tmux, not inside Neovim
pcall(vim.keymap.del, "n", "<leader>gg")
pcall(vim.keymap.del, "n", "<leader>gG")
vim.keymap.set("i", "jj", "<ESC>", { noremap = true, silent = true })
vim.keymap.set("i", "jk", "<ESC>", { noremap = true, silent = true })
vim.keymap.set("i", "WW", "<Esc>:w<CR>a", { noremap = true, silent = true })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { noremap = true, silent = true })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { noremap = true, silent = true })

-- Toggle checkbox in markdown files: <leader>cx
local function toggle_checkbox()
  local line = vim.api.nvim_get_current_line()
  local checked = line:match("^%s*- %[x%] ")
  local checked_cap = line:match("^%s*- %[X%] ")
  local unchecked = line:match("^%s*- %[ %] ")

  if checked or checked_cap then
    vim.api.nvim_set_current_line(line:gsub("^%s*- %[xX%] ", "- [ ] ", 1))
  elseif unchecked then
    vim.api.nvim_set_current_line(line:gsub("^%s*- %[ %] ", "- [x] ", 1))
  end
end

-- Apply keymap only for markdown filetype
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown", "md" },
  callback = function()
    vim.keymap.set("n", "<leader>cx", toggle_checkbox, { buffer = true, desc = "Toggle checkbox" })
  end,
})

-- Paste without yanking (black hole register)
vim.keymap.set("n", "<C-p>", '"_dP', { desc = "Paste without yanking" })
vim.keymap.set("v", "<C-p>", '"_dP', { desc = "Paste without yanking" })

-- Delete without yanking (black hole register)
vim.keymap.set("n", "<C-x>", '"_x', { desc = "Delete without yanking" })
vim.keymap.set("v", "<C-x>", '"_d', { desc = "Delete without yanking" })

-- Harpoon2
local harpoon = require("harpoon")
vim.keymap.set("n", "<leader>ha", function()
  harpoon:list():add()
end, { desc = "Harpoon add file" })
vim.keymap.set("n", "<leader>hh", function()
  harpoon.ui:toggle_quick_menu(harpoon:list())
end, { desc = "Harpoon menu" })
vim.keymap.set("n", "<leader>1", function()
  harpoon:list():select(1)
end, { desc = "Harpoon file 1" })
vim.keymap.set("n", "<leader>2", function()
  harpoon:list():select(2)
end, { desc = "Harpoon file 2" })
vim.keymap.set("n", "<leader>3", function()
  harpoon:list():select(3)
end, { desc = "Harpoon file 3" })
vim.keymap.set("n", "<leader>4", function()
  harpoon:list():select(4)
end, { desc = "Harpoon file 4" })
