-- file explorer snacks
vim.api.nvim_create_augroup("SnacksPickerGitStatus", { clear = true })
vim.api.nvim_create_autocmd({ "VimEnter", "ColorScheme" }, {
  group = "SnacksPickerGitStatus",
  callback = function()
    local git_hls = {
      SnacksPickerGitStatusAdded = { fg = "#a6e3a1" }, -- or { link = "DiffAdd" }
      SnacksPickerGitStatusModified = { fg = "#f9e2af" }, -- or { link = "DiffChange" }
      SnacksPickerGitStatusDeleted = { fg = "#f38ba8" }, -- or { link = "DiffDelete" }
      SnacksPickerGitStatusUntracked = { fg = "#89b4fa" }, -- or { link = "Special" }
      SnacksPickerGitStatusIgnored = { link = "Comment" },
    }

    for group, opts in pairs(git_hls) do
      vim.api.nvim_set_hl(0, group, opts)
    end
  end,
})

return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    -- your configuration comes here
    -- or leave it empty to use the default settings
    -- refer to the configuration section below
    scratch = {
      enabled = true,
      ft = function()
        -- if vim.bo.buftype == "" and vim.bo.filetype ~= "" then
        --   return vim.bo.filetype
        -- end
        return "markdown"
      end,
    },
    bigfile = {
      enabled = true,
      setup = function()
        vim.treesitter.stop()
      end,
    },
    -- notifier = { enabled = true },
    quickfile = { enabled = true },
    statuscolumn = { enabled = true },
    words = { enabled = true },
    lazygit = { enabled = true },
    explorer = { enabled = true },
    picker = {
      sources = {
        explorer = {
          hidden = true,
          ignored = true,
          exclude = { ".DS_Store" },
          follow_file = false,
          layout = {
            preset = "sidebar",
            preview = false,
            layout = { width = 30, min_width = 30 },
          },
          win = {
            list = {
              keys = {
                ["o"] = "confirm",
                ["O"] = "explorer_open",
              },
            },
          },
        },
      },
    },
  },
  keys = {
    {
      "<leader>R",
      function()
        require("snacks").explorer.reveal()
      end,
      desc = "Reveal current file in Explorer",
    },
    {
      "<leader>.",
      function()
        local Snacks = require "snacks"
        Snacks.scratch()
      end,
      desc = "Toggle Scratch Buffer",
    },
    {
      "<leader>S",
      function()
        local Snacks = require "snacks"
        Snacks.scratch.select()
      end,
      desc = "Select Scratch Buffer",
    },
    {
      "<leader>gb",
      function()
        local Snacks = require "snacks"
        Snacks.git.blame_line()
      end,
      desc = "Git blame the current line",
    },
    {
      "<leader>lg",
      function()
        local Snacks = require "snacks"
        Snacks.lazygit.open()
      end,
      desc = "LazyGit",
    },
  },
}
