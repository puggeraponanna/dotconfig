return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      {
        "nvim-telescope/telescope-fzf-native.nvim", build = "make"
      }
    },
    config = function()
      require("telescope").setup({
        extensions = {
          fzf = {},
        },
      })

      require("telescope").load_extension("fzf")

      vim.keymap.set("n", "<space>fa", "<CMD>Telescope find_files hidden=true<CR>", { desc = "Find all files (hidden)" })
      vim.keymap.set("n", "<space>ff", require("telescope.builtin").find_files, { desc = "Find files" })
      vim.keymap.set("n", "<space>fw", require("telescope.builtin").live_grep, { desc = "Live grep" })
      vim.keymap.set("n", "<space>fb", require("telescope.builtin").buffers, { desc = "Buffers" })
      vim.keymap.set("n", "<space>fh", require("telescope.builtin").help_tags, { desc = "Help tags" })
      vim.keymap.set("n", "<space>gt", require("telescope.builtin").git_status, { desc = "Git status" })
    end
  }
}
