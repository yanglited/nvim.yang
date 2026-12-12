-- Split navigation with C-h,j,k,l that continues into zellij panes.
-- Zellij side: vim-zellij-navigator binds in ~/.config/zellij/config.kdl.
-- Inside tmux, vim-tmux-navigator owns these keys instead.
local function move_cursor(direction)
    return function()
        require("smart-splits")["move_cursor_" .. direction]()
    end
end

return {
    "smart-splits-nvim/smart-splits.nvim",
    version = "^3.0.0",
    lazy = false,
    cond = function()
        return vim.env.TMUX == nil
    end,
    dependencies = {
        {
            "smart-splits-nvim/backend-zellij-lua",
            main = "smart-splits-backend-zellij-lua",
            opts = {
                move_cursor = { pane_or_tab = true },
            },
        },
    },
    opts = {
        mux = { backend = "smart-splits-backend-zellij-lua" },
        move = { at_edge = "stop" },
    },
    keys = {
        { "<C-h>", move_cursor("left"), desc = "Focus split or pane left" },
        { "<C-j>", move_cursor("down"), desc = "Focus split or pane down" },
        { "<C-k>", move_cursor("up"), desc = "Focus split or pane up" },
        { "<C-l>", move_cursor("right"), desc = "Focus split or pane right" },
    },
}
