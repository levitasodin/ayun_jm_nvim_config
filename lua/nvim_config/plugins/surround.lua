return {
  "kylechui/nvim-surround",
  event = { "BufReadPre", "BufNewFile" },
  version = "*",
  config = true,
  -- Usage is:
  --  ys <motion> <surround character>: surround some selected content by motion (e.g. ysiw " would surround a word with ")
  --  ds <surround character>: delete surrounding character
  --  cs <existing surround character> <new surround characdter>: change surround character
  --
  --  This also works with tags; just press 't' as the surround character.
}
