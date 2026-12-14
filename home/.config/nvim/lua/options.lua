require "nvchad.options"

-- add yours here!

-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!

-- vim.opt.expandtab = false -- Insert real tab characters instead of spaces
-- vim.opt.tabstop = 4       -- Display width of a tab character
-- vim.opt.shiftwidth = 4    -- Number of spaces/columns for indentation (>>, <<, autoindent)
-- vim.opt.softtabstop = 0   -- 0 uses tabstop for <Tab> and <BS>

vim.opt.list = true
vim.opt.listchars = {
  tab = "» ",
  trail = "·",
  space = "·",
}
