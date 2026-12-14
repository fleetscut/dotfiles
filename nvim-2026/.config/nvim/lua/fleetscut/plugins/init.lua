-- Build hooks + :Pack* commands; must come before vim.pack.add()
require("fleetscut.plugins.pack")

-- Must be set before vim-tmux-navigator loads
vim.g.tmux_navigator_disable_when_zoomed = 1

vim.pack.add({
	-- Deps
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/rafamadriz/friendly-snippets",

	--- Treesitter
	{
		src = "https://github.com/nvim-treesitter/nvim-treesitter",
		version = "main",
	},
	"https://github.com/nvim-treesitter/nvim-treesitter-context",
	"https://github.com/windwp/nvim-ts-autotag",

	"https://github.com/nvim-tree/nvim-web-devicons",

	"https://github.com/mbbill/undotree",

	-- Telescope
	"https://github.com/nvim-telescope/telescope.nvim",
	"https://github.com/nvim-telescope/telescope-fzf-native.nvim",
	"https://github.com/nvim-telescope/telescope-ui-select.nvim",

	"https://github.com/hedyhli/outline.nvim",

	-- mini.nvim
	"https://github.com/nvim-mini/mini.nvim",

	-- blink.cmp
	"https://github.com/onsails/lspkind.nvim",
	"https://github.com/saghen/blink.lib",
	"https://github.com/saghen/blink.cmp",

	-- lsp
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	"https://github.com/mfussenegger/nvim-lint.git",
	"https://github.com/stevearc/conform.nvim.git",

	"https://github.com/catgoose/nvim-colorizer.lua",

	"https://github.com/zbirenbaum/copilot.lua",

	"https://github.com/tpope/vim-dadbod",
	"https://github.com/kristijanhusak/vim-dadbod-ui",
	"https://github.com/kristijanhusak/vim-dadbod-completion",

	"https://github.com/tpope/vim-fugitive",

	"https://github.com/lewis6991/gitsigns.nvim",

	"https://github.com/vieitesss/miniharp.nvim",

	"https://github.com/nvim-lualine/lualine.nvim",

	"https://github.com/folke/lazydev.nvim",
	"https://github.com/MeanderingProgrammer/render-markdown.nvim",

	"https://github.com/HiPhish/rainbow-delimiters.nvim",

	"https://github.com/Kicamon/markdown-table-mode.nvim",

	-- Pairs with the christoomey/vim-tmux-navigator TPM plugin in tmux.conf
	"https://github.com/christoomey/vim-tmux-navigator",

	"https://github.com/theholocoder/omarchy-pack-theme.nvim",
})

require("fleetscut.plugins.themes")
require("fleetscut.plugins.telescope")
require("fleetscut.plugins.outline")
require("fleetscut.plugins.lazydev")
require("fleetscut.plugins.lsp")
require("fleetscut.plugins.treesitter")
require("fleetscut.plugins.blink")
require("fleetscut.plugins.mini")
require("fleetscut.plugins.colorizer")
require("fleetscut.plugins.copilot")
require("fleetscut.plugins.dadbod")
require("fleetscut.plugins.gitsigns")
require("fleetscut.plugins.harpoon")
require("fleetscut.plugins.lualine")
require("fleetscut.plugins.notes")
require("fleetscut.plugins.rainbow-delimiters")
require("fleetscut.plugins.tablemode")
require("fleetscut.plugins.undotree")
require("fleetscut.plugins.autotag")
