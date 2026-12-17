return {
	"CopilotC-Nvim/CopilotChat.nvim",
	cmd = {
		"CopilotChat",
		"CopilotChatCommit",
		"CopilotChatModels",
		"CopilotChatPrompts",
		"CopilotChatToggle",
	},
	dependencies = {
		{ "nvim-lua/plenary.nvim", branch = "master" },
		"zbirenbaum/copilot.lua",
	},
	opts = {
		temperature = 0.1,
		window = {
			layout = "vertical",
			width = 0.4,
		},
	},
	keys = {
		{ "<leader>gm", "<cmd>CopilotChatCommit<cr>", desc = "Generate Commit Message" },
		{ "<leader>at", "<cmd>CopilotChatToggle<cr>", desc = "Toggle Copilot Chat" },
	},
}
