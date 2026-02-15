-- Mason LSP 配置
return {
    {
        "williamboman/mason.nvim",
        config = function()
            require("mason").setup()
        end,
    },
    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = {
            "williamboman/mason.nvim",
            "neovim/nvim-lspconfig",
        },
        config = function()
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
            
            -- 可选：设置自动安装后的处理
            -- 不需要额外处理，因为我们用 vim.lsp.enable
        end,
    }
}
