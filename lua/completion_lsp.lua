-- Fast completion with native snippets and friendly-snippets
return {
	{
		"saghen/blink.cmp",
		version = "1.*",
		event = "InsertEnter",
		dependencies = { "rafamadriz/friendly-snippets" },
		opts = {
			keymap = {
				preset = "none",
				["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
				["<C-e>"] = { "hide", "fallback" },
				["<CR>"] = { "select_and_accept", "fallback" },
				["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
				["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
				["<C-b>"] = { "scroll_documentation_up", "fallback" },
				["<C-f>"] = { "scroll_documentation_down", "fallback" },
				["<C-k>"] = { "show_signature", "hide_signature", "fallback" },
			},
			appearance = {
				nerd_font_variant = "mono",
				kind_icons = {
					Text = "󰉿", Method = "󰆧", Function = "󰊕", Constructor = "",
					Field = "󰜢", Variable = "󰀫", Class = "󰠱", Interface = "",
					Module = "", Property = "󰜢", Unit = "󰑭", Value = "󰎠",
					Enum = "", Keyword = "󰌋", Snippet = "", Color = "󰏘",
					File = "󰈙", Reference = "󰈇", Folder = "󰉋", EnumMember = "",
					Constant = "󰏿", Struct = "󰙅", Event = "", Operator = "󰆕",
					TypeParameter = "󰊄",
				},
			},
			completion = {
				list = { selection = { preselect = true, auto_insert = false } },
				menu = {
					border = "rounded",
					min_width = 18,
					max_height = 12,
					draw = {
						padding = { 0, 1 },
						columns = {
							{ "kind_icon", gap = 1 },
							{ "label", "label_description", gap = 1 },
						},
						components = {
							label = { width = { fill = false, max = 30 } },
							label_description = { width = { max = 24 } },
						},
					},
				},
				documentation = {
					auto_show = true,
					auto_show_delay_ms = 250,
					window = { border = "rounded" },
				},
				ghost_text = { enabled = true },
			},
			signature = { enabled = true, window = { border = "rounded" } },
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
				providers = {
					lsp = { name = "LSP" },
					snippets = { name = "Snippet" },
					path = { name = "Path" },
					buffer = { name = "Buffer" },
				},
			},
			fuzzy = { implementation = "prefer_rust_with_warning" },
		},
	},
}
