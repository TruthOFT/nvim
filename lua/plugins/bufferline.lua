return {
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    event = "VeryLazy",
    opts = {
      options = {
        mode = "buffers",
        numbers = "none",

        close_command = "bdelete! %d",
        right_mouse_command = "bdelete! %d",
        left_mouse_command = "buffer %d",

        diagnostics = "nvim_lsp",
        diagnostics_indicator = function(count, level)
          -- 你也可以改成别的符号
          local icon = (level:match("error") and " " or " ")
          return icon .. count
        end,

        separator_style = "slant", -- "thin" | "slant" | "padded_slant" 等
        show_buffer_close_icons = true,
        show_close_icon = true,
        always_show_bufferline = true,

        offsets = {
          -- 如果你用 nvim-tree
          { filetype = "NvimTree", text = "File Explorer", text_align = "left", separator = true },
          -- 如果你用 neo-tree
          { filetype = "neo-tree", text = "File Explorer", text_align = "left", separator = true },
        },
      },
    },

    keys = {
      { "<S-h>",      "<cmd>BufferLineCyclePrev<cr>",    desc = "Prev buffer" },
      { "<S-l>",      "<cmd>BufferLineCycleNext<cr>",    desc = "Next buffer" },

      { "<leader>bp", "<cmd>BufferLineTogglePin<cr>",    desc = "Pin buffer" },
      { "<leader>bd", "<cmd>bdelete<cr>",                desc = "Delete buffer" },
      { "<leader>bo", "<cmd>BufferLineCloseOthers<cr>",  desc = "Close others" },

      -- ✅ <leader>b + 数字 跳转
      { "<leader>b1", "<cmd>BufferLineGoToBuffer 1<cr>", desc = "Go to buffer 1" },
      { "<leader>b2", "<cmd>BufferLineGoToBuffer 2<cr>", desc = "Go to buffer 2" },
      { "<leader>b3", "<cmd>BufferLineGoToBuffer 3<cr>", desc = "Go to buffer 3" },
      { "<leader>b4", "<cmd>BufferLineGoToBuffer 4<cr>", desc = "Go to buffer 4" },
      { "<leader>b5", "<cmd>BufferLineGoToBuffer 5<cr>", desc = "Go to buffer 5" },
      { "<leader>b6", "<cmd>BufferLineGoToBuffer 6<cr>", desc = "Go to buffer 6" },
      { "<leader>b7", "<cmd>BufferLineGoToBuffer 7<cr>", desc = "Go to buffer 7" },
      { "<leader>b8", "<cmd>BufferLineGoToBuffer 8<cr>", desc = "Go to buffer 8" },
      { "<leader>b9", "<cmd>BufferLineGoToBuffer 9<cr>", desc = "Go to buffer 9" },
    }
  },
}
