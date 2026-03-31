return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = function()
      require("nvim-treesitter").update()
    end,
    config = function()
      local treesitter = require("nvim-treesitter")
      local parsers = require("nvim-treesitter.parsers")
      local languages = {
        "bash",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "python",
        "query",
        "regex",
        "toml",
        "vim",
        "vimdoc",
        "yaml",
      }

      -- Telescope still calls the older nvim-treesitter parser helper.
      -- Neovim 0.11 exposes the replacement under vim.treesitter.language.
      if not parsers.ft_to_lang and vim.treesitter.language.get_lang then
        parsers.ft_to_lang = vim.treesitter.language.get_lang
      end

      treesitter.setup({
        ensure_installed = {
          unpack(languages),
        },
        auto_install = true,
        highlight = {
          enable = true,
          additional_vim_regex_highlighting = { "markdown" },
        },
        indent = {
          enable = true,
        },
      })
    end,
  },
}
