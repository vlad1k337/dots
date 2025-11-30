require "paq" {
    "savq/paq-nvim", 

    { "slugbyte/lackluster.nvim" },

    { "sitiom/nvim-numbertoggle" },

    { "m4xshen/autoclose.nvim" },

    { "nvim-lua/plenary.nvim" },
    { "nvim-treesitter/nvim-treesitter" },
    { "nvim-telescope/telescope.nvim" },

    { "tikhomirov/vim-glsl" },

    { "Julian/lean.nvim" },
} 

vim.cmd [[ colorscheme wildcharm ]]
vim.cmd [[ set number ]]

local lspconfig = require('lspconfig')
lspconfig.ccls.setup {
  init_options = {
    cache = {
      directory = "/home/vladick/.cache/.ccls-cache";
    };
  }
}

local autoclose = require("autoclose")
autoclose.setup()

vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.relativenumber = true
vim.o.expandtab = true

vim.keymap.set('n', '<C-k>', ":Telescope find_files<CR>", { noremap = true, silent = true})

