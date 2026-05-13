return {
	{
		"yetone/avante.nvim",
		-- if you want to build from source then do `make BUILD_FROM_SOURCE=true`
		-- ⚠️ must add this setting! ! !
		build = vim.fn.has("win32") ~= 0
				and "powershell -ExecutionPolicy Bypass -File Build.ps1 -BuildFromSource false"
			or "make",
		event = "VeryLazy",
		version = false, -- Never set this value to "*"! Never!
		---@module 'avante'
		---@type avante.Config
		opts = {
			-- add any opts here
			-- this file can contain specific instructions for your project
			instructions_file = "avante.md",
			input = {
				provider = "snacks",
				provider_opts = {
					title = " 󰚩  Avante AI ",
					icon = "󰭻 ",
				},
			},
			-- for example
			provider = "openai",

			behaviour = {
				auto_apply_diff_after_generation = false,
				minimize_diff = true,
				confirmation_ui_style = "inline_buttons",
				auto_approve_tool_permissions = false,
				acp_follow_agent_locations = true,
				auto_suggestions = false,
			},
			suggestion = {
				debounce = 600, -- 延迟 600ms 触发，防止打字太快导致疯狂请求 API 浪费钱
				throttle = 600, -- 节流
			},
			highlights = {
				---@type AvanteConflictHighlights
				diff = {
					current = "DiffText",
					incoming = "DiffAdd",
				},
			},
			mappings = {
				suggestion = {
					accept = "<M-l>", -- Alt + l 采纳补全
					next = "<M-]>", -- Alt + ] 下一个建议
					prev = "<M-[>", -- Alt + [ 上一个建议
					dismiss = "<C-]>", -- Ctrl + ] 取消补全
				},
			},
			providers = {

				openai = {
					endpoint = "http://127.0.0.1:8045/v1",
					model = "claude-opus-4.5-thinking",
					timeout = 30000, -- Timeout in milliseconds
					extra_request_body = {
						temperature = 0.75,
						max_tokens = 20480,
					},
				},
				gemini = {
					endpoint = "http://127.0.0.1:8045",
					model = "gemini-3-flash",
					timeout = 30000, -- Timeout in milliseconds
					extra_request_body = {
						temperature = 0.75,
						max_tokens = 32768,
					},
				},
			},
		},
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			--- The below dependencies are optional,
			"nvim-mini/mini.pick", -- for file_selector provider mini.pick
			"nvim-telescope/telescope.nvim", -- for file_selector provider telescope
			"saghen/blink.cmp", -- autocompletion for avante commands and mentions
			"ibhagwan/fzf-lua", -- for file_selector provider fzf
			"folke/noice.nvim", -- for input provider dressing
			"folke/snacks.nvim", -- for input provider snacks
			"echasnovski/mini.icons", -- or echasnovski/mini.icons
			"zbirenbaum/copilot.lua", -- for providers='copilot'
			{
				-- support for image pasting
				"HakonHarnes/img-clip.nvim",
				event = "VeryLazy",
				opts = {
					-- recommended settings
					default = {
						embed_image_as_base64 = false,
						prompt_for_file_name = false,
						drag_and_drop = {
							insert_mode = true,
						},
						-- required for Windows users
						use_absolute_path = true,
					},
				},
			},
			{
				-- Make sure to set this up properly if you have lazy=true
				"MeanderingProgrammer/render-markdown.nvim",
				opts = {
					file_types = { "markdown", "Avante" },
				},
				ft = { "markdown", "Avante" },
			},
		},
	},
	{

		"zbirenbaum/copilot.lua",
		cmd = "Copilot",
		event = "InsertEnter", -- 进入插入模式时加载，节省启动时间
		config = function()
			require("copilot").setup({
				suggestion = {
					enabled = true, -- 必须为 true
					auto_trigger = true, -- 自动触发补全
					debounce = 75,
					keymap = {
						accept = "<Tab>", -- 这里设置 Copilot 的采纳快捷键
						accept_word = false,
						accept_line = false,
						next = "<M-]>",
						prev = "<M-[>",
						dismiss = "<C-]>",
					},
				},
				panel = { enabled = false }, -- 如果不需要面板可以关闭
			})
		end,
	},
}
