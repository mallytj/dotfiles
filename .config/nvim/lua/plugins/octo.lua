return {
  {
    "pwntester/octo.nvim",
    cmd = { "Octo" },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    keys = {
      { "<leader>gi", "<cmd>Octo issue list<cr>", desc = "Octo Issue List" },
      { "<leader>gp", "<cmd>Octo pr list<cr>", desc = "Octo PR List" },
      { "<leader>gr", "<cmd>Octo review<cr>", desc = "Octo Review" },
    },
    opts = {
      enable_builtin = false,
      picker = "telescope",
      git_branch_prompt = false,
      use_local_fs = false,
      default_remote = { ups = true },
      ui = {
        border = "rounded",
      },
      mappings = {
        issue = {
          close_issue = { lhs = "<leader>ic", desc = "close issue" },
          reopen_issue = { lhs = "<leader>io", desc = "reopen issue" },
          list_issues = { lhs = "<leader>il", desc = "list open issues on same repo" },
        },
        pull_request = {
          list_commits = { lhs = "<leader>pc", desc = "list commits" },
          list_files = { lhs = "<leader>pf", desc = "list changed files" },
          merge_pr = { lhs = "<leader>pm", desc = "merge mergeable PRs" },
          close_issue = { lhs = "<leader>ic", desc = "close PR" },
          reopen_issue = { lhs = "<leader>io", desc = "reopen PR" },
          list_issues = { lhs = "<leader>il", desc = "list issues" },
        },
        review = {
          add_review = { lhs = "<leader>ra", desc = "add review" },
          submit_review = { lhs = "<leader>rs", desc = "submit review" },
          discard_review = { lhs = "<leader>rd", desc = "discard review" },
          add_comment = { lhs = "<leader>rc", desc = "add comment" },
          next_comment = { lhs = "]r", desc = "go to next comment" },
          prev_comment = { lhs = "[r", desc = "go to previous comment" },
        },
      },
    },
  },
}
