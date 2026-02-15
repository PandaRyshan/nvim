local builtin = require("telescope.builtin")

require("telescope").setup({
    defaults = {
        file_ignore_patterns = { "node_modules", ".git", "vendor", "dist" },
    },
})

-- 快捷键
vim.keymap.set("n", "<leader>ff", builtin.find_files, {})
vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})
vim.keymap.set("n", "<leader>fb", builtin.buffers, {})
vim.keymap.set("n", "<leader>fh", builtin.help_tags, {})
vim.keymap.set("n", "<leader>fr", builtin.oldfiles, {})
vim.keymap.set("n", "<leader>fs", builtin.grep_string, {})  -- 搜索当前光标下的词
