-- nvim-treesitter `main` branch: setup() only takes install_dir. Parsers are
-- installed explicitly and highlighting/indent are started per buffer.
local ts = require("nvim-treesitter")

local parsers = {
	"awk",
	"bash",
	"c",
	"cmake",
	"comment",
	"cpp",
	"css",
	"csv",
	"diff",
	"dockerfile",
	"git_config",
	"git_rebase",
	"gitattributes",
	"gitcommit",
	"gitignore",
	"glsl",
	"go",
	"gomod",
	"gpg",
	"graphql",
	"html",
	"http",
	"ini",
	"java",
	"javascript",
	"jq",
	"jsdoc",
	"json",
	"json5",
	"latex",
	"lua",
	"luadoc",
	"make",
	"markdown",
	"markdown_inline",
	"ninja",
	"passwd",
	"python",
	"query",
	"regex",
	"rust",
	"sql",
	"toml",
	"tsx",
	"typescript",
	"vim",
	"vimdoc",
	"xml",
	"yaml",
}

-- No-op for parsers that are already installed; runs asynchronously.
ts.install(parsers)

-- Filetypes whose treesitter indent is worse than the regex indent
local no_ts_indent = { python = true }

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("fleetscut_treesitter", { clear = true }),
	callback = function(args)
		local lang = vim.treesitter.language.get_lang(args.match)
		if not lang or not vim.treesitter.language.add(lang) then
			return
		end
		if not pcall(vim.treesitter.start, args.buf, lang) then
			return
		end
		vim.wo[0][0].foldmethod = "expr"
		vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
		if not no_ts_indent[args.match] then
			vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
		end
	end,
})

require("treesitter-context").setup({
	enable = true,
	max_lines = 0,
	trim_scope = "outer",
	zindex = 20,
	mode = "cursor",
})
