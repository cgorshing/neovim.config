return {
  "nvim-neotest/neotest",
  dependencies = {
    "nvim-neotest/nvim-nio",
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
    -- One adapter per test runner
    "nvim-neotest/neotest-jest",
    "marilari88/neotest-vitest",
    "nvim-neotest/neotest-python",
    "jfpedroza/neotest-elixir",
  },
  keys = {
    { "<leader>Tt", function() require("neotest").run.run() end, desc = "Run nearest test" },
    { "<leader>Tf", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "Run all tests in the file" },
    { "<leader>Tp", function() require("neotest").run.run(vim.fn.getcwd()) end, desc = "Run all tests in the project" },
    { "<leader><CR>", function() require("neotest").summary.toggle() end, desc = "Test summary" },
    { "<leader>o", function() require("neotest").output.open() end, desc = "Test output hover" },
    { "<leader>O", function() require("neotest").output_panel.toggle() end, desc = "Test output window" },
  },
  config = function()
    require("neotest").setup({
      adapters = {
        require("neotest-jest")({}),
        require("neotest-vitest"),
        require("neotest-python"),
        require("neotest-elixir"),
      },
    })
  end,
}
