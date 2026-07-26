require("ibl").setup({})

require("gitsigns").setup({
    signs = {
        add = { text = "+" },
        change = { text = "~" },
        delete = { text = "_" },
        topdelete = { text = "‾" },
        changedelete = { text = "~" },
        untracked    = { text = "┆" }
    }
})

local harpoon_mark = require("harpoon.mark")
local harpoon_ui = require("harpoon.ui")

vim.keymap.set("n", "<leader>na", function() harpoon_mark.add_file() end, { desc = "[A]dd Mark" })
vim.keymap.set("n", "<leader>ne", function() harpoon_ui.toggle_quick_menu() end, { desc = "[E]xplore Marks" })
vim.keymap.set("n", "<leader>n1", function() harpoon_ui.nav_file(1) end, { desc = "Goto Mark [1]" })
vim.keymap.set("n", "<leader>n2", function() harpoon_ui.nav_file(2) end, { desc = "Goto Mark [2]" })
vim.keymap.set("n", "<leader>n3", function() harpoon_ui.nav_file(3) end, { desc = "Goto Mark [3]" })
vim.keymap.set("n", "<leader>nk", function() harpoon_ui.nav_prev() end, { desc = "Goto Prev Mark" })
vim.keymap.set("n", "<leader>nj", function() harpoon_ui.nav_next() end, { desc = "Goto Next Mark" })
