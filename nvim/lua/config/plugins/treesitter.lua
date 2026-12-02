return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      -- `main` branch: setup() only takes install_dir; parsers are installed
      -- explicitly and highlighting/indent are started per buffer.
      require("nvim-treesitter").install({
        "lua", "vim", "vimdoc",
        "typescript", "tsx", "javascript",
        "go",
        "python",
        "bash",
        "json",
        "yaml",
        "nix",
      })

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("TreesitterStart", { clear = true }),
        callback = function(args)
          if pcall(vim.treesitter.start, args.buf) then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end
  }
}
