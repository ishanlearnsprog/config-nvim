-- treesitter
local parsers = {
    "bash", "css", "csv", "dockerfile", "html", "java", "javadoc", "javascript", "json", "lua", "luadoc", "markdown", "markdown_inline", "sql", "toml", "typescript", "vim", "vimdoc", "yaml", "zsh"
}

require("nvim-treesitter").install(parsers)

vim.api.nvim_create_autocmd("FileType", {
  pattern = parsers,
  callback = function() vim.treesitter.start() end,
})

-- lsp
require("mason-lspconfig").setup({
    automatic_enable = {
        exclude = {
            "lua_ls",
            "jdtls"
        }
    }
})

-- completion
local cmp = require("cmp")
cmp.setup({
	snippet = {
		expand = function(args)
			require("luasnip").lsp_expand(args.body)
		end
	},
	window = {
		completion = cmp.config.window.bordered(),
		documentation = cmp.config.window.bordered(),
	},
	mapping = cmp.mapping.preset.insert({
		["<C-b>"] = cmp.mapping.scroll_docs(-4),
		["<C-f>"] = cmp.mapping.scroll_docs(4),
      	["<C-Space>"] = cmp.mapping.complete(),
      	["<C-e>"] = cmp.mapping.abort(),
      	["<CR>"] = cmp.mapping.confirm({ select = true })
	}),
	sources = cmp.config.sources({
		{ name = "nvim_lsp" },
		{ name = "luasnip" }
	}, {
		{ name = "buffer" }
	})
})

-- lsp lua_language_server
vim.lsp.config("lua_ls", {settings = {Lua = {diagnostics = {globals = { "vim" }}}}})

-- lsp jdtls
local home = os.getenv("HOME")
local jdtls_path = home .. "/.local/share/nvim/mason/packages/jdtls"
local lombok_path = jdtls_path .. "/lombok.jar"
local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
local workspace_dir = home .. "/.local/share/nvim/jdtls-workspace/" .. project_name

vim.lsp.config("jdtls", {
    cmd = {
	    "java",
	    "-Declipse.application=org.eclipse.jdt.ls.core.id1",
	    "-Dosgi.bundles.defaultStartLevel=4",
	    "-Declipse.product=org.eclipse.jdt.ls.core.product",
	    "-Dlog.protocol=true",
	    "-Dlog.level=ALL",
	    "-Xmx1g",
	    "--add-modules=ALL-SYSTEM",
	    "--add-opens",
	    "java.base/java.util=ALL-UNNAMED",
	    "--add-opens",
	    "java.base/java.lang=ALL-UNNAMED",
	    "-javaagent:" .. lombok_path,
	    "-jar",
	    vim.fn.glob(jdtls_path .. "/plugins/org.eclipse.equinox.launcher_*.jar"),
	    "-configuration",
	    jdtls_path .. "/config_mac_arm",
	    "-data",
	    workspace_dir,
	},
	settings = {
		java = {
			eclipse = {
				downloadSources = true,
			},
			configuration = {
				updateBuildConfiguration = "interactive",
			},
			maven = {
				downloadSources = true,
			},
			implementationsCodeLens = {
				enabled = true,
			},
			referencesCodeLens = {
				enabled = true,
			},
		},
	},
	init_options = {
		bundles = {},
	}
})

-- completion language specific
local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- completion vtsls
vim.lsp.config("vtsls", {
	capabilities = capabilities
})

-- completion lua_ls
vim.lsp.config("lua_ls", {
	capabilities = capabilities
})

-- completion jdtls
vim.lsp.config("jdtls", {
	capabilities = capabilities
})

vim.lsp.enable("vtsls")
vim.lsp.enable("lua_ls")
vim.lsp.enable("jdtls")
