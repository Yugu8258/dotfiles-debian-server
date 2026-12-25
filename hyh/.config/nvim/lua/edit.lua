-- 编辑增强: Treesitter 解析器/高亮、alternate-toggler.

-- Treesitter. Neovim 仅内置 c、lua、markdown、vim、vimdoc、query 解析器;
-- nvim-treesitter 安装其余. 需要 `tree-sitter` CLI 与 C 编译器.
-- 见 `:help treesitter-highlight` 与 `:checkhealth nvim-treesitter`
local ts_langs = { 'bash', 'make', 'python', 'go', 'rust' }

-- 延迟安装, 避免启动时阻塞
local ok_ts, ts = pcall(require, 'nvim-treesitter')
if ok_ts then
    vim.schedule(function()
        ts.install(ts_langs)
    end)
end

vim.api.nvim_create_autocmd('PackChanged', {
    desc = 'Update parsers when nvim-treesitter is updated',
    group = vim.api.nvim_create_augroup('user-ts-update', { clear = true }),
    callback = function(ev)
        if ev.data.spec.name == 'nvim-treesitter' and ev.data.kind == 'update' then
            vim.cmd 'TSUpdate'
        end
    end,
})

-- 仅对上述语言启用 treesitter 高亮:
-- C 的 regex 语法加 clangd 语义 token 已足够好, 且无异步首次解析的闪烁
vim.api.nvim_create_autocmd('FileType', {
    desc = 'Use treesitter highlighting for the installed parsers',
    group = vim.api.nvim_create_augroup('user-ts-start', { clear = true }),
    pattern = vim.iter(ts_langs):map(vim.treesitter.language.get_filetypes):flatten():totable(),
    callback = function() vim.treesitter.start() end,
})

-- 切换光标下的替代值. 见 `:help alternate-toggler`
local ok_alt, alt = pcall(require, 'alternate-toggler')
if ok_alt then
    alt.setup {
        alternates = {
            { 'true', 'false' },
            { 'True', 'False' },
            { 'TRUE', 'FALSE' },
            { '===',  '!==' },
            { '==',   '!=' },
        },
    }
    vim.keymap.set('n', '<leader>i', '<cmd>ToggleAlternate<CR>', { desc = 'Toggle alternate word/operator' })
end
