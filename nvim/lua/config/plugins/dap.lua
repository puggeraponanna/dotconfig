return {
  "mfussenegger/nvim-dap",
  dependencies = {
    "rcarriga/nvim-dap-ui",
    "theHamsta/nvim-dap-virtual-text",
    "nvim-neotest/nvim-nio",
    "leoluz/nvim-dap-go",
  },
  keys = {
    -- PERSISTENT KEYS: Available even when debugger is NOT running
    { "<leader>dc", function() require("dap").continue() end,          desc = "Debug: Start/Continue" },
    { "<leader>dt", function() require("dap-go").debug_test() end,     desc = "Debug: Go Test" },
    { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Debug: Toggle Breakpoint" },
  },
  config = function()
    local dap = require("dap")
    local dapui = require("dapui")

    require("dap-go").setup()
    require("nvim-dap-virtual-text").setup({})
    dapui.setup()

    -- SESSION KEYS: Only active while debugging
    local function set_debug_keys()
      vim.keymap.set("n", "<leader>dn", dap.step_over, { desc = "Debug: Step Over" })
      vim.keymap.set("n", "<leader>di", dap.step_into, { desc = "Debug: Step Into" })
      vim.keymap.set("n", "<leader>do", dap.step_out, { desc = "Debug: Step Out" })
      vim.keymap.set("n", "<leader>dq", dap.terminate, { desc = "Debug: Terminate" })
    end

    -- CLEANUP: Remove session keys when debugging stops
    local function unset_debug_keys()
      local session_keys = { "n", "i", "o", "q" }
      for _, key in ipairs(session_keys) do
        pcall(vim.keymap.del, "n", "<leader>d" .. key)
      end
    end

    -- AUTOMATION: UI and Key Management
    dap.listeners.after.event_initialized["custom_config"] = function()
      set_debug_keys()
      dapui.open()
    end

    dap.listeners.before.event_terminated["custom_config"] = function()
      unset_debug_keys()
      dapui.close()
    end

    dap.listeners.before.event_exited["custom_config"] = function()
      unset_debug_keys()
      dapui.close()
    end
  end,
}
