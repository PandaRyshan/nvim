-- Shell 脚本增强
return {
  -- Shell 语法检查
  {
    "sheerun/vim-polyglot",
    ft = { "sh", "bash", "zsh" },
    init = function()
      vim.g.polyglot_disabled = { "markdown", "yaml" }  -- 避免冲突
    end,
  },

  -- 运行 Shell 脚本
  {
    "akinsho/toggleterm.nvim",  -- 我们已经有了，这里是补充配置
    ft = { "sh", "bash" },
    keys = {
      { "<leader>rr", ":ToggleTermSendCurrentLine<CR>", desc = "运行当前行", mode = { "n", "i" } },
      { "<leader>rf", ":ToggleTermSendVisualSelection<CR>", desc = "运行选中区域", mode = "v" },
    },
  }
}
