require("mini.comment").setup()
require("mini.pairs").setup()
require("mini.surround").setup({
	mappings = {
		add = "gsa",
		delete = "gsd",
		find = "gsf",
		find_left = "gsF",
		highlight = "gsh",
		replace = "gsr",
		update_n_lines = "gsn",
	},
})
require("mini.cursorword").setup()
require("mini.indentscope").setup()
local snippets = require("mini.snippets")
snippets.setup({
	snippets = {
		snippets.gen_loader.from_lang(),
	},
})
-- blink.cmp's mini_snippets preset already provides these; start_lsp_server() duplicated them
require("mini.files").setup()
-- LSP progress notifications (replaces noice); vim.notify itself is left to ui2
require("mini.notify").setup()

require("fleetscut.keymaps.mini")
