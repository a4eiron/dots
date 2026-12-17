vim.pack.add({
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})

local ts = require("nvim-treesitter")

local function enable(buf)
	if not vim.api.nvim_buf_is_valid(buf) then
		return
	end
	if not pcall(vim.treesitter.start, buf) then
		return
	end
	-- vim.api.nvim_buf_call(buf, function()
	-- vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
	-- 	vim.wo.foldmethod = "expr"
	-- 	vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	-- end)
end

local pending = {}

vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		local lang = vim.treesitter.language.get_lang(args.match)
		if not lang then
			return
		end

		if vim.tbl_contains(ts.get_installed(), lang) then
			enable(args.buf)
			return
		end

		if not vim.tbl_contains(ts.get_available(), lang) then
			return
		end

		if pending[lang] then
			return
		end
		pending[lang] = true
		ts.install(lang):await(function()
			pending[lang] = nil
			vim.schedule(function()
				enable(args.buf)
			end)
		end)
	end,
})
