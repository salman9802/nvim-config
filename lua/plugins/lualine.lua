return {
  "nvim-lualine/lualine.nvim",
  opts = function(_, opts)
    -- Show full path
    opts.sections.lualine_c = {
      -- { "filename", path = 1 }, -- filename only (init.lua)
      -- { "filename", path = 2 }, -- relative path (lua/config/options.lua)
      { "filename", path = 3 }, -- absolute path (/home/you/.config/nvim/lua/config/options.lua)
    }
  end,
}
