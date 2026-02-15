-- YAML 增强配置
return {
  -- 自动检测 Kubernetes CRD schema [citation:7]
  {
    "cwrau/yaml-schema-detect.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    opts = {
      keymap = {
        refresh = "<leader>yr",  -- 刷新 schema
        info = "<leader>yi",     -- 查看当前 schema
      },
    },
    ft = { "yaml", "yml" },
  },

  -- YAML 专用工具（可选）[citation:1]
  {
    "cuducos/yaml.nvim",
    ft = { "yaml", "yml" },
    config = function()
      require("yaml").setup()
    end
  }
}
