vim.pack.add({
	{ src = "https://github.com/nvim-mini/mini.completion" },
})

require("mini.completion").setup({
	set_vim_settings = false,
	window = {
		info = { border = "single" },
		signature = { border = "single" },
	},
	lsp_completion = {
		process_items = function(items, base)
			local processed = require("mini.completion").default_process_items(items, base)
			for _, item in ipairs(processed) do
				item.kind = nil
				item.details = nil
				item.labelDetails = nil
				item.menu = nil
			end
			return processed
		end,
	},
})

vim.o.completeopt = "menuone,noinsert"

_G.cr_action = function()
	if vim.fn.pumvisible() ~= 0 then
		local selected = vim.fn.complete_info()["selected"] ~= -1
		return vim.keycode(selected and "<C-y>" or "<C-y><CR>")
	end
	return vim.keycode("<CR>")
end

vim.keymap.set("i", "<CR>", "v:lua.cr_action()", { expr = true })
