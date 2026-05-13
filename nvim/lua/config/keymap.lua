local map = vim.keymap.set

-- 快速保存与退出
map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save" })
map("n", "<leader>q", "<cmd>confirm q<cr>", { desc = "Quit" })

-- 视觉模式下缩进不退出选中 (神技)
map("v", "<", "<gv")
map("n", "<", "<<") -- ???
map("v", ">", ">gv")
map("n", ">", ">>")

-- 搜索后按 Esc 清除高亮
map({ "i", "n" }, "<esc>", "<cmd>noh<cr><esc>", { desc = "Escape and Clear hlsearch" })

--
-- 窗口跳转 (Ctrl + hjkl)
map("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to Upper Window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window" })
map("n", "-", "<CMD>Oil<CR>", { desc = "Open Parent Directory" })
map("n", "<leader>e", "<cmd>lua Snacks.explorer()<cr>", { desc = "File Explorer" })

map("n", "<leader>ff", function()
	Snacks.picker.files()
end, { desc = "Find Files" })
-- 全局搜索文本 (Grep)
map("n", "<leader>fw", function()
	Snacks.picker.grep()
end, { desc = "Grep Text" })
-- 最近文件
map("n", "<leader>fr", function()
	Snacks.picker.recent()
end, { desc = "Recent Files" })
-- 查找当前文件的符号 (函数、变量)
map("n", "<leader>fs", function()
	Snacks.picker.lsp_symbols()
end, { desc = "LSP Symbols" })
-- 诊断跳转
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Prev Diagnostic" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next Diagnostic" })

-- 悬浮窗显示诊断详情
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })

-- 配合 Snacks.picker 查看引用和定义
map("n", "gd", function()
	Snacks.picker.lsp_definitions()
end, { desc = "Goto Definition" })
map("n", "gr", function()
	Snacks.picker.lsp_references()
end, { desc = "References", nowait = true })
map("n", "gi", function()
	Snacks.picker.lsp_implementations()
end, { desc = "Goto Implementation" })

-- 重命名 (使用你刚选的 Snacks 或 Inc-Rename)
map("n", "<leader>rn", function()
	return ":IncRename " .. vim.fn.expand("<cword>")
end, { expr = true, desc = "Rename" })

-- 代码操作 (Code Action)
map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Action" })
-- Avante AI
-- <leader>aa 开启聊天, <leader>ae 编辑代码 (Avante 自带映射)

-- Snacks Terminal (浮窗终端)
map("n", "<leader>fT", function()
	Snacks.terminal.toggle()
end, { desc = "Toggle Terminal" })
map("t", "<C-/>", "<cmd>close<cr>", { desc = "Hide Terminal" })

-- Snacks Scratch Buffer (快速记事本)
map("n", "<leader>sn", function()
	Snacks.scratch()
end, { desc = "Toggle Scratch Buffer" })
-- 插入模式下 jk 退出到 Normal 模式
map("i", "jk", "<Esc>", { desc = "Exit Insert Mode" })

-- 顺便建议也加一个，防止有时候手快按成 kj
map("i", "kj", "<Esc>", { desc = "Exit Insert Mode" })

map("n", "<leader>cd", function()
  vim.diagnostic.open_float({
    scope = "line",
    border = "rounded",
    focusable = false,
    -- 告诉 noice 使用 hover 视图，这样就能自动换行了
    source = "always", 
  })
end, { desc = "Line Diagnostics" })
map({ "n", "v" }, "<C-_>", "gc", { remap = true, desc = "Toggle Comment" })
map({ "n", "v" }, "<C-/>", "gc", { remap = true, desc = "Toggle Comment" })

-- 3. 快速在下方/上方插入注释行
map("n", "gco", "o<esc>Vcx<esc><cmd>lua require('ts-comments').comment()<cr>a ", { desc = "Comment Below" })
map("n", "gcO", "O<esc>Vcx<esc><cmd>lua require('ts-comments').comment()<cr>a ", { desc = "Comment Above" })

-- 4. 行尾注释 (A 代表 Append)
map("n", "gcA", "A <esc>Vcx<esc><cmd>lua require('ts-comments').comment()<cr>a ", { desc = "Comment at end of line" })
map('n', 'K', function()
    vim.lsp.buf.hover()
end)
