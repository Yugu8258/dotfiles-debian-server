-- 使用内置插件管理器. 见 `:help vim.pack`。
-- 更新: `:lua vim.pack.update()`。
-- 注意: vim.pack 不解析依赖, 列表顺序即加载顺序, plenary 需在 telescope 之前.

vim.pack.add {
    'https://github.com/folke/snacks.nvim',
    'https://github.com/Shatur/neovim-ayu',
    'https://github.com/lewis6991/gitsigns.nvim',
    'https://github.com/nvim-lua/plenary.nvim', -- telescope 依赖
    'https://github.com/nvim-telescope/telescope.nvim',
    'https://github.com/nvim-treesitter/nvim-treesitter',
    'https://github.com/stevearc/oil.nvim',
    'https://github.com/christoomey/vim-tmux-navigator',
    'https://github.com/akinsho/toggleterm.nvim',
    'https://github.com/lukas-reineke/virt-column.nvim',
    'https://github.com/rmagatti/alternate-toggler',
    'https://github.com/HiPhish/rainbow-delimiters.nvim',
    'https://github.com/nvim-tree/nvim-web-devicons',
    'https://github.com/nvim-lualine/lualine.nvim',
}

-- rainbow-delimiters 高亮组名称, 必须在插件 setup 之前设置
vim.g.rainbow_delimiters = {
    highlight = {
        'RainbowDelimiterRed',
        'RainbowDelimiterYellow',
        'RainbowDelimiterBlue',
        'RainbowDelimiterOrange',
        'RainbowDelimiterGreen',
        'RainbowDelimiterViolet',
        'RainbowDelimiterCyan',
    },
}
