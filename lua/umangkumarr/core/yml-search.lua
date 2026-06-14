local M = {}

local function find_nested_yml_matches(parts)
  local results = {}
  local yml_files = vim.fn.systemlist("find . -name '*.yml' -o -name '*.yaml'")

  for _, filepath in ipairs(yml_files) do
    local lines = vim.fn.readfile(filepath)
    local stack = {}

    for lnum, line in ipairs(lines) do
      local indent, key = line:match("^(%s*)([%w_%-]+)%s*:")
      if key then
        local depth = #indent

        while #stack > 0 and stack[#stack].indent >= depth do
          table.remove(stack)
        end

        table.insert(stack, { indent = depth, key = key })

        local current_path = {}
        for _, entry in ipairs(stack) do
          table.insert(current_path, entry.key)
        end
        local dotted = table.concat(current_path, ".")

        local search_path = table.concat(parts, ".")
        if dotted == search_path then
          table.insert(results, {
            filename = filepath:gsub("^%./", ""),
            lnum = lnum,
            col = 0,
            text = vim.trim(line),
          })
        end
      end
    end
  end

  return results
end

function M.search_yml_config(input)
  input = input or vim.fn.input("Config path (dotted): ")
  if input == "" then
    return
  end

  local parts = vim.split(input, "%.")
  local results = find_nested_yml_matches(parts)

  if #results == 0 then
    vim.notify("No matches for: " .. input, vim.log.levels.WARN)
    return
  end

  local pickers = require("telescope.pickers")
  local finders = require("telescope.finders")
  local conf = require("telescope.config").values
  local make_entry = require("telescope.make_entry")

  pickers.new({}, {
    prompt_title = "YML Config: " .. input,
    finder = finders.new_table({
      results = results,
      entry_maker = function(entry)
        return make_entry.set_default_entry_mt({
          value = entry,
          display = entry.filename .. ":" .. entry.lnum .. "  " .. entry.text,
          ordinal = entry.filename .. " " .. entry.text,
          filename = entry.filename,
          lnum = entry.lnum,
          col = 1,
        }, {})
      end,
    }),
    sorter = conf.generic_sorter({}),
    previewer = conf.grep_previewer({}),
  }):find()
end

function M.search_word_under_cursor_yml()
  local word = vim.fn.expand("<cWORD>")
  word = word:gsub('["\',;]', "")
  M.search_yml_config(word)
end

function M.setup()
  vim.keymap.set("n", "<leader>yc", function()
    M.search_yml_config()
  end, { desc = "Search YML config by dotted path" })

  vim.keymap.set("n", "<leader>yw", function()
    M.search_word_under_cursor_yml()
  end, { desc = "Search YML config for word under cursor" })
end

return M
