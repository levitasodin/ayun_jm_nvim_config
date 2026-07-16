local ensure_installed = {
  "python",
  "json",
  "javascript",
  "yaml",
  "html",
  "css",
  "markdown",
  "markdown_inline",
  "bash",
  "lua",
  "vim",
  "dockerfile",
  "gitignore",
  "query",
  "vimdoc",
  "c",
  "cpp"
}

-- filetypes to attach treesitter to; differs from parser names above
-- (markdown_inline has no filetype of its own, vimdoc's filetype is "help")
local ft_pattern = {
  "python",
  "json",
  "javascript",
  "yaml",
  "html",
  "css",
  "markdown",
  "bash",
  "lua",
  "vim",
  "dockerfile",
  "gitignore",
  "query",
  "help",
  "c",
  "cpp"
}

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  dependencies = {
    "windwp/nvim-ts-autotag",
  },
  config = function()
    require("nvim-treesitter").setup()
    require("nvim-treesitter").install(ensure_installed)

    vim.api.nvim_create_autocmd("FileType", {
      pattern = ft_pattern,
      callback = function()
        vim.treesitter.start()
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })

    require("nvim-ts-autotag").setup()
  end,
}
