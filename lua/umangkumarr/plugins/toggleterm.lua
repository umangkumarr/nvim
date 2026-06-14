return {
  "akinsho/toggleterm.nvim",
  version = "*",
  config = function()
    require("toggleterm").setup({
      size = function(term)
        if term.direction == "horizontal" then
          return 15
        elseif term.direction == "vertical" then
          return vim.o.columns * 0.4
        end
      end,
      open_mapping = [[<C-\>]],
      direction = "horizontal",
      shade_terminals = true,
      shading_factor = 2,
      start_in_insert = true,
      insert_mappings = true,
      terminal_mappings = true,
      persist_size = true,
      persist_mode = true,
      close_on_exit = true,
      float_opts = {
        border = "curved",
        winblend = 0,
      },
    })

    -- terminal mode: escape and navigation
    vim.keymap.set("t", "jk", [[<C-\><C-n>]], { desc = "Exit terminal mode" })
    vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]], { desc = "Move to left split" })
    vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]], { desc = "Move to below split" })
    vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], { desc = "Move to above split" })
    vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]], { desc = "Move to right split" })

    local keymap = vim.keymap
    keymap.set("n", "<leader>Th", "<cmd>ToggleTerm direction=horizontal<CR>", { desc = "Terminal horizontal" })
    keymap.set("n", "<leader>Tv", "<cmd>ToggleTerm direction=vertical<CR>", { desc = "Terminal vertical" })
    keymap.set("n", "<leader>Tf", "<cmd>ToggleTerm direction=float<CR>", { desc = "Terminal float" })

    -- Lazygit in floating terminal
    local Terminal = require("toggleterm.terminal").Terminal
    local lazygit = Terminal:new({
      cmd = "lazygit",
      dir = "git_dir",
      direction = "float",
      float_opts = { border = "curved" },
      hidden = true,
    })
    keymap.set("n", "<leader>hg", function() lazygit:toggle() end, { desc = "Lazygit" })
  end,
}
