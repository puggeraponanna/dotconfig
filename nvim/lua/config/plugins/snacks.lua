return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    terminal = { enabled = true },
  },
  keys = {
    { "<space>tt", function() Snacks.terminal() end, desc = "Toggle Terminal", mode = { "n", "t" } },
  },
}
