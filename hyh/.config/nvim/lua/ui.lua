-- ~/.config/nvim/lua/ui.lua
-- UI appearance, theme overrides, popup styling, rainbow delimiters,
-- indent guides, column guide, and statusline.
-- Palette: Ayu Mirage (https://github.com/ayu-theme)

-- 1. Colorscheme (`ayu mirage`) with refined overrides
require('ayu').setup {
    mirage = true,
    overrides = {
        -- Base backgrounds
        Normal = { bg = vim.g.neovide and '#1F2430' or 'None' },
        NormalNC = { bg = vim.g.neovide and '#1F2430' or 'None' },
        NormalFloat = { bg = vim.g.neovide and '#232834' or 'None' },
        SignColumn = { bg = 'None' },
        Folded = { bg = '#232834', fg = '#5C6773' },
        FoldColumn = { bg = 'None', fg = '#5C6773' },

        -- Line numbers and cursorline
        CursorLineNr = { fg = '#FFA759', bg = 'None', bold = true },
        LineNrAbove = { fg = '#5C6773', bg = 'None' },
        LineNrBelow = { fg = '#5C6773', bg = 'None' },
        LineNr = { fg = '#707A8C', bg = 'None' },
        CursorLine = { bg = '#283040' },

        -- Search and visual selection
        Search = { bg = '#3A4A66', fg = '#FFCC66' },
        IncSearch = { bg = '#FFCC66', fg = '#1F2430', bold = true },
        CurSearch = { bg = '#FFA759', fg = '#1F2430', bold = true },
        Visual = { bg = '#33415E' },
        VisualNOS = { bg = '#2A3448' },

        -- Splits and separators
        WinSeparator = { fg = '#33415E' },
        VertSplit = { fg = '#33415E' },

        -- Diagnostics with Ayu Mirage tones
        DiagnosticError = { fg = '#F28779' },
        DiagnosticWarn = { fg = '#FFD580' },
        DiagnosticInfo = { fg = '#73D0FF' },
        DagnosticHint = { fg = '#95E6CB' },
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

-- 2. Completion popup menu and floating window styling
vim.opt.completeopt = { 'menuone', 'noselect', 'popup' }
vim.opt.pumheight = 12          -- Max visible items in popup menu
vim.opt.pumwidth = 25           -- Minimum width of popup menu
vim.opt.pumblend = 0            -- Opacity (0 = opaque, 10-15 = subtle translucency)
vim.opt.winblend = 0            -- Floating window opacity
vim.o.winborder = 'rounded'     -- Rounded border for floating windows
pcall(function()
    vim.o.pumborder = 'rounded' -- Rounded border for completion menu when supported
end)

local function apply_pmenu_hl()
    -- Base menu (Ayu Mirage popup background)
    vim.api.nvim_set_hl(0, 'Pmenu', { bg = '#232834', fg = '#CBCCC6' })
    vim.api.nvim_set_hl(0, 'PmenuSel', { bg = '#33415E', fg = '#FFCC66', bold = true })
    vim.api.nvim_set_hl(0, 'PmenuSbar', { bg = '#232834' })
    vim.api.nvim_set_hl(0, 'PmenuThumb', { bg = '#5C6773' })

    -- Borders
    vim.api.nvim_set_hl(0, 'PmenuBorder', { bg = '#232834', fg = '#5C6773' })
    vim.api.nvim_set_hl(0, 'FloatBorder', { bg = '#232834', fg = '#5C6773' })
    vim.api.nvim_set_hl(0, 'FloatTitle', { bg = '#232834', fg = '#FFCC66', bold = true })

    -- Match highlighting (the typed prefix inside candidates)
    vim.api.nvim_set_hl(0, 'PmenuMatch', { fg = '#73D0FF', bold = true })
    vim.api.nvim_set_hl(0, 'PmenuMatchSel', { fg = '#FFCC66', bold = true })

    -- Item kind / extra text
    vim.api.nvim_set_hl(0, 'PmenuKind', { fg = '#D4BFFF', italic = true })
    vim.api.nvim_set_hl(0, 'PmenuKindSel', { fg = '#D4BFFF', italic = true, bold = true })
    vim.api.nvim_set_hl(0, 'PmenuExtra', { fg = '#707A8C' })
    vim.api.nvim_set_hl(0, 'PmenuExtraSel', { fg = '#95E6CB', italic = true })

    -- Floating window background
    vim.api.nvim_set_hl(0, 'NormalFloat', { bg = vim.g.neovide and '#232834' or 'None' })
end

apply_pmenu_hl()

local pmenu_group = vim.api.nvim_create_augroup('user-pmenu-style', { clear = true })
vim.api.nvim_create_autocmd('ColorScheme', {
    desc = 'Re-apply completion menu highlights after colorscheme changes',
    group = pmenu_group,
    callback = apply_pmenu_hl,
})

-- 3. Rainbow delimiters highlights (Ayu Mirage palette)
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

local rainbow_group = vim.api.nvim_create_augroup('user-rainbow-delimiters', { clear = true })
vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufNewFile' }, {
    desc = 'Apply rainbow delimiter highlights when opening a buffer',
    group = rainbow_group,
    once = true,
    callback = apply_rainbow_delimiters_hl,
})
vim.api.nvim_create_autocmd('ColorScheme', {
    desc = 'Re-apply rainbow delimiter highlights after colorscheme changes',
    group = rainbow_group,
    callback = apply_rainbow_delimiters_hl,
})

-- 4. Indent guides (`snacks.nvim`, indent module only)
local ok_snacks, snacks = pcall(require, 'snacks')
if ok_snacks then
    snacks.setup {
        indent = {
            enabled = true,
            char = '│',
            scope = {
                enabled = true,
                -- Highlight the current scope line with a brighter color
                char = '│',
            },
            chunk = {
                enabled = false,
            },
            animate = {
                enabled = true,
                duration = { step = 15, total = 200 },
            },
        },
        -- Explicitly disable unused modules to avoid unintended side effects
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

-- 5. Virtual column guide at column 120 (`virt-column.nvim`)
local virt_column_group = vim.api.nvim_create_augroup('user-virt-column', { clear = true })
vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufNewFile' }, {
    desc = 'Setup virt-column when opening a buffer',
    group = virt_column_group,
    once = true,
    callback = function()
        -- Safely load plugin so startup is never blocked on failure
        local ok, virt_column = pcall(require, 'virt-column')
        if not ok then
            return
        end

        virt_column.setup {
            -- Column guide at character 120 matching textwidth = 120
            virtcolumn = '120',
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

-- 6. Statusline (`lualine.nvim`)
local function setup_lualine()
    local ok_icons, devicons = pcall(require, 'nvim-web-devicons')
    if ok_icons then
        devicons.setup()
    end

    local ok_lualine, lualine = pcall(require, 'lualine')
    if not ok_lualine then
        return
    end

    -- Detect OS icon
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

    -- Transparent Ayu Mirage statusline theme
    local ayu_theme = {
        normal = {
            a = { fg = '#1F2430', bg = '#FFCC66', gui = 'bold' }, -- accent mode block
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

        -- Colorful diagnostics counters (Ayu Mirage tones)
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
                    path = 1, -- 0 = just filename, 1 = relative path, 2 = absolute path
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

local lualine_defer_group = vim.api.nvim_create_augroup('user-lualine-defer', { clear = true })
vim.api.nvim_create_autocmd('VimEnter', {
    desc = 'Load lualine after startup completes',
    group = lualine_defer_group,
    once = true,
    callback = function()
        vim.schedule(setup_lualine)
    end,
})

-- 7. VSCode-style completion behavior (`nvim-cmp`)
-- Browse candidates with <C-n>/<C-p> (highlight only, no insertion);
-- confirm with <CR>; <Tab>/<S-Tab> also navigate. Enter falls back to
-- a normal newline when no candidate is explicitly selected.
local function setup_cmp_behavior()
    local ok_cmp, cmp = pcall(require, 'cmp')
    if not ok_cmp then
        return
    end

    cmp.setup {
        completion = {
            -- Do not auto-select the first item; user must pick explicitly
            select = false,
        },
        mapping = cmp.mapping.preset.insert {
            -- <CR>: confirm only when an item is actively selected
            ['<CR>'] = cmp.mapping(function(fallback)
                if cmp.visible() and cmp.get_active_entry() then
                    cmp.confirm {
                        behavior = cmp.ConfirmBehavior.Replace,
                        select = false,
                    }
                else
                    fallback()
                end
            end, { 'i', 's' }),

            -- <C-n>/<C-p>: browse candidates without modifying the buffer
            ['<C-n>'] = cmp.mapping.select_next_item {
                behavior = cmp.SelectBehavior.Select,
            },
            ['<C-p>'] = cmp.mapping.select_prev_item {
                behavior = cmp.SelectBehavior.Select,
            },

            -- <Tab>/<S-Tab>: same navigation, VSCode-like feel
            ['<Tab>'] = cmp.mapping(function(fallback)
                if cmp.visible() then
                    cmp.select_next_item { behavior = cmp.SelectBehavior.Select }
                else
                    fallback()
                end
            end, { 'i', 's' }),
            ['<S-Tab>'] = cmp.mapping(function(fallback)
                if cmp.visible() then
                    cmp.select_prev_item { behavior = cmp.SelectBehavior.Select }
                else
                    fallback()
                end
            end, { 'i', 's' }),
        },
    }
end

local cmp_defer_group = vim.api.nvim_create_augroup('user-cmp-behavior', { clear = true })
vim.api.nvim_create_autocmd('VimEnter', {
    desc = 'Apply VSCode-style completion mappings after startup',
    group = cmp_defer_group,
    once = true,
    callback = function()
        vim.schedule(setup_cmp_behavior)
    end,
})
