vim.pack.add({
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/mason-org/mason-lspconfig.nvim" },
	{ src = "https://github.com/whoIsSethDaniel/mason-tool-installer.nvim" },
})

require("mason").setup()
require("mason-lspconfig").setup()
require("mason-tool-installer").setup({
	ensure_installed = {
		"tree-sitter-cli",

		"clangd",
		"gopls",
		"rust-analyzer",
		"lua-language-server",

		"clang-format",
		"goimports",
		"stylua",
		"ruff",
	},
})
