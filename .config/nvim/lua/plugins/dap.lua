return {
  {
    "mfussenegger/nvim-dap",
    -- Override LazyVim's default config: nvim-dap has no .setup() function
    config = function()
      require("dap")
    end,
  },
  {
    "leoluz/nvim-dap-go",
    ft = "go",
    dependencies = "mfussenegger/nvim-dap",
    config = function()
      require("dap-go").setup()
    end,
    keys = {
      { "<leader>dt", function() require("dap-go").debug_test() end,      ft = "go", desc = "Debug test" },
      { "<leader>dl", function() require("dap-go").debug_last_test() end, ft = "go", desc = "Debug last test" },
    },
  },
  {
    "rcarriga/nvim-dap-ui",
    dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
    config = true,
    keys = {
      { "<leader>du", function() require("dapui").toggle() end, desc = "DAP UI toggle" },
    },
  },
}
