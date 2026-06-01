return {
  -- Disable default LazyVim colorscheme
  {
    "catppuccin",
    enabled = false,
  },
  -- Brogrammer theme — Vim port of Sublime Text Brogrammer theme
  {
    "marciomazza/vim-brogrammer-theme",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd("colorscheme brogrammer")
    end,
  },
}
