require("neo-tree").setup({
    close_if_last_window = true,
    window = {
        position = "left",
        width = 30,
    },
    filesystem = {
        filtered_items = {
            visible = true,
            hide_dotfiles = false,
            hide_gitignored = false,
        },
        follow_current_file = true,
    },
    default_component_configs = {
        indent = {
            indent_size = 2,
            padding = 1,
        },
    },
})

-- 快捷键
vim.keymap.set("n", "<leader>e", ":Neotree toggle<CR>", { noremap = true, silent = true })
