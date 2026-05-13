return {
	{
		"folke/flash.nvim",
		event = "VeryLazy",
		---@type Flash.Config
		opts = {},
		keys = {
			-- 快捷键要改
			--		{
			--			"s",
			--			mode = { "n", "x", "o" },
			--		function()
			--			require("flash").jump()
			--		end,
			--			desc = "Flash",
			--	},
			--	{
			--		"S",
			--		mode = { "n", "x", "o" },
			--		function()
			--			require("flash").treesitter()
			--		end,
			--			desc = "Flash Treesitter",
			--		},
			--		{
			--			"r",
			--			mode = "o",
			--			function()
			--				require("flash").remote()
			--		end,
			--		desc = "Remote Flash",
			--	},
			--	{
			--		"R",
			--		mode = { "o", "x" },
			--		function()
			--				require("flash").treesitter_search()
			--			end,
			--			desc = "Treesitter Search",
			--		},
			--		{
			--			"<c-s>",
			--			mode = { "c" },
			--			function()
			--				require("flash").toggle()
			--			end,
			--			desc = "Toggle Flash Search",
			--		},
		},
	},

	{ "nvim-mini/mini.ai", version = false },
	{ "nvim-mini/mini.surround", version = false },
	{
		"folke/ts-comments.nvim",
		opts = {},
		event = "VeryLazy",
		enabled = vim.fn.has("nvim-0.10.0") == 1,
	},
	{
		"MeanderingProgrammer/render-markdown.nvim",
		dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.icons" }, -- if you use standalone mini plugins
		---@module 'render-markdown'
		---@type render.md.UserConfig
		opts = {
			file_types = { "markdown", "Avante" },
		},
		ft = { "markdown", "Avante" },
	},
	{
		"folke/trouble.nvim",
		opts = {}, -- 使用默认配置
		cmd = "Trouble",
		keys = {
			{ "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (Trouble)" },
			{ "<leader>cs", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Symbols (Trouble)" },
		},
	},
	{
		"stevearc/conform.nvim",
		keys = {
			{
				-- 手动格式化 (Normal 模式)
				"<leader>f",
				function()
					require("conform").format({ async = true, lsp_fallback = true })
				end,
				mode = "",
				desc = "Format buffer",
			},
		},
		opts = {

			formatters_by_ft = {
				lua = { "stylua" },
				-- Python: 优先使用 ruff，它比 black 快得多
				python = { "ruff_fix", "ruff_format" },
				go = { "goimports", "gofmt" },
				rust = { "rustfmt" },
				cpp = { "clang-format" },
				-- 其他文件
				["_"] = { "trim_whitespace" },
			},
			format_on_save = function(bufnr)
				-- 如果设置了全局或缓冲区禁用，则退出
				if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
					return
				end
				return { timeout_ms = 500, lsp_fallback = true }
			end,
		},
	},
	{
		"rachartier/tiny-inline-diagnostic.nvim",
		event = "LspAttach", -- 只有开启 LSP 时才加载
		priority = 1000, -- 确保在颜色主题后加载
		config = function()
			require("tiny-inline-diagnostic").setup({
				-- 这里的配置能完美解决你说的“重叠”问题
				preset = "modern", -- 现代风格
				options = {
					-- 这一行很关键：如果一行有多个错误，它会全部显示，而不是重叠
					multiple_diag_under_cursor = true,
					-- 只有光标在的那一行显示所有错误（保持屏幕干净）
					-- 或者设置为 false 让所有行都显示
					show_all_diags_on_curscript = false,
					-- 诊断信息的显示格式
					format = function(diag)
						return diag.message
					end,
				},
			})

			-- 关键步骤：关闭原生的虚拟文本，否则会显示两份，造成混乱
			vim.diagnostic.config({ virtual_text = false })
		end,
	},
	{ "echasnovski/mini.pairs", version = false, opts = {} },
	{
		"ThePrimeagen/vim-be-good",
	},
	--	{
	--		"m4xshen/hardtime.nvim",
	--		lazy = false,
	--		dependencies = { "MunifTanjim/nui.nvim" },
	--		opts = {},
	--	},
	{
		"smjonas/inc-rename.nvim",
		opts = {},
	},
}
