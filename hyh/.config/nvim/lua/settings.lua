-- 选项、autocommands、LSP 启用与 LspAttach 行为.

-- [[ Options ]]
-- See `:help option-list`

vim.opt.shortmess:append 'I'

vim.o.cmdheight = 0
vim.o.clipboard = 'unnamedplus'
vim.o.guicursor = 'a:block'

-- 行号与光标行
vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.opt.fillchars:append { eob = ' ' }

-- 缩进与换行
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.expandtab = true
vim.o.textwidth = 120

vim.o.breakindent = true
vim.o.undofile = true

-- 搜索
vim.o.ignorecase = true
vim.o.smartcase = true

-- 诊断与响应
vim.o.signcolumn = 'yes'
vim.o.updatetime = 250
vim.o.timeoutlen = 300

-- 分屏
vim.o.splitright = true
vim.o.splitbelow = true

-- 不可见字符
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

vim.o.inccommand = 'split'
vim.o.scrolloff = 8
vim.o.mouse = ''
vim.o.winborder = 'rounded'

-- 注意：completeopt 由 ui.lua 设置为 { 'menuone', 'noselect', 'popup' }，
-- 此处不再重复设置, 避免两处冲突.

-- [[ Autocommands ]]

-- 透明状态栏: 配色方案切换时重新应用
local transparent_group = vim.api.nvim_create_augroup('user-transparent-bg', { clear = true })
vim.api.nvim_create_autocmd('ColorScheme', {
    group = transparent_group,
    command = [[
    highlight StatusLine guifg=fg guibg=NONE
    highlight! link StatusLineNC Comment
  ]],
})
-- 跟随 Ghostty 的明暗模式切换重新加载配色
vim.api.nvim_create_autocmd('OptionSet', {
    group = transparent_group,
    pattern = 'background',
    nested = true,
    command = 'colorscheme ayu-mirage',
})

-- cmdheight=0 时没有 "recording @q" 提示, 改在状态栏显示
vim.o.statusline = "%{reg_recording() != '' ? 'recording @' .. reg_recording() .. ' ' : ''}"
    .. vim.api.nvim_get_option_info2('statusline', {}).default
vim.api.nvim_create_autocmd({ 'RecordingEnter', 'RecordingLeave' }, {
    group = vim.api.nvim_create_augroup('user-recording-status', { clear = true }),
    callback = function()
        -- RecordingLeave 时 reg_recording() 仍被设置, 故延迟重绘
        vim.schedule(function()
            vim.cmd.redrawstatus { bang = true }
        end)
    end,
})

-- 在注释行上按 o/O 时，不自动续写注释
vim.api.nvim_create_autocmd('FileType', {
    callback = function()
        vim.opt_local.formatoptions:remove('o')
    end,
})

-- 复制时高亮
vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking (copying) text',
    group = vim.api.nvim_create_augroup('user-highlight-yank', { clear = true }),
    callback = function()
        vim.hl.on_yank()
    end,
})

-- C/C++ 文件: :make 时用 gcc/clang 输出解析到 quickfix
vim.api.nvim_create_autocmd('FileType', {
    group = vim.api.nvim_create_augroup('user-c-make', { clear = true }),
    pattern = { 'c', 'cpp' },
    callback = function()
        vim.cmd 'compiler gcc'

        -- 用 make -B 强制重建. :make 通过 tee 管道输出,
        -- 需 pipefail 才能让 v:shell_error 反映 make 的退出码
        vim.opt_local.makeprg = 'set -o pipefail; make -B'

        -- quickfix 中忽略非诊断行
        vim.opt_local.errorformat:append '%-G%.%#'
    end,
})

-- .h 文件按 C 处理而非 C++
vim.g.c_syntax_for_h = 1

-- [[ LSP ]]
-- 每个 server 在 `lsp/<name>.lua` 中配置, 在此统一启用.
-- server 二进制需在 $PATH 中. 见 `:help lsp-quickstart` 与 `:checkhealth vim.lsp`.

-- 所有已配置的 server 统一在此启用 (lua_ls 的详细配置见 lsp/lua_ls.lua)
vim.lsp.enable {
    'clangd',
    'gopls',
    'lua_ls',
    'ruff',
    'rust_analyzer',
    'ty',
}

-- 补全菜单: 高亮第一项但不插入, <C-n>/<C-p> 导航, <C-y> 接受, <C-e> 取消
vim.o.completeopt = 'menuone,noinsert,popup'

-- 诊断显示
vim.diagnostic.config {
    virtual_text = false,
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = '●',
            [vim.diagnostic.severity.WARN] = '●',
            [vim.diagnostic.severity.HINT] = '●',
            [vim.diagnostic.severity.INFO] = '',
        },
    },
    -- 用 ]d / [d 跳转后在浮窗显示诊断消息
    jump = {
        on_jump = function(_, bufnr)
            vim.diagnostic.open_float { bufnr = bufnr, scope = 'cursor', focus = false }
        end,
    },
}

-- 内置 LSP 默认键位 (无需映射):
--   K hover, grn rename, gra code action, grr references, gri implementation,
--   grt type definition, gO document symbols, <C-S> (insert) signature help
vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('user-lsp-attach', { clear = true }),
    callback = function(event)
        local client = assert(vim.lsp.get_client_by_id(event.data.client_id))

        -- 自动补全. <C-Space> 手动触发
        if client:supports_method 'textDocument/completion' then
            vim.lsp.completion.enable(true, client.id, event.buf, { autotrigger = true })
            vim.keymap.set('i', '<C-Space>', vim.lsp.completion.get, { buffer = event.buf })

            -- 自动触发只在 server 的触发字符(如 `.` 或 `->`)时发生，
            -- 因此输入超过 x 个字符时也打开菜单
            local group = vim.api.nvim_create_augroup('user-lsp-complete-word', { clear = false })
            vim.api.nvim_clear_autocmds { group = group, buffer = event.buf }
            vim.api.nvim_create_autocmd('InsertCharPre', {
                group = group,
                buffer = event.buf,
                callback = function()
                    if vim.fn.pumvisible() == 1 then
                        return
                    end
                    -- InsertCharPre 在字符进入行之前运行
                    local col = vim.api.nvim_win_get_cursor(0)[2]
                    ---@diagnostic disable-next-line: undefined-global
                    local text = string.sub(vim.api.nvim_get_current_line(), 1, col) .. vim.v.char
                    local word = text:match '[%a_][%w_]*$'
                    if word and #word >= 4 then
                        vim.schedule(vim.lsp.completion.get)
                    end
                end,
            })
        end

        -- 保存时格式化. ruff 自行处理格式化(见 lsp/ruff.lua), 此处跳过避免双重格式化.
        if client.name ~= 'ruff' and client:supports_method('textDocument/formatting', event.buf) then
            -- 每个 buffer 独立的 augroup, 避免多 client 重复注册
            local fmt_group = vim.api.nvim_create_augroup('user-lsp-format-' .. event.buf, { clear = true })
            vim.api.nvim_create_autocmd('BufWritePre', {
                group = fmt_group,
                buffer = event.buf,
                callback = function()
                    vim.lsp.buf.format { bufnr = event.buf, id = client.id, timeout_ms = 1000 }
                end,
            })
        end
    end,
})
