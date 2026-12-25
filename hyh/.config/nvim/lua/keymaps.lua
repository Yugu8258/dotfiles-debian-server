-- 基础键位

-- <space> 作为 leader
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- [[ Basic Keymaps ]]

local nmap = function(keys, func, desc)
    vim.keymap.set('n', keys, func, { desc = desc })
end
local vmap = function(keys, func, desc)
    vim.keymap.set('v', keys, func, { desc = desc })
end

nmap('<Esc>', '<cmd>nohlsearch<CR>', 'Clear search highlight')
nmap('<C-S>', ':wa<CR>', 'Save all changed buffers')

-- 搜索跳转时保持光标居中
nmap('n', 'nzz', 'Next search result (centered)')
nmap('N', 'Nzz', 'Previous search result (centered)')

-- 合并行时保持光标位置
nmap('J', 'mzJ`z', 'Join lines, keep cursor')

-- 上下移动选中行
vmap('J', ":m '>+1<CR>gv=gv", 'Move selection down')
vmap('K', ":m '<-2<CR>gv=gv", 'Move selection up')

-- 修改光标下文本并可重复到所有匹配
nmap('c*', '*Ncgn', 'Change word under cursor and repeat')

-- 上下键滚动
nmap('<Up>', '<C-y>', 'Scroll up')
nmap('<Down>', '<C-e>', 'Scroll down')

-- 诊断
nmap('<leader>e', vim.diagnostic.open_float, 'Show diagnostic [E]rror messages')
nmap('<leader>q', vim.diagnostic.setloclist, 'Open diagnostic [Q]uickfix list')

-- 安静运行 :make，有错/警告时打开 quickfix 并报告结果
nmap('gm', function()
    vim.cmd 'silent make'
    vim.cmd 'cwindow'
    if vim.v.shell_error == 0 then
        vim.notify 'make: ok'
    elseif vim.tbl_isempty(vim.fn.getqflist()) then
        -- 失败但无可解析错误(如链接错误), quickfix 为空
        vim.notify('make: failed (run :make to see the output)', vim.log.levels.ERROR)
    end
end, 'Run the :make command')

-- 终端模式退出
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
