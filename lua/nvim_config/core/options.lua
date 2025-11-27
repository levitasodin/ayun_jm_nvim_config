local opt = vim.opt
opt.cursorline = true
opt.relativenumber = true
opt.number = true

-- indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.autoindent = true

opt.wrap = false

-- search settings
opt.ignorecase = true
opt.smartcase = true

-- turn on termguicolors (requires true color terminal like iterm2)
opt.termguicolors = true
opt.background = "dark"
opt.signcolumn = "yes"

opt.backspace = "indent,eol,start"  -- allow backspace on indent, end of line, or insert mode start position

opt.clipboard:append("unnamedplus") -- use system clipboard as default register

-- splitting windows
opt.splitright = true
opt.splitbelow = true

-- highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking text",
  group = vim.api.nvim_create_augroup("yank-highlight", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})
