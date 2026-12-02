return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    terminal = {
      win = { height = 0.2 }, -- bottom split, 20% of the screen
    },
  },
  keys = {
    { "<leader>tt", function() Snacks.terminal.toggle() end, desc = "Toggle terminal" },
  },
}
