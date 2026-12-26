return {
  "sindrets/diffview.nvim",
  keys = {
    {
      "<leader>xx",
      function()
        if next(require("diffview.lib").views) == nil then
          vim.cmd("DiffviewOpen")
        else
          vim.cmd("DiffviewClose")
        end
      end,
     desc = "diffview toggle",
    },
    { "<leader>xo", "<cmd>DiffviewOpen<cr>", desc = "diffview open" },
    { "<leader>xc", "<cmd>DiffviewClose<cr>", desc = "diffview close" },
    { "<leader>xh", "<cmd>DiffviewFileHistory<cr>", desc = "diffview file history" },
    { "<leader>xH", "<cmd>DiffviewFileHistory %<cr>", desc = "diffview current file history" },
  },
}
