return {
  "rose-pine/neovim",
  name = "rose-pine",
  priority = 1000, -- load before all other plugins
  config = function()
    require("rose-pine").setup({
      styles = {
        comments = { italic = true },
      },
    })
    vim.cmd.colorscheme("rose-pine")
  end,
}
