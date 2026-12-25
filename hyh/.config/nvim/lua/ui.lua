-- 外观: 配色、弹窗、rainbow、indent、virt-column、lualine.
-- 调色板: Ayu Mirage (https://github.com/ayu-theme)

-- 1. 配色方案 (ayu mirage) 与覆盖
require('ayu').setup {
    mirage = true,
    overrides = {
        -- 基础背景
        Normal = { bg = vim.g.neovide and '#1F2430' or 'None' },
        NormalNC = { bg = vim.g.neovide and '#1F2430' or 'None' },
        NormalFloat = { bg = vim.g.neovide and '#232834' or 'None' },
        SignColumn = { bg = 'None' },
        Folded = { bg = '#232834', fg = '#5C6773' },
        FoldColumn = { bg = 'None', fg = '#5C6773' },

        -- 行号与光标行
        CursorLineNr = { fg = '#FFA759', bg = 'None', bold = true },
        LineNrAbove = { fg = '#5C6773', bg = 'None' },
        LineNrBelow = { fg = '#5C6773', bg = 'None' },
        LineNr = { fg = '#707A8C', bg = 'None' },
        CursorLine = { bg = '#283040' },

        -- 搜索与选区
        Search = { bg = '#3A4A66', fg = '#FFCC66' },
        IncSearch = { bg = '#FFCC66', fg = '#1F2430', bold = true },
        CurSearch = { bg = '#FFA759', fg = '#1F2430', bold = true },
        Visual = { bg = '#33415E' },
        VisualNOS = { bg = '#2A3448' },

        -- 分屏分隔
        WinSeparator = { fg = '#33415E' },
        VertSplit = { fg = '#33415E' },

        -- 诊断 (Ayu Mirage 色调)
        DiagnosticError = { fg = '#F28779' },
        DiagnosticWarn = { fg = '#FFD580' },
        DiagnosticInfo = { fg = '#73D0FF' },
        DiagnosticHint = { fg = '#95E6CB' }, -- 修复：原拼写 DagnosticHint
        DiagnosticVirtualTextError = { fg = '#F28779', bg = 'None', italic = true },
        DiagnosticVirtualTextWarn = { fg = '#FFD580', bg = 'None', italic = true },
        DiagnosticVirtualTextInfo = { fg = '#73D0FF', bg = 'None', italic = true },
        DiagnosticVirtualTextHint = { fg = '#95E6CB', bg = 'None', italic = true },
        DiagnosticUnderlineError = { undercurl = true, sp = '#F28779' },
        DiagnosticUnderlineWarn = { undercurl = true, sp = '#FFD580' },
        DiagnosticUnderlineInfo = { undercurl = true, sp = '#73D0FF' },
        DiagnosticUnderlineHint = { undercurl = true, sp = '#95E6CB' },
    },
}
vim.cmd.colorscheme 'ayu'

-- 2. 补全弹窗与浮窗样式
-- 注意: completeopt 在此统一设置为 noselect (不预选但可插入),
-- settings.lua 不再重复设置.
vim.opt.completeopt = { 'menuone', 'noselect', 'popup' }
vim.opt.pumheight = 12
vim.opt.pumwidth = 25
vim.opt.pumblend = 0
vim.opt.winblend = 0
vim.o.winborder = 'rounded'
pcall(function()
    vim.o.pumborder = 'rounded'
end)

local function apply_pmenu_hl()
    vim.api.nvim_set_hl(0, 'Pmenu', { bg = '#232834', fg = '#CBCCC6' })
    vim.api.nvim_set_hl(0, 'PmenuSel', { bg = '#33415E', fg = '#FFCC66', bold = true })
    vim.api.nvim_set_hl(0, 'PmenuSbar', { bg = '#232834' })
    vim.api.nvim_set_hl(0, 'PmenuThumb', { bg = '#5C6773' })

    vim.api.nvim_set_hl(0, 'PmenuBorder', { bg = '#232834', fg = '#5C6773' })
    vim.api.nvim_set_hl(0, 'FloatBorder', { bg = '#232834', fg = '#5C6773' })
    vim.api.nvim_set_hl(0, 'FloatTitle', { bg = '#232834', fg = '#FFCC66', bold = true })

    vim.api.nvim_set_hl(0, 'PmenuMatch', { fg = '#73D0FF', bold = true })
    vim.api.nvim_set_hl(0, 'PmenuMatchSel', { fg = '#FFCC66', bold = true })

    vim.api.nvim_set_hl(0, 'PmenuKind', { fg = '#D4BFFF', italic = true })
    vim.api.nvim_set_hl(0, 'PmenuKindSel', { fg = '#D4BFFF', italic = true, bold = true })
    vim.api.nvim_set_hl(0, 'PmenuExtra', { fg = '#707A8C' })
    vim.api.nvim_set_hl(0, 'PmenuExtraSel', { fg = '#95E6CB', italic = true })

    vim.api.nvim_set_hl(0, 'NormalFloat', { bg = vim.g.neovide and '#232834' or 'None' })
end

apply_pmenu_hl()

local pmenu_group = vim.api.nvim_create_augroup('user-pmenu-style', { clear = true })
vim.api.nvim_create_autocmd('ColorScheme', {
    desc = 'Re-apply completion menu highlights after colorscheme changes',
    group = pmenu_group,
    callback = apply_pmenu_hl,
})

-- 3. Rainbow delimiters 高亮 (Ayu Mirage 调色板) 并实际 setup 插件
local function apply_rainbow_delimiters_hl()
    local palette = {
        orange = '#FFA759',
        yellow = '#FFD580',
        blue = '#73D0FF',
        green = '#BAE67E',
        cyan = '#95E6CB',
        purple = '#D4BFFF',
        pink = '#F29E8E',
    }

    vim.api.nvim_set_hl(0, 'RainbowDelimiterRed', { fg = palette.orange })
    vim.api.nvim_set_hl(0, 'RainbowDelimiterYellow', { fg = palette.yellow })
    vim.api.nvim_set_hl(0, 'RainbowDelimiterBlue', { fg = palette.blue })
    vim.api.nvim_set_hl(0, 'RainbowDelimiterOrange', { fg = palette.pink })
    vim.api.nvim_set_hl(0, 'RainbowDelimiterGreen', { fg = palette.green })
    vim.api.nvim_set_hl(0, 'RainbowDelimiterViolet', { fg = palette.purple })
    vim.api.nvim_set_hl(0, 'RainbowDelimiterCyan', { fg = palette.cyan })
end

apply_rainbow_delimiters_hl()

local rainbow_group = vim.api.nvim_create_augroup('user-rainbow-delimiters', { clear = true })
vim.api.nvim_create_autocmd('ColorScheme', {
    desc = 'Re-apply rainbow delimiter highlights after colorscheme changes',
    group = rainbow_group,
    callback = apply_rainbow_delimiters_hl,
})

-- 4. 缩进引导线 (snacks.nvim, 仅 indent 模块)
local ok_snacks, snacks = pcall(require, 'snacks')
if ok_snacks then
    snacks.setup {
        indent = {
            enabled = true,
            char = '│',
            scope = {
                enabled = true,
                char = '│',
            },
            chunk = { enabled = false },
            animate = {
                enabled = true,
                duration = { step = 15, total = 200 },
            },
        },
        -- 显式禁用未用模块, 避免副作用
        dashboard = { enabled = false },
        picker = { enabled = false },
        explorer = { enabled = false },
        layout = { enabled = false },
        win = { enabled = false },
        input = { enabled = false },
        quickfile = { enabled = false },
        image = { enabled = false },
        scroll = { enabled = false },
    }
end

-- 5. 虚拟列引导线 (virt-column.nvim, 第 120 列)
-- 使用 VimEnter 而非 BufReadPost+once, 避免首个 buffer 为特殊 ft 时被跳过.
vim.api.nvim_create_autocmd('VimEnter', {
    desc = 'Setup virt-column after startup',
    group = vim.api.nvim_create_augroup('user-virt-column', { clear = true }),
    once = true,
    callback = function()
        local ok, virt_column = pcall(require, 'virt-column')
        if not ok then
            return
        end

        virt_column.setup {
            virtcolumn = '120', -- 与 textwidth = 120 对应
            char = '│',
            highlight = 'NonText',
            exclude = {
                filetypes = {
                    'alpha',
                    'dashboard',
                    'neo-tree',
                    'toggleterm',
                    'lazy',
                    'mason',
                    'TelescopePrompt',
                    'notify',
                },
                buftypes = {
                    'terminal',
                    'quickfix',
                    'help',
                    'nofile',
                    'prompt',
                },
            },
        }
    end,
})

-- 6. 状态栏 (lualine.nvim), 延迟到 VimEnter 后加载
local function setup_lualine()
    local ok_icons, devicons = pcall(require, 'nvim-web-devicons')
    if ok_icons then
        devicons.setup()
    end

    local ok_lualine, lualine = pcall(require, 'lualine')
    if not ok_lualine then
        return
    end

    -- 检测 OS 图标
    local os_icon = ''
    local sys = vim.uv.os_uname().sysname

    if sys == 'Darwin' then
        os_icon = ''
    elseif sys == 'Windows_NT' then
        os_icon = ''
    else
        local ok_rel, content = pcall(vim.fn.readfile, '/etc/os-release')
        if ok_rel then
            ---@diagnostic disable-next-line: undefined-global
            local release = table.concat(content)
            if release:find('ID=ubuntu') then
                os_icon = ''
            elseif release:find('ID=arch') then
                os_icon = ''
            elseif release:find('ID=kali') then
                os_icon = ''
            end
        end
    end

    -- 透明 Ayu Mirage 状态栏主题
    local ayu_theme = {
        normal = {
            a = { fg = '#1F2430', bg = '#FFCC66', gui = 'bold' },
            b = { fg = '#73D0FF', bg = 'none' },
            c = { fg = '#5C6773', bg = 'none' },
            x = { fg = '#5C6773', bg = 'none' },
            y = { fg = '#F29E8E', bg = 'none' },
            z = { fg = '#D4BFFF', bg = 'none', gui = 'bold' },
        },
        insert = { a = { fg = '#1F2430', bg = '#95E6CB', gui = 'bold' } },
        visual = { a = { fg = '#1F2430', bg = '#D4BFFF', gui = 'bold' } },
        replace = { a = { fg = '#1F2430', bg = '#F28779', gui = 'bold' } },
        command = { a = { fg = '#1F2430', bg = '#FFD580', gui = 'bold' } },
        terminal = { a = { fg = '#1F2430', bg = '#BAE67E', gui = 'bold' } },
        inactive = {
            a = { fg = '#5C6773', bg = 'none', gui = 'bold' },
            b = { fg = '#5C6773', bg = 'none' },
            c = { fg = '#5C6773', bg = 'none' },
        },
    }

    local function apply_transparent_statusline()
        vim.api.nvim_set_hl(0, 'StatusLine', { bg = 'none' })
        vim.api.nvim_set_hl(0, 'StatusLineNC', { bg = 'none' })

        vim.api.nvim_set_hl(0, 'DiagnosticError', { fg = '#F28779', bold = true })
        vim.api.nvim_set_hl(0, 'DiagnosticWarn', { fg = '#FFD580', bold = true })
        vim.api.nvim_set_hl(0, 'DiagnosticInfo', { fg = '#73D0FF', bold = true })
        vim.api.nvim_set_hl(0, 'DiagnosticHint', { fg = '#95E6CB', bold = true })
    end

    apply_transparent_statusline()

    local lualine_group = vim.api.nvim_create_augroup('user-lualine', { clear = true })
    vim.api.nvim_create_autocmd('ColorScheme', {
        desc = 'Re-apply transparent statusline highlights after colorscheme changes',
        group = lualine_group,
        callback = apply_transparent_statusline,
    })

    lualine.setup {
        options = {
            theme = ayu_theme,
            component_separators = { left = '', right = '' },
            section_separators = { left = '', right = '' },
            globalstatus = true,
            disabled_filetypes = {},
            refresh = {
                statusline = 100,
                tabline = 100,
                winbar = 100,
            },
        },
        sections = {
            lualine_a = { { 'mode', separator = { left = '', right = '' } } },
            lualine_b = { 'branch', 'diff', 'diagnostics' },
            lualine_c = {
                {
                    'filename',
                    path = 1,
                    symbols = {
                        modified = ' ●',
                        readonly = ' ',
                        unnamed = '[No Name]',
                        newfile = '[New]',
                    },
                },
            },
            lualine_x = { 'encoding', 'fileformat', 'filetype' },
            lualine_y = {
                { os_icon, color = { fg = '#F29E8E' } },
                'progress',
            },
            lualine_z = { 'location' },
        },
        extensions = { 'nvim-tree', 'toggleterm' },
    }
end

vim.api.nvim_create_autocmd('VimEnter', {
    desc = 'Load lualine after startup completes',
    group = vim.api.nvim_create_augroup('user-lualine-defer', { clear = true }),
    once = true,
    callback = function()
        vim.schedule(setup_lualine)
    end,
})
