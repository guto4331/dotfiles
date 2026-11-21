return {
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		opts = {
			style = "night",
			on_highlights = function(highlights, colors)
				highlights.SpellBad.fg = colors.red
				if vim.env.TERM_PROGRAM == "herdr" then
					-- Herdrでは波線と下線色を組み合わせると、手前の文字色が誤って引き継がれることがある。
					for _, name in ipairs({ "SpellBad", "SpellCap", "SpellLocal", "SpellRare" }) do
						local highlight = highlights[name]
						highlight.fg = highlight.fg or highlight.sp
						highlight.sp = nil
						highlight.undercurl = nil
						highlight.underline = true
					end
				end
			end,
		},
		config = function(_, opts)
			require("tokyonight").setup(opts)
			vim.cmd.colorscheme("tokyonight")
		end,
	},
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			options = { theme = "tokyonight", globalstatus = true },
			extensions = { "neo-tree", "lazy" },
		},
	},
}
