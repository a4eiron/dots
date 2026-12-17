local opt = vim.opt

opt.termguicolors = true
opt.number = true
opt.relativenumber = true
opt.cursorline = false
opt.signcolumn = "yes"
opt.showmode = false
opt.pumheight = 10
opt.pumborder = "solid"
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.smoothscroll = true
opt.winborder = "solid"
opt.list = true
opt.listchars = {
	tab = "» ",
	trail = "·",
	nbsp = "␣",
}

opt.clipboard = "unnamedplus"

opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.softtabstop = 4
opt.smartindent = true
opt.breakindent = true
opt.wrap = false

opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split"

opt.undofile = true
opt.swapfile = false
opt.backup = false
opt.writebackup = false
opt.updatetime = 250
opt.timeoutlen = 300

opt.splitbelow = true
opt.splitright = true
opt.splitkeep = "screen"

vim.cmd("packadd nvim.undotree")

require("vim._core.ui2").enable({
	enable = true,
	msg = {
		targets = "msg",
	},
})
