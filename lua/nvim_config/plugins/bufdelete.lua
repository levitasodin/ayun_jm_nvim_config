return {
  "famiu/bufdelete.nvim",
  config = function()
    local keymap = vim.keymap
    keymap.set("n", "<leader>bd", "<cmd>Bdelete<CR>", { desc = "[B]uffer [d]elete" })
  end
}
