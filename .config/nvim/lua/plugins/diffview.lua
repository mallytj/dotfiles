return {
  {
    "lewis6991/gitsigns.nvim",
    enabled = false,
  },
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
    config = function(_, opts)
      -- Better diff colours for brogrammer theme
      local hl = vim.api.nvim_set_hl
      hl(0, "DiffAdd",    { bg = "#2d4a2d", fg = "#b8f0b8", default = true })
      hl(0, "DiffChange", { bg = "#3a4a5a", fg = "#c0d0e0", default = true })
      hl(0, "DiffDelete", { bg = "#4a2d2d", fg = "#f0b8b8", default = true })
      hl(0, "DiffText",   { bg = "#4a5a3a", fg = "#e0e0c0", default = true })
      hl(0, "diffAdded",  { bg = "#2d4a2d", fg = "#b8f0b8", default = true })
      hl(0, "diffRemoved", { bg = "#4a2d2d", fg = "#f0b8b8", default = true })
      hl(0, "diffChanged", { bg = "#3a4a5a", fg = "#c0d0e0", default = true })
      hl(0, "diffOldFile", { fg = "#d0a0a0", default = true })
      hl(0, "diffNewFile", { fg = "#a0d0a0", default = true })
      hl(0, "diffLine",    { fg = "#b0b0d0", default = true })
      hl(0, "diffIndexLine", { fg = "#808080", default = true })
      require("diffview").setup(opts)
    end,
    keys = {
      -- Review current working directory changes against main branch
      { "<leader>gd", "<cmd>DiffviewOpen main<cr>", desc = "Diff against main" },
      -- Review uncommitted staging/working directory changes
      { "<leader>gv", "<cmd>DiffviewOpen<cr>", desc = "Open Diffview" },
      -- Close review mode and get your normal layout back
      { "<leader>gq", "<cmd>DiffviewClose<cr>", desc = "Close Diffview" },
      -- Review history of the current file
      { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "Current file history" },
    },
    opts = {
      enhanced_diff_hl = true, -- Better syntax highlighting in diff splits
      view = {
        default = {
          layout = "diff2_horizontal", -- side-by-side view
        },
      },
      file_panel = {
        listing_style = "tree", -- displays files in a clean tree format
        tree_options = {
          flatten_dirs = true,
          folder_statuses = "only_folded",
        },
      },
    },
  },
}
