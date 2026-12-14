-- Server configs come from nvim-lspconfig's lsp/<name>.lua; local overrides live in after/lsp/.
vim.lsp.enable({ "lua_ls", "gopls" })

vim.diagnostic.config({
	virtual_lines = false,
	virtual_text = true,
})
