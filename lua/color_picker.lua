local web_filetypes = {
	"css",
	"html",
	"javascript",
	"javascriptreact",
	"less",
	"sass",
	"scss",
	"typescript",
	"typescriptreact",
}

return {
	"uga-rosa/ccc.nvim",
	ft = web_filetypes,
	cmd = {
		"CccPick",
		"CccConvert",
		"CccHighlighterEnable",
		"CccHighlighterDisable",
		"CccHighlighterToggle",
	},
	keys = {
		{ "<leader>cp", "<cmd>CccPick<CR>", desc = "Pick Color" },
	},
	config = function()
		require("ccc").setup({
			highlight_mode = "virtual",
			virtual_symbol = "● ",
			virtual_pos = "inline-left",
			recognize = {
				input = true,
				output = true,
			},
			highlighter = {
				auto_enable = true,
				filetypes = web_filetypes,
				-- Tailwind's LSP color ranges can stack virtual swatches.
				-- Keep LSP picking enabled above, but highlight CSS literals only.
				lsp = false,
			},
		})

		-- FileType lazy-loading happens after BufEnter, so enable the first
		-- web buffer explicitly. Later buffers are handled by auto_enable.
		if vim.tbl_contains(web_filetypes, vim.bo.filetype) then
			vim.cmd("CccHighlighterEnable")
		end
	end,
}
