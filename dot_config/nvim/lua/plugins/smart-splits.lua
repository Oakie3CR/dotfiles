return {
  {
    "smart-splits-nvim/smart-splits.nvim",
    version = "^3.0.0",
    dependencies = {
      { "smart-splits-nvim/backend-zellij-lua", main = "smart-splits-backend-zellij-lua" },
    },
    opts = {
      mux = { backend = "smart-splits-backend-zellij-lua" },
    },
    keys = {
      -- move between splits
      {
        "<C-h>",
        mode = { "n", "v" },
        function()
          require("smart-splits").move_cursor_left()
        end,
      },
      {
        "<C-j>",
        mode = { "n", "v" },
        function()
          require("smart-splits").move_cursor_down()
        end,
      },
      {
        "<C-k>",
        mode = { "n", "v" },
        function()
          require("smart-splits").move_cursor_up()
        end,
      },
      {
        "<C-l>",
        mode = { "n", "v" },
        function()
          require("smart-splits").move_cursor_right()
        end,
      },
      -- resize splits
      {
        "<A-h>",
        mode = { "n", "v" },
        function()
          require("smart-splits").resize_left()
        end,
      },
      {
        "<A-j>",
        mode = { "n", "v" },
        function()
          require("smart-splits").resize_down()
        end,
      },
      {
        "<A-k>",
        mode = { "n", "v" },
        function()
          require("smart-splits").resize_up()
        end,
      },
      {
        "<A-l>",
        mode = { "n", "v" },
        function()
          require("smart-splits").resize_right()
        end,
      },
    },
  },
}
