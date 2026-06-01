return {
  {
    "saghen/blink.cmp",
    opts = {
      sources = {
        compat = { "obsidian", "obsidian_new", "obsidian_tags" },
        providers = {
          obsidian = { kind = "Obsidian" },
          obsidian_new = { kind = "Obsidian" },
          obsidian_tags = { kind = "ObsidianTag" },
        },
      },
    },
  },
  {
    "epwalsh/obsidian.nvim",
    version = "*",
    lazy = true,
    ft = "markdown",
    dependencies = {
      "nvim-lua/plenary.nvim",
      {
        "saghen/blink.compat",
        opts = { impersonate_nvim_cmp = true },
        version = "*",
      },
    },
    opts = {
      workspaces = {
        { name = "personal", path = "~/Documents/Vault/personal" },
        { name = "work", path = "~/Documents/Vault/work" },
        { name = "Mally", path = "~/Documents/Vault/Mally" },
      },
      daily_notes = {
        folder = "Daily",
        date_format = "%Y-%m-%d",
      },
      templates = {
        subdir = "templates",
        date_format = "%Y-%m-%d",
      },
      completion = {
        nvim_cmp = true,
        min_chars = 2,
      },
      picker = {
        name = "telescope.nvim",
      },
    },
    keys = {
      { "<leader>oo", ":ObsidianQuickSwitch<CR>", desc = "Obsidian: Quick Switch" },
      { "<leader>os", ":ObsidianSearch<CR>", desc = "Obsidian: Search" },
      { "<leader>ob", ":ObsidianBacklinks<CR>", desc = "Obsidian: Backlinks" },
      { "<leader>ol", ":ObsidianLinks<CR>", desc = "Obsidian: Links" },
      { "<leader>ot", ":ObsidianTemplate<CR>", desc = "Obsidian: Apply Template" },
      { "<leader>od", ":ObsidianToday<CR>", desc = "Obsidian: Today's Daily" },
    },
  },
}
