vim.pack.add({
	{ src = "https://github.com/MagicDuck/grug-far.nvim" },
})

vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
	group = vim.api.nvim_create_augroup("SetupGrepSearch", { clear = true }),
	once = true,
	callback = function()
		require("grug-far").setup({
			headerMaxWidth = 80,
		})

		vim.keymap.set({ "n", "x" }, "<leader>sr", function()
			local path = vim.api.nvim_buf_get_name(0)
			if vim.bo.buftype ~= "" or path == "" then
				vim.notify("No current file to search", vim.log.levels.WARN)
				return
			end

			require("grug-far").open({
				transient = true,
				prefills = { paths = vim.fn.escape(path, " ") },
			})
		end, { desc = "Search and Replace in Current File" })

		vim.keymap.set({ "n", "x" }, "<leader>sR", function()
			require("grug-far").open({ transient = true })
		end, { desc = "Search and Replace in All Files" })
	end,
})
