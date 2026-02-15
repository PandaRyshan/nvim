require("mason-lspconfig").setup({
    ensure_installed = {
        "terraformls",      -- Terraform
        "yamlls",           -- YAML
        "bashls",           -- Bash
        "pyright",          -- Python
        "gopls",            -- Go
        "jsonls",           -- JSON
        "lua_ls",           -- Lua (for your config)
        "dockerls",         -- Dockerfile
        "tflint",           -- Terraform linter
    },
    automatic_installation = true,
})
