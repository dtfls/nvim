local M = {}

function M.pick()
  local actions = require("telescope.actions")
  local action_state = require("telescope.actions.state")
  local conf = require("telescope.config").values
  local finders = require("telescope.finders")
  local pickers = require("telescope.pickers")

  local current_tab = vim.api.nvim_get_current_tabpage()
  local results = {}

  for index, tab in ipairs(vim.api.nvim_list_tabpages()) do
    local win = vim.api.nvim_tabpage_get_win(tab)
    local buf = vim.api.nvim_win_get_buf(win)
    local name = vim.api.nvim_buf_get_name(buf)
    local label = name ~= "" and vim.fn.fnamemodify(name, ":~:.") or "[No Name]"
    local modified = vim.bo[buf].modified and " [+]" or ""
    local marker = tab == current_tab and "*" or " "
    local panes = #vim.api.nvim_tabpage_list_wins(tab)

    table.insert(results, {
      display = string.format("%s %d  %s%s  (%d panes)", marker, index, label, modified, panes),
      ordinal = string.format("%d %s", index, label),
      tab = tab,
    })
  end

  pickers.new({}, {
    prompt_title = "Open Tabs",
    finder = finders.new_table({
      results = results,
      entry_maker = function(entry)
        return {
          value = entry,
          display = entry.display,
          ordinal = entry.ordinal,
        }
      end,
    }),
    previewer = false,
    sorter = conf.generic_sorter({}),
    attach_mappings = function(prompt_bufnr)
      actions.select_default:replace(function()
        local selection = action_state.get_selected_entry()

        actions.close(prompt_bufnr)

        if selection then
          vim.api.nvim_set_current_tabpage(selection.value.tab)
        end
      end)

      return true
    end,
  }):find()
end

return M
