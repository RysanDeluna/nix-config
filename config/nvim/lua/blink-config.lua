-- Autocompletion
--
--
require("luasnip.loaders.from_vscode").lazy_load()

require("blink.cmp").setup({
	fuzzy = {
		implementation = "lua",
		prebuilt_binaries = {
			download = false,
		},
	},
	snippets = { preset = "luasnip" },
	sources = {
		default = { "lsp", "snippets", "path", "buffer" },
	},
	keymap = {
		preset = "default",
		["<Tab>"] = { "select_and_accept", "fallback" },
	},
	completion = {
		documentation = { auto_show = false, auto_show_delay_ms = 500 },
		list = {
			selection = {
				preselect = false,
			},
		},
	},
	signature = { enabled = true },
})
