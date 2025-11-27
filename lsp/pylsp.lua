return {
  cmd = { 'pylsp' },
  filetypes = { 'python' },
  settings = {
    pylsp = {
      plugins = {
        pycodestyle = {
          enabled = true,
          ignore = { "E305" },
          maxLineLength = 150,
        },
        jedi_completion = {
          enabled = true,
          fuzzy = true
        }
      }
    }
  }
}
