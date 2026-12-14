-- Overrides on top of nvim-lspconfig's lsp/lua_ls.lua (after/lsp/ takes precedence).
-- Neovim runtime + plugin libraries are provided on demand by lazydev.nvim.
return {
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			diagnostics = { disable = { "missing-fields" } },
			telemetry = { enable = false },
		},
	},
}
