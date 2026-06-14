return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  init = function()
    vim.o.timeout = true
    vim.o.timeoutlen = 500
  end,
  config = function()
    local wk = require("which-key")

    wk.setup({
      preset = "helix",
      delay = 200,
      plugins = {
        marks = true,
        registers = true,
        spelling = { enabled = true },
        presets = {
          operators = true,
          motions = true,
          text_objects = true,
          windows = true,
          nav = true,
          z = true,
          g = true,
        },
      },
    })

    wk.add({
      -- Search all keymaps
      { "<leader>?", "<cmd>Telescope keymaps<cr>", desc = "Search all keymaps" },

      -- Explorer
      { "<leader>e", group = "Explorer" },

      -- Find (Telescope)
      { "<leader>f", group = "Find (Telescope)" },

      -- Split / Window
      { "<leader>s", group = "Split/Window" },

      -- Tabs
      { "<leader>t", group = "Tabs" },

      -- Buffer
      { "<leader>b", group = "Buffer" },

      -- Quit / Save
      { "<leader>q", group = "Quit/Save" },

      -- Line operations
      { "<leader>l", group = "Line" },

      -- Go to
      { "<leader>g", group = "Go to" },

      -- Select
      { "<leader>v", group = "Select" },

      -- Edit / Transform
      { "<leader>x", group = "Edit/Transform" },

      -- Undo / Redo
      { "<leader>u", group = "Undo/Redo" },

      -- Session
      { "<leader>w", group = "Session" },

      -- Clear
      { "<leader>n", group = "Clear" },

      -- Code (LSP)
      { "<leader>c", group = "Code (LSP)" },
      { "<leader>ca", desc = "Code action" },
      { "<leader>cr", desc = "Rename symbol" },
      { "<leader>cd", desc = "Line diagnostics" },
      { "<leader>cf", desc = "Format file" },
      { "<leader>cs", desc = "Document symbols" },
      { "<leader>cS", desc = "Workspace symbols" },

      -- Java
      { "<leader>j", group = "Java" },
      { "<leader>jo", desc = "Organize imports" },
      { "<leader>jv", desc = "Extract variable" },
      { "<leader>jc", desc = "Extract constant" },
      { "<leader>jm", desc = "Extract method" },
      { "<leader>jt", desc = "Test nearest method" },
      { "<leader>jT", desc = "Test class" },
      { "<leader>ju", desc = "Update JDTLS config" },

      -- Git
      { "<leader>h", group = "Git" },
      { "<leader>hp", desc = "Preview hunk" },
      { "<leader>hs", desc = "Stage hunk" },
      { "<leader>hr", desc = "Reset hunk" },
      { "<leader>hS", desc = "Stage buffer" },
      { "<leader>hu", desc = "Undo stage hunk" },
      { "<leader>hR", desc = "Reset buffer" },
      { "<leader>hb", desc = "Blame line" },
      { "<leader>hd", desc = "Diff this" },
      { "<leader>hD", desc = "Diff last commit" },
      { "<leader>ht", desc = "Toggle line blame" },
      { "<leader>hn", desc = "Neogit status" },
      { "<leader>hc", desc = "Git commit" },
      { "<leader>hP", desc = "Git push" },
      { "<leader>hF", desc = "Git pull" },
      { "<leader>hB", desc = "Git branch" },
      { "<leader>hl", desc = "Git log" },
      { "<leader>hv", desc = "Diffview open" },
      { "<leader>hV", desc = "Diffview close" },
      { "<leader>hf", desc = "File history (current)" },
      { "<leader>hH", desc = "File history (branch)" },

      -- Debug
      { "<leader>d", group = "Debug" },
      { "<leader>db", desc = "Toggle breakpoint" },
      { "<leader>dB", desc = "Conditional breakpoint" },
      { "<leader>dc", desc = "Continue / Start" },
      { "<leader>di", desc = "Step into" },
      { "<leader>do", desc = "Step over" },
      { "<leader>dO", desc = "Step out" },
      { "<leader>dr", desc = "Restart" },
      { "<leader>dq", desc = "Terminate" },
      { "<leader>du", desc = "Toggle DAP UI" },
      { "<leader>de", desc = "Evaluate expression" },

      -- Terminal
      { "<leader>T", group = "Terminal" },
      { "<leader>Th", desc = "Terminal horizontal" },
      { "<leader>Tv", desc = "Terminal vertical" },
      { "<leader>Tf", desc = "Terminal float" },
    })
  end,
}
