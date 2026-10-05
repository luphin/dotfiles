return {
	"mason-org/mason.nvim",
	dependencies = {
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		"mason-org/mason-lspconfig.nvim",
		"hrsh7th/cmp-nvim-lsp",
	},
	config = function()

		-- import cmp-nvim-lsp plugin
		local cmp_nvim_lsp = require("cmp_nvim_lsp")

		-- used to enable autocompletion (assign to every lsp server config)
		local capabilities = cmp_nvim_lsp.default_capabilities()

		require("mason").setup()
		require("mason-lspconfig").setup({
			-- list of servers for mason to install
			ensure_installed = {
				"ts_ls",
				"html",
				"cssls",
				"tailwindcss",
				"lua_ls",
				"pyright",
				"astro",
			},
			automatic_enable = true,
		})

		-- Lua (lua-language-server)
		vim.lsp.config('lua_ls', {
			capabilities =  capabilities,
			settings = {
				Lua = {
					diagnostics = {
						globals = { 'vim' },
					},
					completion = {
						callSnippet = "Replace",
					}
				},
			},
		})

		vim.lsp.config('astro', {
			settings = {
				capabilities = capabilities,
				filetypes = {
					"astro",
				}
			}
		})


		vim.lsp.config("tailwindcss", {
			capabilities = capabilities,
			filetypes = {
				"astro",
				"html",
				"css",
				"scss",
				"javascript",
				"typescript",
				"javascriptreact",
				"typescriptreact",
			},
			settings = {
				tailwindCSS = {
					experimental = {
						classRegex = {
							"tw`([^`]*)",
							'tw="([^"]*)',
							'tw={"([^"}]*)',
							"tw\\.\\w+`([^`]*)",
						},
					},
				},
			},
		})

		vim.lsp.config('pyright', {
			capabilities = capabilities,
			settings = {
				python = {
					-- venvPath = ".",      -- Look in the current working directory
					-- venv = ".venv",      -- Name of your virtual environment folder
					analysis = {
						autoSearchPaths = true,
						useLibraryCodeForTypes = true,
						diagnosticMode = "workspace",
					},
				},
			},
		})

	end,
}
