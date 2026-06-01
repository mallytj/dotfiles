return {
  {
    "mikavilpas/yazi.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>e", "<cmd>Yazi<cr>", desc = "Yazi (cwd)" },
      { "<leader>E", "<cmd>Yazi cwd<cr>", desc = "Yazi (root)" },
      { "<c-up>", "<cmd>Yazi toggle<cr>", desc = "Yazi (resume)" },
    },
    opts = {
      keymaps = {
        show_help = "<f1>",
      },
    },
    -- If nvim opened with a directory arg, launch yazi instead of dashboard
    init = function()
      if vim.fn.argc(-1) == 1 then
        local arg = vim.fn.argv(0) or ""
        if arg ~= "" and vim.fn.isdirectory(arg) == 1 then
          vim.api.nvim_create_autocmd("VimEnter", {
            once = true,
            callback = function()
              vim.fn.chdir(arg)
              vim.cmd("Yazi")
            end,
          })
        end
      end
    end,
  },
}
