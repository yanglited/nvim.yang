return {
	"stevearc/oil.nvim",
	---@module 'oil'
	---@type oil.SetupOpts
	opts = {
		default_file_explorer = true, -- takes over netrw, e.g. `nvim .`
		win_options = { signcolumn = "yes:2" }, -- room for oil-git-status (index + worktree)
		keymaps = { -- leave these to vim-tmux-navigator
			["<C-h>"] = false,
			["<C-l>"] = false,
		},
	},
	dependencies = {
		{ "nvim-mini/mini.icons", opts = {} },
		"refractalize/oil-git-status.nvim", -- setup() below; needs oil.setup() to have run
	},
	-- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
	lazy = false,
	config = function(_, opts)
		require("oil").setup(opts)
		require("oil-git-status").setup()
		require("which-key").add({
			{ "<leader>e", group = "File explorer" },
			{ "<leader>ec", function() require("oil").close() end, desc = "Close oil" },
			{ "<leader>ee", "<cmd>Oil<cr>", desc = "Open parent dir (cursor on current file)" },
			{ "<leader>et", function() require("oil").toggle_float() end, desc = "Toggle floating explorer" },
			{ "<leader>o", "<cmd>Oil<cr>", desc = "Open Oil" },
		})
	end,
}
