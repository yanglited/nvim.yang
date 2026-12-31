-- AI agents (Claude Code, Gemini CLI, ...) in plain Neovim buffers via the
-- Agent Client Protocol. Requires `claude-agent-acp` on PATH:
--   npm install -g --prefix ~/.local @agentclientprotocol/claude-agent-acp

-- Plugin defaults shadow core Vim keys (gx, q, {, }, gc, gf, gd); move those
-- under <leader>a so normal motions keep working inside agent buffers.
local chat_keymaps = {
	options = { modes = { n = "<leader>a?" } }, -- frees `?` for backward search
	stop = { modes = { n = "<C-c>", i = "<C-c>" } },
	close = false, -- default binds <C-c>; replaced by close_chat below
	close_chat = {
		modes = { n = "<leader>aq" },
		callback = "keymaps.close",
		description = "Close the chat buffer",
	},
	clear = { modes = { n = "<leader>ax" } },
	codeblock = { modes = { n = "<leader>ac" } },
	fold_code = { modes = { n = "<leader>af" } },
	debug = { modes = { n = "<leader>ad" } },
	next_chat = { modes = { n = "<leader>a]" } },
	previous_chat = { modes = { n = "<leader>a[" } },
}

local diff_keymaps = {
	next_hunk = { modes = { n = "<leader>a]" } },
	previous_hunk = { modes = { n = "<leader>a[" } },
}

-- Same data as the action palette's "Open chats ..." entry, minus the palette.
-- Relies on an internal module; revisit if a plugin update breaks it.
local function pick_open_chat()
	local chats = require("codecompanion.interactions.shared.registry").list()
	if #chats == 0 then
		vim.notify("No open agent chats", vim.log.levels.INFO)
		return
	end
	vim.ui.select(chats, {
		prompt = "Select a chat",
		format_item = function(chat)
			return chat.description or chat.name
		end,
	}, function(chat)
		if chat then
			chat.open()
		end
	end)
end

-- Learning workflow: write `// Q: ...` comments, then have them answered in place.
local ANSWER_QUESTIONS_PROMPT = "Answer every unanswered 'Q:' comment with an 'A:' comment"
	.. " directly below it, in this file's comment syntax. Be concise. Do not change any code."

return {
	"olimorris/codecompanion.nvim",
	version = "^20.0.0",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-treesitter/nvim-treesitter",
	},
	cmd = { "CodeCompanion", "CodeCompanionChat", "CodeCompanionActions" },
	keys = {
		{ "<leader>aa", "<cmd>CodeCompanionChat Toggle<cr>", mode = { "n", "v" }, desc = "Toggle agent chat" },
		{ "<leader>an", "<cmd>CodeCompanionChat<cr>", desc = "New agent chat" },
		{ "<leader>al", pick_open_chat, desc = "List open agent chats" },
		{ "<leader>ap","<cmd>CodeCompanionActions<cr>", mode = { "n", "v" }, desc = "Agent action palette" },
		{ "<leader>as", "<cmd>CodeCompanionChat Add<cr>", mode = "v", desc = "Send selection to agent chat" },
		-- `:` rather than <cmd> so a visual selection passes its range.
		{ "<leader>ai", ":CodeCompanion<cr>", mode = { "n", "v" }, desc = "Ask agent inline (edits buffer)" },
		{ "<leader>aQ", ":CodeCompanion " .. ANSWER_QUESTIONS_PROMPT .. "<cr>", desc = "Answer // Q: comments in buffer" },
	},
	opts = {
		interactions = {
			chat = { adapter = "claude_code", keymaps = chat_keymaps },
			inline = { adapter = "claude_code" },
			shared = { keymaps = diff_keymaps },
		},
	},
}
