vim.pack.add({
	{ src = "https://github.com/nvim-mini/mini.nvim" },
})

require("mini.basics").setup({
	options = { basic = true },
	autocommands = { basic = true },
	mappings = { basic = true, windows = true },
	silent = true,
})

require("mini.pick").setup()
require("mini.extra").setup()
require("mini.icons").setup()
require("mini.icons").mock_nvim_web_devicons()

require("mini.pairs").setup()
require("mini.input").setup()
require("mini.surround").setup()

require("mini.tabline").setup({
	format = function(buf_id, label)
		local suffix = vim.bo[buf_id].modified and "+ " or "  "
		local default_format = require("mini.tabline").default_format(buf_id, label)
		return "  " .. default_format .. suffix
	end,
})
