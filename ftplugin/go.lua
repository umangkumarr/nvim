vim.opt_local.tabstop = 4
vim.opt_local.shiftwidth = 4
vim.opt_local.expandtab = false

-- Format and organize imports on save
vim.api.nvim_create_autocmd("BufWritePre", {
  buffer = 0,
  callback = function()
    local params = vim.lsp.util.make_range_params()
    params.context = { only = { "source.organizeImports" } }
    local result = vim.lsp.buf_request_sync(0, "textDocument/codeAction", params, 3000)
    for _, res in pairs(result or {}) do
      for _, action in pairs(res.result or {}) do
        if action.edit then
          vim.lsp.util.apply_workspace_edit(action.edit, "utf-8")
        elseif action.command then
          vim.lsp.buf.execute_command(action.command)
        end
      end
    end
    vim.lsp.buf.format({ async = false })
  end,
})

local opts = { buffer = 0, silent = true }
local keymap = vim.keymap

keymap.set("n", "<leader>Gt", function()
  local func_name = vim.fn.search([[func \(Test\|Benchmark\)\zs\w\+]], "bcnW")
  if func_name == 0 then
    vim.notify("No test function found", vim.log.levels.WARN)
    return
  end
  local line = vim.fn.getline(func_name)
  local name = line:match("func (Test%w+)")
    or line:match("func (Benchmark%w+)")
  if name then
    vim.cmd("ToggleTerm direction=horizontal")
    vim.cmd('TermExec cmd="go test -v -run ' .. name .. ' ./"')
  end
end, vim.tbl_extend("force", opts, { desc = "Go: test under cursor" }))

keymap.set("n", "<leader>GT", function()
  vim.cmd("ToggleTerm direction=horizontal")
  vim.cmd('TermExec cmd="go test -v ./..."')
end, vim.tbl_extend("force", opts, { desc = "Go: test package" }))

keymap.set("n", "<leader>Gr", function()
  local file = vim.fn.expand("%")
  vim.cmd("ToggleTerm direction=horizontal")
  vim.cmd('TermExec cmd="go run ' .. file .. '"')
end, vim.tbl_extend("force", opts, { desc = "Go: run file" }))

keymap.set("n", "<leader>Gb", function()
  vim.cmd("ToggleTerm direction=horizontal")
  vim.cmd('TermExec cmd="go build ./..."')
end, vim.tbl_extend("force", opts, { desc = "Go: build" }))

keymap.set("n", "<leader>Gi", function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, vim.tbl_extend("force", opts, { desc = "Go: toggle inlay hints" }))
