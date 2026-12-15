-- Highlight, edit, and navigate code
require("nvim-treesitter").setup {
    opts = {
	ensure_installed = {},
	auto_install = false,
    },
    highlight = {
        enable = true,
    },
}
