local M = {}

local telescopePickersModule = require("telescope.pickers")
local telescopeFindersModule = require("telescope.finders")
local telescopeConfigModule = require("telescope.config")
local telescopeActionsModule = require("telescope.actions")
local telescopeActionStateModule = require("telescope.actions.state")
local telescopeThemesModule = require("telescope.themes")

-- Minimal cursor-anchored picker for choosing a buffer-local formatter
-- override. `formatters` is the list of formatter names to offer, in the
-- same order conform would try them; the first entry is treated as the
-- default, so picking it clears the override instead of pinning it
-- explicitly. Selection is stored in `vim.b.conform_formatter`, which the
-- global `<Leader>f` keymap (modules/formatting.nix) passes to
-- `conform.format({ formatters = ... })` when set.
M.formatterPicker = function(formatters, opts)
	opts = opts or {}

	telescopePickersModule
		.new(telescopeThemesModule.get_cursor(), {
			prompt_title = "Formatter",
			finder = telescopeFindersModule.new_table({ results = formatters }),
			sorter = telescopeConfigModule.values.generic_sorter(opts),
			attach_mappings = function(prompt_bufnr, _)
				telescopeActionsModule.select_default:replace(function()
					telescopeActionsModule.close(prompt_bufnr)
					local selection = telescopeActionStateModule.get_selected_entry()
					if not selection then
						return
					end

					vim.b.conform_formatter = selection[1] ~= formatters[1] and selection[1] or nil
					vim.notify("Formatter: " .. selection[1])
				end)
				return true
			end,
		})
		:find()
end

return M
