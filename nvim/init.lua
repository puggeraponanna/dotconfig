vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local set = vim.opt
set.shiftwidth = 4
set.tabstop = 4
set.clipboard = "unnamedplus"
set.number = true
set.termguicolors = true
set.whichwrap = "<,>,h,l,[,]"
set.mouse = 'a'
set.ignorecase = true
set.smartcase = true
set.completeopt = { "menu", "menuone", "noselect" }
set.scrolloff = 8
set.background = "dark"
set.expandtab = true
set.undofile = true
set.signcolumn = "yes"
set.updatetime = 250
set.splitright = true
set.splitbelow = true

require("config.lazy")

local kmap = vim.keymap.set
kmap("i", "jj", "<Esc>")
kmap("n", ";", ":")
kmap("n", "<space><space>x", "<cmd>source %<CR>", { desc = "Source file" })
kmap("n", "<leader>cx", ":.lua<CR>", { desc = "Run Lua line" })
kmap("v", "<leader>cx", ":lua<CR>", { desc = "Run Lua selection" })
kmap("n", "<leader>bn", ":bn<CR>", { silent = true, desc = "Next buffer" })
kmap("n", "<leader>bp", ":bp<CR>", { silent = true, desc = "Previous buffer" })
kmap("n", "<leader>q", function()
  local qf_winid = vim.fn.getqflist({ winid = 0 }).winid
  if qf_winid > 0 then
    vim.cmd("cclose")
  else
    vim.diagnostic.setqflist()
    vim.cmd("copen")
  end
end, { desc = "Toggle diagnostics quickfix" })
kmap("t", "<esc><esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
