-- catppuccin, treesitter
return {
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,
        config = function()
            require("catppuccin").setup({
                flavour = "mocha",
                color_overrides = {
                    mocha = {
                        base = "#000000",
                        mantle = "#000000",
                        crust = "#000000"
                    }
                },
                styles = {
                    comments = { "italic" }
                }
            })
        end,
    },
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter").setup({
                ensure_installed = {
                    "bash", "c", "cmake", "cpp", "css", "csv", "dart", "dockerfile", "go", "gomod", "gosum", "html",
                    "javascript", "json", "kotlin", "latex", "lua", "luadoc", "markdown", "markdown_inline", "nginx", "python",
                    "query", "sql", "sqlite", "tmux", "vim", "vimdoc", "zathurarc"
                },
                sync_install = false,
                auto_installed = true,
                highlight = {
                    enable = true,
                    additional_vim_regex_highlighting = { "markdown" },
                },
                indent = {
                    enable = true
                },
            })
        end
    }
}
