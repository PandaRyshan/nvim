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

}
