-- 交互工具、导航、搜索与 git 集成.

-- 可切换终端. 见 `:help toggleterm`
require('toggleterm').setup {
    insert_mappings = true,
    terminal_mappings = true,
    direction = 'float',
    float_opts = {
        border = 'curved',
        width = 145,
        height = 40,
    },
}

vim.keymap.set({ 'n', 't' }, '<A-Enter>', '<cmd>ToggleTerm<CR>', {
    desc = 'Toggle floating terminal',
    silent = true,
})

-- 极简文件浏览器. 见 `:help oil`
require('oil').setup {
    delete_to_trash = false,
    skip_confirm_for_simple_edits = true,
    constrain_cursor = 'editable',
    keymaps = {
        ['q'] = 'actions.close',
    },
    view_options = {
        show_hidden = true,
    },
    float = {
        padding = 2,
        max_width = 120,
        max_height = 40,
        border = 'rounded',
    },
}
vim.keymap.set('n', '<leader>-', '<cmd>lua require("oil").open_float()<CR>', {
    desc = 'Open parent directory (float)',
})

-- git 增删改行显示在 sign column. 见 `:help gitsigns`
local gs = require('gitsigns')
gs.setup()

-- hunk 导航
vim.keymap.set('n', ']c', function() gs.nav_hunk('next') end, { desc = 'Next git hunk' })
vim.keymap.set('n', '[c', function() gs.nav_hunk('prev') end, { desc = 'Prev git hunk' })
vim.keymap.set('n', '<leader>gp', gs.preview_hunk, { desc = 'Preview git hunk' })
vim.keymap.set('n', '<leader>gr', gs.reset_hunk, { desc = 'Reset git hunk' })

-- Telescope. 见 `:help telescope`
require('telescope').setup()
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>pf', builtin.find_files, { desc = '[P]ick [A]ll [F]iles' })
vim.keymap.set('n', '<leader>pg', builtin.git_files, { desc = '[P]ick [G]it [F]iles' })
vim.keymap.set('n', '<leader>ff', builtin.live_grep, { desc = '[F]ind by [G]rep' })
vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = 'Find existing buffers' })
vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
vim.keymap.set('n', '<leader>sm', function()
    -- 第 2(系统调用)与第 3(C 库函数)节
    local opts = { sections = { '2', '3' } }
    -- 匹配页面的所有名称(如 "calloc, free, malloc"), 不只第一个
    local make_entry = require('telescope.make_entry').gen_from_apropos(opts)
    opts.entry_maker = function(line)
        local entry = make_entry(line)
        if entry then
            entry.ordinal = entry.keyword
        end
        return entry
    end
    builtin.man_pages(opts)
end, { desc = '[S]earch [M]an pages' })

-- vim-tmux-navigator 键位
vim.keymap.set('n', '<C-h>', '<cmd>TmuxNavigateLeft<CR>', { desc = 'Tmux navigate left', silent = true })
vim.keymap.set('n', '<C-j>', '<cmd>TmuxNavigateDown<CR>', { desc = 'Tmux navigate down', silent = true })
vim.keymap.set('n', '<C-k>', '<cmd>TmuxNavigateUp<CR>', { desc = 'Tmux navigate up', silent = true })
vim.keymap.set('n', '<C-l>', '<cmd>TmuxNavigateRight<CR>', { desc = 'Tmux navigate right', silent = true })
vim.keymap.set('n', '<C-\\>', '<cmd>TmuxNavigatePrevious<CR>', { desc = 'Tmux navigate previous', silent = true })
-- terminal
vim.keymap.set('t', '<C-h>', '<cmd>TmuxNavigateLeft<CR>', { desc = 'Tmux navigate left', silent = true })
vim.keymap.set('t', '<C-j>', '<cmd>TmuxNavigateDown<CR>', { desc = 'Tmux navigate down', silent = true })
vim.keymap.set('t', '<C-k>', '<cmd>TmuxNavigateUp<CR>', { desc = 'Tmux navigate up', silent = true })
vim.keymap.set('t', '<C-l>', '<cmd>TmuxNavigateRight<CR>', { desc = 'Tmux navigate right', silent = true })
