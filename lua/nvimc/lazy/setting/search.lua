-- telescope
local tsbi = require("telescope.builtin")
vim.keymap.set("n", "<leader>sf", tsbi.find_files, { desc = "[S]earch [F]iles" })
vim.keymap.set("n", "<leader>sh", tsbi.help_tags, { desc = "[S]earch [H]elp" })
vim.keymap.set("n", "<leader>sd", tsbi.diagnostics, { desc = "[S]earch [D]iagnostics" })
vim.keymap.set("n", "<leader>sg", tsbi.live_grep, { desc = "[S]earch by [G]rep" })
vim.keymap.set({ "n", "v" }, "<leader>sw", tsbi.grep_string, { desc = "[S]earch current [W]ord" })
