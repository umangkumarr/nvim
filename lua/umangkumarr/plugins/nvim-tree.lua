return {
  "nvim-tree/nvim-tree.lua",
  dependencies = "nvim-tree/nvim-web-devicons",
  config = function()
    local nvimtree = require("nvim-tree")
    local api = require("nvim-tree.api")

    vim.g.loaded_netrw = 1
    vim.g.loaded_netrwPlugin = 1

    local function on_attach(bufnr)
      local opts = function(desc)
        return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
      end
      api.config.mappings.default_on_attach(bufnr)
      vim.keymap.del("n", "<2-LeftMouse>", { buffer = bufnr })
      vim.keymap.set("n", "<LeftRelease>", api.node.open.edit, opts("Open on single click"))
    end

    nvimtree.setup({
      on_attach = on_attach,
      filesystem_watchers = {
        enable = true,
        debounce_delay = 100,
      },
      sync_root_with_cwd = true,
      update_focused_file = {
        enable = true,
        update_root = false,
      },
      view = {
        width = 40,
        relativenumber = true,
        side = "left",
      },
      renderer = {
        indent_markers = {
          enable = true,
        },
        highlight_git = "all",
        highlight_modified = "all",
        icons = {
          git_placement = "after",
          show = {
            git = true,
            modified = true,
          },
          glyphs = {
            folder = {
              arrow_closed = "",
              arrow_open = "",
            },
          },
        },
      },
      actions = {
        open_file = {
          window_picker = {
            enable = false,
          },
          resize_window = false,
        },
      },
      filters = {
        custom = { ".DS_Store" },
      },
      git = {
        ignore = false,
      },
      diagnostics = {
        enable = true,
        show_on_dirs = true,
      },
      modified = {
        enable = true,
      },
    })

    local tree_opened = false

    vim.api.nvim_create_autocmd("BufWinEnter", {
      callback = function()
        local buf = vim.api.nvim_get_current_buf()
        local bufname = vim.api.nvim_buf_get_name(buf)
        if bufname ~= "" and vim.bo[buf].buftype == "" then
          if not api.tree.is_visible() then
            api.tree.open({ find_file = true, focus = false })
            if not tree_opened then
              local tree_win = api.tree.winid()
              if tree_win and vim.api.nvim_win_is_valid(tree_win) then
                vim.api.nvim_win_set_width(tree_win, 40)
              end
              tree_opened = true
            end
          end
        end
      end,
    })

    local keymap = vim.keymap
    keymap.set("n", "<leader>ee", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file explorer" })
    keymap.set("n", "<leader>ef", "<cmd>NvimTreeFindFileToggle<CR>", { desc = "Toggle file explorer on current file" })
    keymap.set("n", "<leader>ec", "<cmd>NvimTreeCollapse<CR>", { desc = "Collapse file explorer" })
    keymap.set("n", "<leader>er", "<cmd>NvimTreeRefresh<CR>", { desc = "Refresh file explorer" })
  end,
}
