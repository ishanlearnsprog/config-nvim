-- telescope
-- deps: plenary, telescope-fzf-native
return {
    {
        "nvim-telescope/telescope.nvim",
        tag = "v0.2.1",
        event = 'VimEnter',
        dependencies = {
            "nvim-lua/plenary.nvim",
            { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
        },
        config = function()
            require("telescope").setup({})

            local builtin = require("telescope.builtin")
            vim.keymap.set("n", "<leader>ff", builtin.find_files, {})
            vim.keymap.set("n", "<leader>fe", builtin.live_grep, {})
            vim.keymap.set("n", "<leader>fb", builtin.current_buffer_fuzzy_find, {})
        end
    }
}
