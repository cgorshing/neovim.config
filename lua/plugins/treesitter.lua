local parsers = {
  "bash",
  "c",
  "diff",
  "eex",
  "elixir",
  "heex",
  "html",
  "javascript",
  "json",
  "lua",
  "luadoc",
  "markdown",
  "markdown_inline",
  "python",
  "query",
  "typescript",
  "vim",
  "vimdoc",
  "yaml",
}

local max_filesize = 100 * 1024 -- 100 KB

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false, -- main does not support lazy-loading
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").install(parsers)

    -- main no longer turns on highlighting itself.
    -- Indenting is left to Neovim's built-in rules, which handle nested code better.
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("gorsh_treesitter", { clear = true }),
      callback = function(args)
        local lang = vim.treesitter.language.get_lang(args.match)
        if not lang or not vim.tbl_contains(parsers, lang) then
          return
        end

        if lang == "html" then
          vim.notify("Treesitter disabled for html files", vim.log.levels.INFO, { title = "Treesitter" })
          return
        end

        local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(args.buf))
        if ok and stats and stats.size > max_filesize then
          vim.notify(
            "File larger than 100KB treesitter disabled for performance",
            vim.log.levels.WARN,
            { title = "Treesitter" }
          )
          return
        end

        -- Fails if the parser is still installing; reopen the file once it is done
        pcall(vim.treesitter.start, args.buf, lang)
      end,
    })
  end,
}
