return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = { "gomodifytags", "impl", "goimports", "gofumpt", "golangci-lint-langserver" },
    },
  },
  {
    "olexsmir/gopher.nvim",
    ft = "go",
    build = function()
      vim.cmd("GoInstallDeps")
    end,
    opts = {},
    keys = {
      { "<leader>gsj", "<cmd>GoTagAdd json<CR>", ft = "go", desc = "Add json struct tags" },
      { "<leader>gsy", "<cmd>GoTagAdd yaml<CR>", ft = "go", desc = "Add yaml struct tags" },
    },
  },
}
