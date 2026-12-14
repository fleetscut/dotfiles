-- Helpers for Neovim's built-in plugin manager (vim.pack).
-- Must be required before vim.pack.add() so the build hooks see first installs.

-- Build hooks ---------------------------------------------------------------

local function notify(msg, level)
	vim.schedule(function()
		vim.notify("[pack] " .. msg, level or vim.log.levels.INFO)
	end)
end

vim.api.nvim_create_autocmd("PackChanged", {
	group = vim.api.nvim_create_augroup("fleetscut_pack_hooks", { clear = true }),
	callback = function(ev)
		local name, kind, path = ev.data.spec.name, ev.data.kind, ev.data.path

		-- Parsers must match the plugin's queries after every plugin update
		if name == "nvim-treesitter" and kind == "update" then
			if not ev.data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			vim.cmd("TSUpdate")
		end

		-- Rebuild blink.cmp's Rust fuzzy matcher for the new revision (async;
		-- first installs are handled in plugins/blink.lua once it is loaded)
		if name == "blink.cmp" and kind == "update" then
			require("blink.cmp").build()
		end

		-- Compile libfzf.so. Synchronous on install so the extension can load
		-- in the same startup; async on update.
		if name == "telescope-fzf-native.nvim" and (kind == "install" or kind == "update") then
			local function on_exit(res)
				if res.code ~= 0 then
					notify("make failed for telescope-fzf-native: " .. (res.stderr or ""), vim.log.levels.ERROR)
				end
			end
			if kind == "install" then
				on_exit(vim.system({ "make" }, { cwd = path }):wait())
			else
				vim.system({ "make" }, { cwd = path }, on_exit)
			end
		end
	end,
})

-- Commands ------------------------------------------------------------------

local function plugin_names(arglead)
	local names = {}
	for _, p in ipairs(vim.pack.get(nil, { info = false })) do
		if vim.startswith(p.spec.name, arglead) then
			names[#names + 1] = p.spec.name
		end
	end
	return names
end

vim.api.nvim_create_user_command("PackUpdate", function(args)
	vim.pack.update(#args.fargs > 0 and args.fargs or nil)
end, {
	nargs = "*",
	complete = plugin_names,
	desc = "Fetch plugin updates and review them (:w to apply, :q to cancel)",
})

vim.api.nvim_create_user_command("PackStatus", function()
	vim.pack.update(nil, { offline = true })
end, { desc = "Show pending plugin changes without downloading" })

vim.api.nvim_create_user_command("PackRestore", function()
	vim.pack.update(nil, { target = "lockfile" })
end, { desc = "Review rolling plugins back to nvim-pack-lock.json" })

vim.api.nvim_create_user_command("PackClean", function()
	local inactive = {}
	for _, p in ipairs(vim.pack.get(nil, { info = false })) do
		if not p.active then
			inactive[#inactive + 1] = p.spec.name
		end
	end
	if #inactive == 0 then
		notify("No unused plugins")
		return
	end
	local msg = "Delete plugins not loaded in this session?\n"
		.. "(inactive omarchy theme plugins will be re-downloaded when you switch to them)\n\n  "
		.. table.concat(inactive, "\n  ")
	if vim.fn.confirm(msg, "&Yes\n&No", 2) == 1 then
		vim.pack.del(inactive)
		notify("Deleted " .. #inactive .. " plugin(s)")
	end
end, { desc = "Delete plugins on disk that are not loaded in this session" })
