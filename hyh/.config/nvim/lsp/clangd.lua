-- C/C++/ObjC LSP. 二进制需在 $PATH
---@type vim.lsp.Config
return {
    cmd = { 'clangd' },
    filetypes = { 'c', 'cpp', 'objc', 'objcpp' },
    root_markers = { '.clangd', 'Makefile', '.git' },
}
