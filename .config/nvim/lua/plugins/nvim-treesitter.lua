return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter.config").setup({
      ensure_installed = { "go", "gomod", "gowork", "gosum" },
      highlight = { enable = true },
    })
  end,
}
