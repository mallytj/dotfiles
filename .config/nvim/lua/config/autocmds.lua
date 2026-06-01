-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Background cbonsai tab + auto-switch when no file buffers remain
local cbonsai_tab = nil
vim.api.nvim_create_augroup("cbonsai_bg", { clear = true })

-- Create a hidden cbonsai tab on startup (no vim.schedule — must run sync)
vim.api.nvim_create_autocmd("User", {
  group = "cbonsai_bg",
  pattern = "VeryLazy",
  once = true,
  callback = function()
    -- Skip if starting with a directory (Yazi will launch via VimEnter)
    if vim.fn.argc(-1) == 1 and vim.fn.isdirectory(vim.fn.argv(0)) then
      return
    end

    vim.cmd("tabnew")
    cbonsai_tab = vim.api.nvim_get_current_tabpage()
    local buf = vim.api.nvim_create_buf(false, true)
    vim.api.nvim_win_set_buf(0, buf)
    vim.bo[buf].filetype = "cbonsai"
    vim.bo[buf].bufhidden = "hide"
    vim.fn.jobstart({ "cbonsai", "-S" }, { term = true })
    vim.cmd("stopinsert")
    vim.cmd("tabprevious")

    -- If dashboard already dismissed before VeryLazy, switch now
    vim.schedule(function()
      if not cbonsai_tab or vim.v.vim_did_enter ~= 1 then return end
      for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if vim.api.nvim_buf_is_loaded(buf)
          and vim.api.nvim_buf_get_name(buf) ~= ""
          and vim.bo[buf].buftype == ""
        then
          return
        end
      end
      if vim.api.nvim_get_current_tabpage() ~= cbonsai_tab then
        vim.api.nvim_set_current_tabpage(cbonsai_tab)
      end
    end)
  end,
})

-- Auto-wrap markdown at 80 chars, but not inside tables
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.bo.textwidth = 80
    vim.wo.colorcolumn = "80"
    vim.bo.formatoptions = "w2t"
    -- Disable textwidth on table lines (start with |)
    vim.api.nvim_create_autocmd("TextChangedI", {
      buffer = 0,
      callback = function()
        local line = vim.fn.getline(".")
        vim.bo.textwidth = line:match("^|") and 0 or 80
      end,
    })
  end,
})

-- Auto-switch to cbonsai tab when all file buffers are closed
vim.api.nvim_create_autocmd("BufEnter", {
  group = "cbonsai_bg",
  desc = "Switch to cbonsai tab when no files open",
  callback = function()
    -- Only fire for normal buffers (not dashboard/terminal/help)
    if vim.bo.buftype ~= "" then return end
    -- cbonsai tab created and valid?
    if not cbonsai_tab or not vim.api.nvim_tabpage_is_valid(cbonsai_tab) then return end
    -- Already there?
    if vim.api.nvim_get_current_tabpage() == cbonsai_tab then return end

    -- Any real file buffers left?
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      if vim.api.nvim_buf_is_loaded(buf)
        and vim.api.nvim_buf_get_name(buf) ~= ""
        and vim.bo[buf].buftype == ""
      then
        return -- still have files
      end
    end

    -- Avoid switching during startup (let dashboard show first)
    if vim.v.vim_did_enter ~= 1 then return end

    -- Switch to cbonsai tab
    local wins = vim.api.nvim_tabpage_list_wins(cbonsai_tab)
    if #wins > 0 then
      vim.api.nvim_set_current_tabpage(cbonsai_tab)
    end
  end,
})
