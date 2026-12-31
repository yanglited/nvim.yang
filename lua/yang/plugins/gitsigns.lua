return {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    -- config = true,
    config = function()
        local gitsigns = require("gitsigns")
        gitsigns.setup()
        local wk = require("which-key")
        wk.add({
            { "<leader>G", group = "Gitsigns..." },
            { "<leader>Gb", ":Gitsigns blame_line<cr>", desc = "Blame line" },
            { "<leader>Gd", ":Gitsigns diffthis<cr>", desc = "Diff this" },
            { "<leader>Gn", ":Gitsigns nav_hunk next<cr>", desc = "Next hunk" },
            { "<leader>Gp", ":Gitsigns nav_hunk prev<cr>", desc = "Prev hunk" },
            { "<leader>Gr", ":Gitsigns refresh<cr>", desc = "Refresh" },
            { "<leader>Gs", ":Gitsigns stage_hunk<cr>", desc = "Stage/unstage hunk", mode = { "n", "v" } },
            { "<leader>Gi", ":Gitsigns preview_hunk_inline<cr>", desc = "Preview hunk inline" },
            { "<leader>Gx", ":Gitsigns reset_hunk<cr>", desc = "Discard hunk", mode = { "n", "v" } },
            { "<leader>GB", ":Gitsigns blame<cr>", desc = "Blame file" },
            { "<leader>Gq", ":Gitsigns setqflist all<cr>", desc = "List all changes in repo" },
            { "ih", ":<C-U>Gitsigns select_hunk<cr>", desc = "Git hunk", mode = { "o", "x" } },
        })
    end,
}
