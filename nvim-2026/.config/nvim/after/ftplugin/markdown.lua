vim.opt_local.textwidth = 80
vim.opt_local.conceallevel = 2

vim.opt_local.formatoptions:append("t")
vim.opt_local.formatoptions:remove("l")

-- Run only inside a zk notebook
-- if require("zk.util").notebook_root(vim.fn.expand("%:p")) ~= nil then
-- 	require("fleetscut.keymaps").zk_keymap()
-- end
