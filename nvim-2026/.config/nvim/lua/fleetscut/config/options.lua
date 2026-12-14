require("vim._core.ui2").enable({
	enable = true,
	msg = {
		-- targets = {
		--     list_cmd = "pager",
		--     lua_print = "msg",
		--     emsg = "pager"
		-- },
		--msg = "cmd",
		pager = { height = 0.5 },
		dialog = { height = 0.5 },
		--cmd = { height = 0.5 },
		msg = { height = 0.5 },
	},
})

vim.opt.errorbells = false
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.nu = true
vim.opt.relativenumber = true
vim.opt.hlsearch = false
vim.opt.hidden = true
vim.opt.wrap = false
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.nvim/undodir"
vim.opt.undofile = true
vim.opt.incsearch = true
vim.opt.scrolloff = 10
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.splitbelow = true
vim.opt.splitright = true

vim.opt.updatetime = 250
--vim.opt.colorcolumn = "80"

vim.o.timeoutlen = 500
vim.o.completeopt = "menu,menuone,noselect"

vim.g.netrw_liststyle = 3
vim.g.netrw_banner = 0
vim.g.netrw_winsize = 25

-- foldmethod/foldexpr are set per buffer when treesitter starts (plugins/treesitter.lua)
vim.opt.foldlevelstart = 20

vim.opt.cmdheight = 1
vim.o.winborder = "rounded"

vim.opt.list = true
vim.opt.listchars:append("eol:↴")

vim.lsp.log.set_level("off")
