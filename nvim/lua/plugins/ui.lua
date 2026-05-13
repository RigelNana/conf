return {
	{
		"echasnovski/mini.icons",
		opts = {
			mock_nvim_web_devicons = true,
		},
		config = function(_, opts)
			require("mini.icons").setup(opts)
			require("mini.icons").mock_nvim_web_devicons()
		end,
	},
	{
		"gbprod/nord.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("nord").setup({})
			vim.cmd.colorscheme("nord")
		end,
	},
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		---@type snacks.Config
		opts = {
			-- your configuration comes here
			-- or leave it empty to use the default settings
			-- refer to the configuration section below
			bigfile = { enabled = true },
			dashboard = { enabled = true },
			explorer = { enabled = true },
			indent = { enabled = true },
			input = { enabled = true },
			picker = { enabled = true, jump = {
				cmd = "edit",
			} },
            image = {enabled = true},
			notifier = { enabled = true },
			quickfile = { enabled = true },
			scope = { enabled = true },
			scroll = { enabled = false },
			statuscolumn = { enabled = true, left = { "mark", "sign" }, right = { "fold", "git" } },
			terminal = { enabled = true },
			words = { enabled = true },
		},
	},
	{
		"stevearc/oil.nvim",
		---@module 'oil'
		---@type oil.SetupOpts
		opts = {},
		dependencies = { { "nvim-mini/mini.icons", opts = {} } },
		lazy = false,
	},
	{
		"folke/noice.nvim",
		event = "VeryLazy",
		opts = {
			-- 1. 核心逻辑：让所有的浮窗和文档支持换行
			views = {
				notify = {
					replace = true, -- 相同消息不重复弹出
					merge = true, -- 合并相同消息
					win_options = {
						wrap = true, -- 开启换行
						linebreak = true, -- 不在单词中间断开
					},
				},
				popup = {
					win_options = {
						wrap = true,
						linebreak = true,
					},
				},
				hover = {
					border = { style = "rounded" },
					position = { row = 2, col = 2 },
					win_options = {
						wrap = true, -- 开启换行
						linebreak = true, -- 不在单词中间断行
					},
				},
			},
			-- 2. LSP 配置：确保 Noice 接管 LSP 的悬浮文档
			lsp = {
				override = {
					["vim.lsp.util.convert_input_to_markdown_lines"] = true,
					["vim.lsp.util.extract_input_to_markdown_lines"] = true,
					["cmp.entry.get_documentation"] = true,
				},
				hover = { enabled = true },
				signature = { enabled = true }, -- 参数提示也启用
			},
			-- 3. 预设：开启 Noice 标志性的现代 UI
			presets = {
				bottom_search = true, -- 经典的底部搜索（如果习惯屏幕中间可以设为 false）
				command_palette = true, -- 输入命令时，命令行会浮动在屏幕上方
				long_message_to_split = true, -- 超过一定长度的消息会自动进入分屏，不再挡路
				inc_rename = false, -- 如果你没装 inc-rename.nvim 请设为 false
				lsp_doc_border = true, -- 给文档加上漂亮的边框
			},
		},
		dependencies = {
			-- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
			"MunifTanjim/nui.nvim",
			-- OPTIONAL:
			--   `nvim-notify` is only needed, if you want to use the notification view.
			--   If not available, we use `mini` as the fallback
			"rcarriga/nvim-notify",
		},
	},
	{
		"Bekaboo/dropbar.nvim",
		event = "VeryLazy",
		dependencies = {
			"nvim-telescope/telescope-fzf-native.nvim", -- 可选，用于更好的搜索性能
			"nvim-mini/mini.icons",
		},
		keys = {
			{
				"<leader>bp",
				function()
					require("dropbar.api").pick()
				end,
				desc = "Winbar Pick (Breadcrumbs)",
			},
		},
	},
	{
		"akinsho/bufferline.nvim",
		event = "VeryLazy",
		keys = {
			{ "<leader>bp", "<Cmd>BufferLinePick<CR>", desc = "Buffer Picker" },
			{ "[b", "<Cmd>BufferLineCyclePrev<CR>", desc = "Prev Buffer" },
			{ "]b", "<Cmd>BufferLineCycleNext<CR>", desc = "Next Buffer" },
		},
		opts = {
			options = {
				mode = "buffers",
				separator_style = "slant", -- 斜体样式，非常现代
				show_buffer_close_icons = true,
				show_close_icon = true,
				diagnostics = "nvim_lsp", -- 标签页上直接显示诊断图标
				always_show_bufferline = true,
				offsets = {
					{
						filetype = "oil", -- 针对你用的 oil.nvim 做偏移
						text = "File Explorer",
						text_align = "left",
						separator = true,
					},
				},
			},
		},
	},
	{
		"nvim-lualine/lualine.nvim",
		event = "VeryLazy",
		init = function()
			vim.g.lualine_laststatus = vim.o.laststatus
			if vim.g.lualine_laststatus == 3 then
				vim.o.laststatus = 0
			end
		end,
		opts = function()
			local icons = {
				diagnostics = {
					Error = " ",
					Warn = " ",
					Hint = "󰠠 ",
					Info = " ",
				},
				git = {
					added = " ",
					modified = " ",
					removed = " ",
				},
			}

			return {
				options = {
					theme = "nord",
					globalstatus = true, -- 强制全局状态栏
					disabled_filetypes = { statusline = { "dashboard", "alpha", "snacks_dashboard" } },
					component_separators = { left = "｜", right = "｜" },
					section_separators = { left = "", right = "" }, -- 圆角分隔符，比尖角更现代
				},
				sections = {
					lualine_a = { { "mode", separator = { left = "" }, right_padding = 2 } },
					lualine_b = { "branch" },
					lualine_c = {
						{
							"diagnostics",
							symbols = icons.diagnostics,
						},
						{ "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
						{ "filename", path = 1 }, -- 1 显示相对路径
					},
					lualine_x = {
						-- 显示正在运行的 LSP 名字
						{
							function()
								local msg = "No Active LSP"
								local buf_ft = vim.api.nvim_get_runtime_file("filetype", false)
								local clients = vim.lsp.get_clients({ bufnr = 0 })
								if next(clients) == nil then
									return msg
								end
								local client_names = {}
								for _, client in ipairs(clients) do
									table.insert(client_names, client.name)
								end
								return " " .. table.concat(client_names, "|")
							end,
							color = { fg = "#88C0D0", gui = "bold" },
						},
						-- 显示 Noice 的搜索计数或命令输入
						{
							function()
								return require("noice").api.status.command.get()
							end,
							cond = function()
								return package.loaded["noice"] and require("noice").api.status.command.has()
							end,
							color = { fg = "#EBCB8B" },
						},
						{ "diff", symbols = icons.git },
					},
					lualine_y = { "progress" },
					lualine_z = { { "location", separator = { right = "" }, left_padding = 2 } },
				},
			}
		end,
	},
	-- {
	-- 	"tris203/precognition.nvim",
	-- 	--event = "VeryLazy",
	-- 	opts = {
	-- 		-- startVisible = true,
	-- 		-- showBlankVirtLine = true,
	-- 		-- highlightColor = { link = "Comment" },
	-- 		-- hints = {
	-- 		--      Caret = { text = "^", prio = 2 },
	-- 		--      Dollar = { text = "$", prio = 1 },
	-- 		--      MatchingPair = { text = "%", prio = 5 },
	-- 		--      Zero = { text = "0", prio = 1 },
	-- 		--      w = { text = "w", prio = 10 },
	-- 		--      b = { text = "b", prio = 9 },
	-- 		--      e = { text = "e", prio = 8 },
	-- 		--      W = { text = "W", prio = 7 },
	-- 		--      B = { text = "B", prio = 6 },
	-- 		--      E = { text = "E", prio = 5 },
	-- 		-- },
	-- 		-- gutterHints = {
	-- 		--     G = { text = "G", prio = 10 },
	-- 		--     gg = { text = "gg", prio = 9 },
	-- 		--     PrevParagraph = { text = "{", prio = 8 },
	-- 		--     NextParagraph = { text = "}", prio = 8 },
	-- 		-- },
	-- 		-- disabled_fts = {
	-- 		--     "startify",
	-- 		-- },
	-- 	},
	-- },
	--
}
