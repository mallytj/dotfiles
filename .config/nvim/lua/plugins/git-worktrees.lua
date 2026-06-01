return {
  "ThePrimeagen/git-worktree.nvim",
  dependencies = { "nvim-telescope/telescope.nvim" },
  config = function()
    local worktree = require("git-worktree")

    worktree.setup()
    require("telescope").load_extension("git_worktree")

    -- This hook is the key! It triggers every time you switch worktrees.
    worktree.on_switch(function(op, metadata)
      if op == worktree.Operations.Switch then
        print("Switched to " .. metadata.path)
        -- Force NeoVim to change directory to the new worktree
        vim.cmd("cd " .. metadata.path)
      end
    end)
  end,
  keys = {
    {
      "<leader>gw",
      function()
        require("telescope").extensions.git_worktree.git_worktrees()
      end,
      desc = "Switch/Delete Worktree",
    },
    {
      "<leader>gn",
      function()
        require("telescope").extensions.git_worktree.create_git_worktree()
      end,
      desc = "Create New Worktree",
    },
  },
}
