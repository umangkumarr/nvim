-- set leader key to space
vim.g.mapleader = " "

local keymap = vim.keymap

---------------------
-- General
---------------------
keymap.set("i", "jk", "<ESC>", { desc = "Exit insert mode with jk" })
keymap.set("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlights" })
keymap.set("n", "<leader>+", "<C-a>", { desc = "Increment number" })
keymap.set("n", "<leader>-", "<C-x>", { desc = "Decrement number" })

---------------------
-- File operations
---------------------
keymap.set("n", "<leader>qw", "<cmd>w<CR>", { desc = "Save file" })
keymap.set("n", "<leader>qq", "<cmd>q<CR>", { desc = "Quit" })
keymap.set("n", "<leader>qa", "<cmd>qa<CR>", { desc = "Quit all" })
keymap.set("n", "<leader>qx", "<cmd>wq<CR>", { desc = "Save and quit" })

---------------------
-- Buffer management
---------------------
keymap.set("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Close buffer" })
keymap.set("n", "<leader>bn", "<cmd>bnext<CR>", { desc = "Next buffer" })
keymap.set("n", "<leader>bp", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
keymap.set("n", "<leader>ba", "<cmd>%bdelete<CR>", { desc = "Close all buffers" })

---------------------
-- Window / Splits
---------------------
keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Split vertically" })
keymap.set("n", "<leader>sh", "<C-w>s", { desc = "Split horizontally" })
keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" })
keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" })

-- Resize splits
keymap.set("n", "<leader>s+", "<cmd>resize +5<CR>", { desc = "Increase split height" })
keymap.set("n", "<leader>s-", "<cmd>resize -5<CR>", { desc = "Decrease split height" })
keymap.set("n", "<leader>s>", "<cmd>vertical resize +5<CR>", { desc = "Increase split width" })
keymap.set("n", "<leader>s<", "<cmd>vertical resize -5<CR>", { desc = "Decrease split width" })

-- Navigate splits
keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left split" })
keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to below split" })
keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to above split" })
keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right split" })

---------------------
-- Tabs
---------------------
keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" })
keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close current tab" })
keymap.set("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Next tab" })
keymap.set("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Previous tab" })
keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open buffer in new tab" })

---------------------
-- Line operations
---------------------
keymap.set("n", "<leader>lo", "o<ESC>", { desc = "Insert blank line below" })
keymap.set("n", "<leader>lO", "O<ESC>", { desc = "Insert blank line above" })
keymap.set("n", "<leader>ld", "yyp", { desc = "Duplicate line down" })
keymap.set("n", "<leader>lD", "yyP", { desc = "Duplicate line up" })
keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
keymap.set("n", "<leader>lj", "<cmd>m .+1<CR>==", { desc = "Move line down" })
keymap.set("n", "<leader>lk", "<cmd>m .-2<CR>==", { desc = "Move line up" })

---------------------
-- Select
---------------------
keymap.set("n", "<leader>va", "ggVG", { desc = "Select all" })

---------------------
-- Editing helpers
---------------------
keymap.set("n", "<leader>xu", "viwU", { desc = "UPPERCASE word" })
keymap.set("n", "<leader>xl", "viwu", { desc = "lowercase word" })
keymap.set("v", "<leader>xu", "U", { desc = "UPPERCASE selection" })
keymap.set("v", "<leader>xl", "u", { desc = "lowercase selection" })
keymap.set("n", "<leader>xw", "ciw", { desc = "Change word under cursor" })
keymap.set("n", "<leader>x'", "ciw''<ESC>P", { desc = "Wrap word in single quotes" })
keymap.set("n", '<leader>x"', 'ciw""<ESC>P', { desc = "Wrap word in double quotes" })

---------------------
-- Go to (navigation)
---------------------
keymap.set("n", "<leader>gg", "gg", { desc = "Go to top of file" })
keymap.set("n", "<leader>ge", "G", { desc = "Go to end of file" })
keymap.set("n", "<leader>gl", "$", { desc = "Go to end of line" })
keymap.set("n", "<leader>gh", "^", { desc = "Go to start of line" })
keymap.set("n", "<leader>gm", "%", { desc = "Go to matching bracket" })
keymap.set("n", "<leader>gr", "<cmd>Telescope lsp_references<CR>", { desc = "Find references/callers" })
keymap.set("n", "<leader>gd", "<cmd>Telescope lsp_definitions<CR>", { desc = "Go to definition" })
keymap.set("n", "<leader>gi", "<cmd>Telescope lsp_implementations<CR>", { desc = "Go to implementation" })

---------------------
-- Undo / Redo
---------------------
keymap.set("n", "<leader>uu", "u", { desc = "Undo" })
keymap.set("n", "<leader>ur", "<C-r>", { desc = "Redo" })

---------------------
-- Indent
---------------------
keymap.set("v", "<", "<gv", { desc = "Indent left (stay selected)" })
keymap.set("v", ">", ">gv", { desc = "Indent right (stay selected)" })

---------------------
-- Git (Neogit + Diffview)
---------------------
keymap.set("n", "<leader>hn", "<cmd>Neogit<CR>", { desc = "Neogit status" })
keymap.set("n", "<leader>hc", "<cmd>Neogit commit<CR>", { desc = "Git commit" })
keymap.set("n", "<leader>hP", "<cmd>Neogit push<CR>", { desc = "Git push" })
keymap.set("n", "<leader>hF", "<cmd>Neogit pull<CR>", { desc = "Git pull" })
keymap.set("n", "<leader>hB", "<cmd>Neogit branch<CR>", { desc = "Git branch" })
keymap.set("n", "<leader>hl", "<cmd>Neogit log<CR>", { desc = "Git log" })
keymap.set("n", "<leader>hv", "<cmd>DiffviewOpen<CR>", { desc = "Diffview open" })
keymap.set("n", "<leader>hV", "<cmd>DiffviewClose<CR>", { desc = "Diffview close" })
keymap.set("n", "<leader>hf", "<cmd>DiffviewFileHistory %<CR>", { desc = "File history (current)" })
keymap.set("n", "<leader>hH", "<cmd>DiffviewFileHistory<CR>", { desc = "File history (branch)" })
