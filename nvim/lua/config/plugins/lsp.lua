local function lsp_keymaps(bufnr)
  local map = function(lhs, rhs, desc)
    vim.keymap.set('n', lhs, rhs, { buffer = bufnr, desc = desc })
  end
  map('<leader>rn', vim.lsp.buf.rename, 'Rename symbol')
  map('<leader>ca', vim.lsp.buf.code_action, 'Code action')
  map('gd', vim.lsp.buf.definition, 'Go to definition')
  map('gr', require('telescope.builtin').lsp_references, 'References')
  map('gi', require('telescope.builtin').lsp_implementations, 'Implementations')
  map('K', vim.lsp.buf.hover, 'Hover')
  map('gD', vim.lsp.buf.declaration, 'Go to declaration')
  map('<leader>fm', vim.lsp.buf.format, 'Format buffer')
end

return {
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    opts = {},
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = {
      "williamboman/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          "bashls",
          "clangd",
          "jsonls",
          "yamlls",
          "lua_ls",
          "ts_ls",
          -- rust_analyzer comes from the project's nix flake via direnv, not Mason
          "gopls",
          "pyright",
          "zls",
        },
        -- Servers are enabled explicitly in nvim-lspconfig's config below.
        automatic_enable = false,
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
          library = {
            { path = "${3rd}/luv/library", words = { "vim%.uv" } },
          },
        },
      },
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
    config = function()
      -- LspAttach fires for every server, unlike a "*" on_attach which
      -- per-server configs (ts_ls, pyright, clangd, rust_analyzer) override.
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('LspKeymaps', { clear = true }),
        callback = function(args)
          lsp_keymaps(args.buf)
        end,
      })

      local lsp_servers = {
        "bashls",
        "clangd",
        "jsonls",
        "yamlls",
        "lua_ls",
        "ts_ls",
        "rust_analyzer",
        "gopls",
        "pyright",
        -- "nixd",
        -- "hls",
        "zls",
      }
      vim.lsp.enable(lsp_servers)

      -- Format on save. Toggle with :FormatToggle (global) or :FormatToggle!
      -- (current buffer only).
      vim.api.nvim_create_user_command('FormatToggle', function(opts)
        if opts.bang then
          vim.b.disable_autoformat = not vim.b.disable_autoformat
          vim.notify('Autoformat (buffer): ' .. (vim.b.disable_autoformat and 'off' or 'on'))
        else
          vim.g.disable_autoformat = not vim.g.disable_autoformat
          vim.notify('Autoformat (global): ' .. (vim.g.disable_autoformat and 'off' or 'on'))
        end
      end, { bang = true })

      vim.api.nvim_create_autocmd('BufWritePre', {
        group = vim.api.nvim_create_augroup('LspFormattingGroup', { clear = true }),
        callback = function(args)
          if vim.g.disable_autoformat or vim.b[args.buf].disable_autoformat then
            return
          end
          local clients = vim.lsp.get_clients({ bufnr = args.buf, method = 'textDocument/formatting' })
          if #clients == 0 then
            return
          end
          vim.lsp.buf.format({ bufnr = args.buf, async = false, timeout_ms = 2000 })
        end,
      })
    end
  }
}
