return {
	"coder/claudecode.nvim",
	dependencies = { "folke/snacks.nvim" },
	cmd = {
		"ClaudeCode",
		"ClaudeCodeFocus",
		"ClaudeCodeOpen",
		"ClaudeCodeClose",
		"ClaudeCodeSend",
		"ClaudeCodeAdd",
		"ClaudeCodeStatus",
		"ClaudeCodeSelectModel",
		"ClaudeCodeTreeAdd",
		"ClaudeCodeDiffAccept",
		"ClaudeCodeDiffDeny",
	},
	opts = {
		terminal_cmd = "claude",
		terminal = {
			split_side = "right",
			split_width_percentage = 0.42,
			provider = "snacks",
		},
	},
	keys = {
		{ "<leader>cc", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus or hide Claude Code" },
		{ "<leader>cA", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current file to Claude Code" },
		{ "<leader>cr", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude Code session" },
		{ "<leader>cf", "<cmd>ClaudeCode --continue<cr>", desc = "Continue last Claude Code session" },
		{ "<leader>cs", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send selection to Claude Code" },
		{ "<leader>ca", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept Claude Code diff" },
		{ "<leader>cd", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny Claude Code diff" },
	},
}
