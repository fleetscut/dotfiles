local blink = require("blink.cmp")

blink.setup({
	keymap = {
		preset = "default",
		["<c-n>"] = { "select_next" },
		["<c-p>"] = { "select_prev" },
		["<c-b>"] = { "scroll_documentation_up" },
		["<c-f>"] = { "scroll_documentation_down" },
		["<c-space>"] = { "show" },
		["<c-t>"] = { "cancel" },
		["<c-s>"] = { "select_and_accept" },
	},
	completion = {
		trigger = {
			show_in_snippet = true,
			show_on_keyword = true,
			show_on_trigger_character = true,
		},
		menu = {
			auto_show = true,
			draw = {
				components = {
					kind_icon = {
						text = function(ctx)
							return require("lspkind").symbol_map[ctx.kind] or ""
						end,
					},
				},
			},
			border = "rounded",
			winblend = 10,
			-- winhighlight = "Normal:Normal,FloatBorder:NormalFloat",
			scrollbar = true,
		},
		documentation = {
			auto_show = true,
			window = {
				border = "rounded",
			},
		},
		accept = {
			auto_brackets = {
				enabled = true,
			},
		},
	},

	cmdline = {
		enabled = true,
		keymap = {
			preset = "cmdline",
		},
		completion = {
			menu = {
				auto_show = true,
			},
		},
	},

	sources = {
		default = { "lazydev", "lsp", "path", "snippets", "buffer" },
		per_filetype = {
			sql = { "snippets", "dadbod", "buffer" },
		},
		providers = {
			snippets = {
				module = "blink.cmp.sources.snippets",
			},
			lazydev = {
				name = "LazyDev",
				module = "lazydev.integrations.blink",
				score_offset = 100,
			},
			dadbod = {
				name = "Dadbod",
				module = "vim_dadbod_completion.blink",
			},
		},
	},

	snippets = {
		preset = "mini_snippets",
	},
	signature = {
		enabled = true,
	},
	-- blink v2 (main) has no prebuilt binaries, so the Rust matcher is compiled
	-- locally. Use the Lua matcher silently until that build exists.
	fuzzy = {
		implementation = "prefer_rust",
	},
})

-- First install, or an update made outside :PackUpdate: build in the background
-- (cargo takes a minute or two). The Rust matcher is used from the next start.
if not blink.library_available() then
	blink.build()
end
