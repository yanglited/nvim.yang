return {
    {
        "christoomey/vim-tmux-navigator", -- vim and tmux navigation C-h,j,k,l navigations
        cond = function()
            return vim.env.TMUX ~= nil
        end,
    },
}
