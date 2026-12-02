return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "helix",
    spec = {
      { "<leader>b", group = "Buffers" },
      { "<leader>c", group = "Code" },
      { "<leader>d", group = "Debug" },
      { "<leader>f", group = "Find/Format" },
      { "<leader>g", group = "Git" },
      { "<leader>n", group = "File tree" },
      { "<leader>r", group = "Refactor" },
      { "<leader>t", group = "Terminal" },
      { "<leader>x", group = "Diagnostics/Quickfix" },
    },
  },
  keys = {
    { "<leader>?", function() require("which-key").show({ global = false }) end, desc = "Buffer Local Keymaps (which-key)" },
  },
}
