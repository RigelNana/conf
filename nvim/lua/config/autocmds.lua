vim.api.nvim_create_autocmd({ "BufReadPost", "BufEnter" }, {
	group = vim.api.nvim_create_augroup("FixFiletypeDetection", { clear = true }),
	callback = function(args)
		if vim.bo[args.buf].filetype == "" then
			local path = vim.api.nvim_buf_get_name(args.buf)
			local ft = vim.filetype.match({ filename = path })
			if ft then
				vim.bo[args.buf].filetype = ft
			end
		end
	end,
})
