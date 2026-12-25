-- 入口: 按依赖顺序加载各功能模块.
-- LSP 统一在 settings.lua 中启用, 避免多处 vim.lsp.enable。

require 'keymaps'  -- 基础键位 (leader、导航、诊断、make)
require 'settings' -- 选项、autocmd、LSP 启用与 attach 行为
require 'plugins'  -- 内置插件管理器 vim.pack 的插件清单
require 'ui'       -- 主题、弹窗、rainbow、indent、virt-column、lualine
require 'tools'    -- toggleterm、oil、gitsigns、telescope、tmux 导航
require 'edit'     -- treesitter 解析器与高亮、alternate-toggler
require 'snippets' -- 片段展开 (<C-j>)
