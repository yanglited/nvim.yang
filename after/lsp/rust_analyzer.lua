return {
    settings = {
        ["rust-analyzer"] = {
            check = { command = "clippy" }, -- clippy lints on save, like clangd's --clang-tidy
            cargo = { allFeatures = true }, -- analyze code behind every cargo feature flag
            inlayHints = {
                closureReturnTypeHints = { enable = "with_block" },
            },
        },
    },
}
