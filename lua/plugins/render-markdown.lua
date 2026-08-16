return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown", "Avante" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "echasnovski/mini.nvim",
    },
    opts = {},

    keys = {
      {
        "<leader>um",
        "<cmd>RenderMarkdown toggle<CR>",
        desc = "Toggle Markdown",
      },
    },
  },
}
