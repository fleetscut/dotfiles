-- Copilot only runs on the work profile, configured by the (untracked)
-- fleetscut.work modules.
if os.getenv("PROFILE") ~= "work" then
	return
end

local ok, work = pcall(require, "fleetscut.work.enabled")
if not ok or not work.copilot_enabled then
	return
end

local work_copilot = require("fleetscut.work.copilot")
vim.g.copilot_proxy = work_copilot.copilot_proxy
vim.g.copilot_proxy_strict_ssl = work_copilot.copilot_proxy_strict_ssl

require("copilot").setup({
	suggestion = { enabled = false },
	panel = { enabled = false },
})

require("fleetscut.keymaps.copilot")
