return {
    cmd = {
        "clangd",
        "--background-index",          -- index the whole project, not just open files
        "--clang-tidy",                -- inline clang-tidy diagnostics
        "--header-insertion=never",    -- don't auto-add #includes on completion
        "--completion-style=detailed", -- show full signatures in the completion menu
        "--function-arg-placeholders=1", -- expand params as snippet placeholders
    },
}
