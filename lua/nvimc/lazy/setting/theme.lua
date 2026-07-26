-- catppuccin
require("catppuccin").setup({
	flavour = "mocha",
    color_overrides = {
		mocha = {
            base = "#000000",
            mantle = "#090909",
            crust = "#181818"
        }
    },
    styles = {
        comments = { "italic" }
    }
})

vim.cmd.colorscheme "catppuccin-mocha"
