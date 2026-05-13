return {
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPost", "BufNewFile" },
		config = function()
			-- 1. 定义需要启用的服务列表
			local servers = {
				"lua_ls",
				"clangd",
				"rust_analyzer",
				"gopls",
				"pyrefly", -- Meta 强推的新一代 Python LSP
				"ruff", -- 极其快速的 Linter/Formatter
			}

			-- 2. 个性化配置服务 (针对 Neovim 0.11+ 的原生写法)

			-- [Python] Pyrefly: 负责类型检查、定义跳转和补全
			vim.lsp.config("pyrefly", {
				cmd = { "pyrefly", "lsp" },
				root_markers = { "pyproject.toml", "setup.py", "pyrefly.toml", ".git" },
				settings = {
					-- 这里可以根据 pyrefly 的文档添加特定配置
				},
			})

			-- [Python] Ruff: 负责代码风格检查和快速修复
			vim.lsp.config("ruff", {
				init_options = {
					settings = {
						args = {}, -- 可以在此传入 ruff 的命令行参数
					},
				},
			})

			vim.lsp.config("serve_d", {
				settings = {
					d = {
						enableIndex = true,
					},
				},
			})
			vim.lsp.enable("serve_d")

			-- [Lua]
			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						diagnostics = { globals = { "vim" } },
						completion = { callSnippet = "Replace" },
					},
				},
			})

			-- [Rust]
			vim.lsp.config("rust_analyzer", {
				settings = {
					["rust-analyzer"] = {
						checkOnSave = { command = "clippy" },
						procMacro = { enable = true },
					},
				},
			})

			-- [Go]
			vim.lsp.config("gopls", {
				settings = {
					gopls = {
						analyses = { unusedparams = true },
						staticcheck = true,
					},
				},
			})
			vim.lsp.config["zls"] = {
				cmd = { "zls" },
				filetypes = { "zig", "zir" },
				root_markers = { "build.zig" },
				settings = {
					zls = {
						zig_exe_path = "zig",
					},
				},
			}
			vim.lsp.enable("zls")

			-- [C/C++]
			vim.lsp.config("clangd", {
				-- clangd 通常默认配置就很强，无需过多改动
			})
			local icons = {
				Error = " ",
				Warn = " ",
				Hint = "󰠠 ",
				Info = " ",
			}

			vim.diagnostic.config({
				signs = {
					text = {
						[vim.diagnostic.severity.ERROR] = icons.Error,
						[vim.diagnostic.severity.WARN] = icons.Warn,
						[vim.diagnostic.severity.HINT] = icons.Hint,
						[vim.diagnostic.severity.INFO] = icons.Info,
					},
				},
				update_in_insert = false,
				virtual_text = false,
				severity_sort = true,
			})

			for _, server in ipairs(servers) do
				vim.lsp.enable(server)
			end
		end,
	},
	{
		"folke/lazydev.nvim",
		ft = "lua", -- only load on lua files
		opts = {
			library = {
				-- See the configuration section for more details
				-- Load luvit types when the `vim.uv` word is found
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
	},
	{
		"saghen/blink.cmp",
		-- optional: provides snippets for the snippet source
		dependencies = { "rafamadriz/friendly-snippets", "Kaiser-Yang/blink-cmp-avante" },

		-- use a release tag to download pre-built binaries
		version = "1.*",
		-- AND/OR build from source, requires nightly: https://rust-lang.github.io/rustup/concepts/channels.html#working-with-nightly-rust
		-- build = 'cargo build --release',
		-- If you use nix, you can build from source using latest nightly rust with:
		-- build = 'nix run .#build-plugin',

		---@module 'blink.cmp'
		---@type blink.cmp.Config
		opts = {
			-- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
			-- 'super-tab' for mappings similar to vscode (tab to accept)
			-- 'enter' for enter to accept
			-- 'none' for no mappings
			--
			-- All presets have the following mappings:
			-- C-space: Open menu or open docs if already open
			-- C-n/C-p or Up/Down: Select next/previous item
			-- C-e: Hide menu
			-- C-k: Toggle signature help (if signature.enabled = true)
			--
			-- See :h blink-cmp-config-keymap for defining your own keymap
			keymap = { preset = "super-tab" },

			appearance = {
				-- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
				-- Adjusts spacing to ensure icons are aligned
				nerd_font_variant = "mono",
			},

			-- (Default) Only show the documentation popup when manually triggered
			completion = { documentation = { auto_show = false } },

			-- Default list of enabled providers defined so that you can extend it
			-- elsewhere in your config, without redefining it, due to `opts_extend`
			sources = {
				default = { "avante", "lazydev", "lsp", "path", "snippets", "buffer" },
				providers = {
					avante = {
						module = "blink-cmp-avante",
						name = "Avante",
						opts = {
							-- options for blink-cmp-avante
						},
					},
					lazydev = {
						name = "LazyDev",
						module = "lazydev.integrations.blink",
						score_offset = 100,
					},
				},
			},

			-- (Default) Rust fuzzy matcher for typo resistance and significantly better performance
			-- You may use a lua implementation instead by using `implementation = "lua"` or fallback to the lua implementation,
			-- when the Rust fuzzy matcher is not available, by using `implementation = "prefer_rust"`
			--
			-- See the fuzzy documentation for more information
			fuzzy = { implementation = "prefer_rust_with_warning" },
		},
		opts_extend = { "sources.default" },
	},
}
