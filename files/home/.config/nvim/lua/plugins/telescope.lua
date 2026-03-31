return {
  {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    config = function()
      local telescope = require("telescope")
      local builtin = require("telescope.builtin")

      telescope.setup({
        defaults = {
          sorting_strategy = "ascending",
          preview = {
            -- Newer nvim-treesitter removed the legacy configs API that
            -- Telescope's previewer still calls for treesitter highlighting.
            treesitter = false,
          },
          layout_config = {
            horizontal = {
              prompt_position = "top",
            },
          },
        },
      })

      vim.keymap.set("n", "<leader>pf", builtin.find_files, { desc = "Find files" })
      vim.keymap.set("n", "<C-p>", builtin.git_files, { desc = "Git files" })
      vim.keymap.set("n", "<leader>ps", builtin.live_grep, { desc = "Live grep" })
      vim.keymap.set("n", "<leader>pws", function()
        builtin.grep_string({ search = vim.fn.expand("<cword>") })
      end, { desc = "Search current word" })
      vim.keymap.set("n", "<leader>pWs", function()
        builtin.grep_string({ search = vim.fn.expand("<cWORD>") })
      end, { desc = "Search current WORD" })
      vim.keymap.set("n", "<leader>vh", builtin.help_tags, { desc = "Help tags" })
      vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Buffers" })
      vim.keymap.set("n", "<leader>fr", builtin.oldfiles, { desc = "Recent files" })
    end,
  },
}
