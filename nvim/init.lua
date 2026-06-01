-- ~/.config/nvim/init.lua

-----------------------------------------------------------
-- 1. lazy.nvim bootstrap
-----------------------------------------------------------
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-----------------------------------------------------------
-- 2. Plugins
-----------------------------------------------------------
require("lazy").setup({
  -- Theme
  { "catppuccin/nvim", name = "catppuccin", priority = 1000 },

  -- Statusline
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
  },

  -- Treesitter (Config weiter unten)
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPre", "BufNewFile" },
  },

  -- Bunte Klammern
  {
    "HiPhish/rainbow-delimiters.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      vim.g.rainbow_delimiters = {
        highlight = {
          "RainbowDelimiterRed",
          "RainbowDelimiterYellow",
          "RainbowDelimiterBlue",
          "RainbowDelimiterOrange",
          "RainbowDelimiterGreen",
          "RainbowDelimiterViolet",
          "RainbowDelimiterCyan",
        },
      }
    end,
  },

  -- Datei-Tree
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("nvim-tree").setup({
        view = {
          width = 30,
          side = "left",
        },

renderer = {
  highlight_git = true,
  highlight_opened_files = "name",
  root_folder_label = false,
  indent_markers = {
    enable = true,
  },
  icons = {
    glyphs = {
      default = "󰈙 ",
      symlink = "󰁔 ",
      folder = {
        default = "󰉋 ",
        open = "󰝰 ",
        empty = "󰉖 ",
        empty_open = "󰷏 ",
        symlink = "󰉒 ",
      },
      git = {
        unstaged = "󰞋 ",
        staged   = "󰸞 ",
        unmerged = " ",
        renamed  = "󰗧 ",
        untracked= "󰐕 ",
        deleted  = "󰩹 ",
        ignored  = "󰘓 ",
      },
    },
  },
},

        filters = {
          dotfiles = false,
        },
      })
    end,
  },
})

-----------------------------------------------------------
-- 3. Basis-Options
-----------------------------------------------------------
vim.o.number         = true
vim.o.relativenumber = true
vim.o.termguicolors  = true
vim.o.cursorline     = true
vim.o.signcolumn     = "yes"
vim.o.winblend	     = 10
vim.o.pumblend       = 10
-----------------------------------------------------------
-- 4. Samurai-Farben via Catppuccin
-----------------------------------------------------------
require("catppuccin").setup({
  flavour = "mocha",
  transparent_background = true,
  integrations = {
    lualine   = true,
    nvimtree  = true,
    treesitter= true,
  },
color_overrides = {
  mocha = {
    base     = "#0b0614",
    mantle   = "#140b23",
    crust    = "#1b102b",

    pink     = "#fb5abb",
    mauve    = "#7c5cff",
    lavender = "#caa6ff",

    sky      = "#63f5ff",

    yellow   = "#ffe9a8",
    peach    = "#ffb86b",
  },
},
})
vim.cmd.colorscheme("catppuccin")

-----------------------------------------------------------
-- 5. Lualine im Samurai-Stil (Kanji-Modes)
-----------------------------------------------------------
local kanji_mode = {
  ["NORMAL"]   = "󰈸 正常",    -- Ordner/Datei-Icon
  ["INSERT"]   = "󰏫 挿入",    -- Edit/Plus
  ["VISUAL"]   = "󰈈 視覚的",  -- Auge
  ["V-LINE"]   = "󰓫 行選択",  -- Spalten-Icon
  ["V-BLOCK"]  = "󰝤 矩形",    -- Block/Selection
  ["REPLACE"]  = "󰑖 置換",    -- Austausch/Swap
  ["COMMAND"]  = "󰘳 コマンド", -- Terminal/Command
}

require("lualine").setup({
  options = {
    theme = "auto",  -- nimmt Farben des aktiven Schemas (catppuccin)
    component_separators = { left = "", right = "" },
    section_separators   = { left = "", right = "" },
  },
  sections = {
    lualine_a = {
      {
        "mode",
        fmt = function(str) return kanji_mode[str] or str end,
      },
    },
    lualine_b = { "branch" },
    lualine_c = { { "filename", path = 1 } },
    lualine_x = { "filetype" },
    lualine_y = { "progress" },
    lualine_z = { "location" },
  },
})

-----------------------------------------------------------
-- 6. Treesitter-Config (nachdem Plugin geladen ist)
-----------------------------------------------------------
local ok_ts, ts_configs = pcall(require, "nvim-treesitter.configs")
if ok_ts then
  ts_configs.setup({
    ensure_installed = {
      "lua", "vim", "bash", "markdown", "json", "yaml",
      "python", "c", "cpp", "javascript", "typescript",
    },
    highlight = { enable = true, additional_vim_regex_highlighting = false },
    indent    = { enable = true },
  })
end

-----------------------------------------------------------
-- 7. Keymaps / Komfort
-----------------------------------------------------------
vim.g.mapleader = " "

-- Datei-Tree toggeln
vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { noremap = true, silent = true })

-- Fenster-Navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", { silent = true })
vim.keymap.set("n", "<C-j>", "<C-w>j", { silent = true })
vim.keymap.set("n", "<C-k>", "<C-w>k", { silent = true })
vim.keymap.set("n", "<C-l>", "<C-w>l", { silent = true })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "#140b23" })
vim.api.nvim_set_hl(0, "FloatBorder", { fg = "#fb5abb", bg = "#140b23" })
