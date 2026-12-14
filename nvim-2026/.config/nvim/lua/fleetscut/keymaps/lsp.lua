-- Buffer-local LSP keymaps, set only when a server attaches.
-- Neovim's built-in defaults (grn, gra, grr, gri, grt, gO, K, i_CTRL-S) also remain available.
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("fleetscut_lsp_keymaps", { clear = true }),
	callback = function(args)
		local function map(lhs, rhs, desc)
			vim.keymap.set("n", lhs, rhs, { buffer = args.buf, silent = true, desc = desc })
		end

		map("gG", "<Cmd>Telescope lsp_definitions<CR>", "LSP definitions")
		map("gD", vim.lsp.buf.declaration, "LSP declaration")
		map("gR", "<Cmd>Telescope lsp_references<CR>", "LSP references")
		map("ga", vim.lsp.buf.code_action, "LSP code action")
		map("gs", vim.lsp.buf.signature_help, "LSP signature help")
		map("gh", vim.lsp.buf.hover, "LSP hover")
		map("gl", vim.diagnostic.open_float, "Line diagnostics")
	end,
})

vim.keymap.set("n", "<Leader>so", "<Cmd>Outline<CR>", { silent = true, desc = "Symbols outline" })
