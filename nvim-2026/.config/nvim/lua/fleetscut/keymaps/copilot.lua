local opts = { silent = true }

vim.keymap.set('i', '<C-y>', function()
                require("copilot.suggestion").accept()
            end, opts)
