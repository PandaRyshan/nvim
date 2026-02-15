require("nvim-treesitter.configs").setup({
    ensure_installed = {
        "lua", "vim", "vimdoc",
        "bash", "python", "go",
        "yaml", "json", "toml",
        "dockerfile", "hcl", "terraform",
        "regex", "markdown",
    },
    auto_install = true,
    highlight = {
        enable = true,
        additional_vim_regex_highlighting = false,
    },
    indent = { enable = true },
})
