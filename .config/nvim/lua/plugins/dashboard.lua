return {
  {
    "snacks.nvim",
    opts = function(_, opts)
      opts.explorer = { enabled = false }
      opts.dashboard = {
        width = 60,
        sections = {
          {
            section = "terminal",
            cmd = "/usr/local/bin/python3 " .. vim.fn.stdpath("config") .. "/scripts/bonsai.py ; sleep 99999",
            height = 24,
            padding = { 0, 1 },
            ttl = 3600,
            random = 1e8,
          },
          { section = "header", padding = { 0, 1 } },
          { section = "keys", gap = 0, padding = { 1, 1 } },
        },
        preset = {
          header = [[
███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝
]],
          keys = {
            { icon = "", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
            { icon = "", key = "g", desc = "Grep", action = ":lua Snacks.dashboard.pick('live_grep')" },
            { icon = "", key = "r", desc = "Recent", action = ":lua Snacks.dashboard.pick('oldfiles')" },
            { icon = "", key = "s", desc = "Session", section = "session" },
            {
              icon = "",
              key = "c",
              desc = "Config",
              action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
            },
            { icon = "", key = "q", desc = "Quit", action = ":qa" },
          },
        },
      }
    end,
    config = function(_, opts)
      require("snacks").setup(opts)
      vim.api.nvim_set_hl(0, "SnacksDashboardHeader", { fg = "#ACCC81", bold = true })
      vim.api.nvim_set_hl(0, "SnacksDashboardDesc", { fg = "#414538" })
      vim.api.nvim_set_hl(0, "SnacksDashboardKey", { fg = "#4A5A2B" })
      vim.api.nvim_set_hl(0, "SnacksDashboardIcon", { fg = "#414538" })
      vim.api.nvim_set_hl(0, "SnacksDashboardFooter", { fg = "#414538" })
    end,
  },
}
