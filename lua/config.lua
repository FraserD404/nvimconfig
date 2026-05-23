-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Setup lazy.nvim
require("lazy").setup({
	spec = {
		-- 1. nvim-tree
		{
			"nvim-tree/nvim-tree.lua",
			version = "*",
			lazy = false,
			config = function()
				require("nvim-tree").setup {}
			end,
		},

		-- 2. blink.cmp (Reverted to stable pre-built binaries)
		{
			'saghen/blink.cmp',

			-- This locks it to the stable version that does NOT require manual building
			version = 'v0.*', 

			dependencies = { 'rafamadriz/friendly-snippets', 'saghen/blink.lib'},

			---@module 'blink.cmp'
			---@type blink.cmp.Config
			opts = {
				keymap = { preset = 'super-tab' },

				appearance = {
					nerd_font_variant = 'normal'
				},

				completion = { documentation = { auto_show = false } },

				sources = {
					default = { 'lsp', 'path', 'snippets', 'buffer' },
				},

				fuzzy = { implementation = "prefer_rust_with_warning" }
			},

			opts_extend = { "sources.default" }
		},
		{
			"folke/tokyonight.nvim",
			lazy = false,
			priority = 1000,
			opts = {},
		}
	},
	install = { colorscheme = { "habamax" } },
	checker = { enabled = true, notify = false }
})
