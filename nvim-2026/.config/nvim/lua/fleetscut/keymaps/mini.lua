local opts = { silent = true }

vim.keymap.set("n", "<Leader>o", ":lua require('mini.files').open()<CR>", opts)
