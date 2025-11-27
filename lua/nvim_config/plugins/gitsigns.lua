return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    on_attach = function(bufnr)
      local gs = package.loaded.gitsigns

      local function map(mode, l, r, desc)
        vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
      end

      map("n", "]h", gs.next_hunk, "Next Hunk")
      map("n", "[h", gs.prev_hunk, "Previous Hunk")
      
      map("n", "<leader>hs", gs.stage_hunk, "[H]unk: [s]tage")
      map("n", "<leader>hr", gs.reset_hunk, "[H]unk: [r]eset")

      map("v", "<leader>hs", function()
        gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
      end, "[H]unk: [s]tage")
      map("v", "<leader>hr", function()
        gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
      end, "[H]unk: [r]eset")

      map("n", "<leader>hS", gs.stage_buffer, "[H]unk: [S]tage buffer")
      map("n", "<leader>hR", gs.reset_buffer, "[H]unk: [R]eset buffer")

      map("n", "<leader>hb", function()
        gs.blame_line({ full = true })
      end, "[H]unk: [b]lame line")
      map("n", "<leader>hB", gs.toggle_current_line_blame, "[H]unk: toggle line [B]lame")

      map("n", "<leader>hd", gs.diffthis, "[H]unk: [d]iff this")
      map("n", "<leader>hD", function()
        gs.diffthis("~")
      end, "[H]unk: [D]iff this ~")

      map({ "o", "x" }, "ih", "<C-U>Gitsigns select_hunk<CR>", "Gitsigns select hunk")
    end,
  },
}
