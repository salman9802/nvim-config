-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

-- Line bootstrap
vim.opt.wrap = true -- Enable soft wrap
vim.opt.linebreak = true -- Wrap at word boundaries
vim.opt.breakindent = true -- Wrapped lines maintain the same indent level
