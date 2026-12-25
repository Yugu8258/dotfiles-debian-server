# Neovim 配置使用文档

## 目录结构
``` bash
~/.config/nvim/
├── init.lua # 入口，按序加载各模块
├── lsp/ # 各 LSP server 配置（vim.lsp.Config）
│ ├── clangd.lua # C/C++/ObjC
│ ├── gopls.lua # Go
│ ├── lua_ls.lua # Lua
│ ├── ruff.lua # Python（ruff，含 organize imports + format）
│ ├── rust_analyzer.lua # Rust
│ └── ty.lua # Python 类型检查
├── lua/
│ ├── keymaps.lua # 基础键位
│ ├── settings.lua # 选项、autocmd、LSP 启用与 attach 行为
│ ├── plugins.lua # vim.pack 插件清单
│ ├── ui.lua # 主题、弹窗、rainbow、indent、virt-column、lualine
│ ├── tools.lua # toggleterm、oil、gitsigns、telescope、tmux 导航
│ ├── edit.lua # treesitter、alternate-toggler
│ └── snippets.lua # 片段展开
└── nvim-pack-lock.json # 插件锁定文件
```

## 模块职责

| 模块 | 职责 |
|------|------|
| `init.lua` | 按依赖顺序 `require` 各模块；不直接配置 LSP |
| `keymaps.lua` | leader、保存、搜索居中、行移动、诊断、make、终端退出 |
| `settings.lua` | 编辑器选项、autocmd（透明状态栏、录制提示、yank 高亮、C make、注释续写控制）、LSP 统一启用、`LspAttach`（补全、格式化） |
| `plugins.lua` | `vim.pack.add` 插件清单与 rainbow 高亮组名 |
| `ui.lua` | Ayu Mirage 覆盖、Pmenu/浮窗样式、rainbow 高亮、snacks indent、virt-column、lualine（延迟加载） |
| `tools.lua` | toggleterm、oil、gitsigns（含 hunk 导航）、telescope、tmux 导航 |
| `edit.lua` | treesitter 解析器安装与高亮、alternate-toggler |
| `snippets.lua` | 按 filetype 的片段，`<C-j>` 展开 |
| `lsp/*.lua` | 每个 server 的 `cmd`/`filetypes`/`root_markers`/`settings`/`on_attach` |

## 键位

### Normal

| 键位 | 功能 |
|------|------|
| `<Esc>` | 清除搜索高亮 |
| `<C-S>` | 保存所有修改的 buffer |
| `n` / `N` | 下一个/上一个搜索结果（居中） |
| `J` | 合并行，保持光标 |
| `c*` | 修改光标下单词并重复到所有匹配 |
| `<Up>` / `<Down>` | 滚动上/下 |
| `<leader>e` | 显示诊断浮窗 |
| `<leader>q` | 诊断到 quickfix |
| `gm` | 安静运行 `:make`，有错打开 quickfix |
| `<leader>i` | 切换替代词/运算符（true/false、==/!= 等） |
| `<leader>-` | 打开父目录（oil 浮窗） |
| `<leader>pf` | 查找文件（telescope） |
| `<leader>ff` | 实时 grep |
| `<leader><leader>` | 查找已打开 buffer |
| `<leader>sh` | 搜索 help |
| `<leader>sm` | 搜索 man 页（第 2/3 节） |
| `]c` / `[c` | 下一个/上一个 git hunk |
| `<leader>gp` | 预览 git hunk |
| `<leader>gr` | 重置 git hunk |
| `<A-Enter>` | 切换浮动终端 |
| `<C-h/j/k/l>` | tmux 导航左/下/上/右 |
| `<C-\>` | tmux 上一个 pane |

### Visual

| 键位 | 功能 |
|------|------|
| `J` | 选中行下移 |
| `K` | 选中行上移 |

### Insert

| 键位 | 功能 |
|------|------|
| `<C-j>` | 展开片段 |
| `<C-Space>` | 手动触发 LSP 补全 |
| `<Tab>` / `<S-Tab>` | 片段占位符跳转 |
| `<C-n>` / `<C-p>` | 补全菜单导航 |
| `<C-y>` | 接受补全 |
| `<C-e>` | 取消补全 |

### Terminal

| 键位 | 功能 |
|------|------|
| `<Esc><Esc>` | 退出终端模式 |
| `<A-Enter>` | 切换浮动终端 |
| `<C-h/j/k/l>` | tmux 导航 |

## LSP

### 已启用 server

| 语言 | Server | root_markers | 特殊行为 |
|------|--------|--------------|----------|
| C/C++/ObjC | `clangd` | `.clangd`, `Makefile`, `.git` | — |
| Go | `gopls` | `go.work`, `go.mod`, `.git` | — |
| Lua | `lua-language-server` | `.luarc.json`, `.stylua.toml`, `.git` | LuaJIT、Neovim runtime、`vim` 全局 |
| Python | `ruff` | `pyproject.toml`, `ruff.toml`, `.ruff.toml`, `.git` | 保存时 organize imports + format |
| Python | `ty` | `ty.toml`, `pyproject.toml`, `.git` | 类型检查 |
| Rust | `rust-analyzer` | `Cargo.toml`, `.git` | allFeatures、clippy on save |

### 内置 LSP 默认键位（无需映射）

`K` hover、`grn` rename、`gra` code action、`grr` references、`gri` implementation、`grt` type definition、`gO` document symbols、`<C-S>`（insert）signature help。

### 补全

- 使用内置 `vim.lsp.completion`，自动触发 + 输入 ≥4 字符触发。
- `completeopt = menuone,noselect,popup`：不预选，需显式选择。
- `<C-n>/<C-p>` 导航，`<C-y>` 接受，`<C-e>` 取消，`<C-Space>` 手动触发。

### 格式化

- 保存时格式化：`settings.lua` 的 `LspAttach` 对所有 server 启用（ruff 除外）。
- ruff 在 `lsp/ruff.lua` 的 `on_attach` 中先 organize imports 再 format，避免双重格式化。
- `:checkhealth vim.lsp` 查看运行状态。

## 依赖

### 插件（`vim.pack`）

snacks.nvim、neovim-ayu、gitsigns.nvim、plenary.nvim、telescope.nvim、nvim-treesitter、oil.nvim、vim-tmux-navigator、toggleterm.nvim、virt-column.nvim、alternate-toggler、rainbow-delimiters.nvim、nvim-web-devicons、lualine.nvim。

更新：`:lua vim.pack.update()`。

### 外部二进制（需在 `$PATH`）

`clangd`、`gopls`、`lua-language-server`、`ruff`、`rust-analyzer`、`ty`、`tree-sitter`（treesitter 解析器编译）、C 编译器（gcc/clang）。

## 主题与 UI

- **配色**：Ayu Mirage，透明背景（Neovide 下用 `#1F2430`）。
- **弹窗**：圆角边框，Pmenu 自定义高亮。
- **rainbow-delimiters**：7 色 Ayu 调色板，插件自动读取 `vim.g.rainbow_delimiters`，无需 `setup()`。
- **缩进线**：snacks.nvim indent 模块，带动画。
- **虚拟列**：第 120 列（与 `textwidth=120` 对应），`VimEnter` 后 setup。
- **状态栏**：lualine，透明主题，延迟到 `VimEnter` 加载；含 OS 图标、git diff、诊断计数。
- **录制提示**：`cmdheight=0` 下在状态栏显示 `recording @q`。

## 编辑行为

- **注释续写**：在注释行上按 `o`/`O` 时不自动续写注释（`formatoptions` 移除 `o`）。
- **Treesitter 高亮**：仅对 `bash`、`make`、`python`、`go`、`rust` 启用；C 依赖 clangd 语义 token。
- **alternate-toggler**：`<leader>i` 切换 `true/false`、`==/!=` 等。
- **C make**：`:make` 使用 `compiler gcc` + `make -B` + `pipefail`，quickfix 解析 gcc/clang 输出；`.h` 按 C 处理（`c_syntax_for_h = 1`）。

## 片段

`<C-j>` 展开，`<Tab>/<S-Tab>` 跳转占位符。

| Filetype | 触发词 | 内容 |
|----------|--------|------|
| C | `main` | `int main(void)` 骨架 |
| C | `for` | `for (size_t i = 0; ...)` 循环 |
| C | `guard` | 头文件保护宏（基于文件名，非字母数字转下划线并大写） |
| Python | `main` | `def main() -> int` 骨架 |
| Python | `class` | 类 + `__init__` |
| Python | `dataclass` | `@dataclass` 骨架 |
| Python | `np` / `pd` | `import numpy as np` / `import pandas as pd` |
| Markdown | `youtube` | YouTube 缩略图链接 |
| Text | `mit` | MIT License（当前年份） |

## 排错

- `:checkhealth` — 总体健康检查
- `:checkhealth vim.lsp` — LSP 状态
- `:checkhealth nvim-treesitter` — 解析器状态
- `:lua vim.pack.update()` — 更新插件
- `:TSUpdate` — 更新 treesitter 解析器
- `:messages` — 查看启动错误

## 已知限制

- `vim.pack` 不解析插件依赖，`plugins.lua` 中顺序即加载顺序（plenary 在 telescope 之前）。
- treesitter 解析器安装延迟到 `vim.schedule`，首次启动可能短暂无高亮。
- lualine 延迟到 `VimEnter`，启动瞬间使用 `settings.lua` 的 fallback statusline。
- `virt-column` 在 `VimEnter` 后 setup，若首个 buffer 为特殊 ft 不影响后续 buffer。
- `rainbow-delimiters` 不提供 `setup()`；高亮组由 `ui.lua` 定义并在 `ColorScheme` 时重应用。

以上为完整 .md 内容，保存为 ~/.config/nvim/README.md 即可。

