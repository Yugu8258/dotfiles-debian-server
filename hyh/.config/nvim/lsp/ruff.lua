-- Python LSP(ruff). 保存时整理导入并格式化.
-- 注意: settings.lua 的 LspAttach 对 ruff 跳过格式化, 避免双重格式化.

-- 保存时整理导入 (ruff 的格式化器不排序导入)
local function organize_imports(client, bufnr)
    local params = {
        textDocument = vim.lsp.util.make_text_document_params(bufnr),
        range = {
            start = { line = 0, character = 0 },
            ['end'] = { line = vim.api.nvim_buf_line_count(bufnr), character = 0 },
        },
        context = { only = { 'source.organizeImports' }, diagnostics = {} },
    }
    local response = client:request_sync('textDocument/codeAction', params, 1000, bufnr)
    for _, action in ipairs(response and response.result or {}) do
        -- ruff 可能延迟提供 edit, 需 resolve
        if not action.edit and client:supports_method 'codeAction/resolve' then
            local resolved = client:request_sync('codeAction/resolve', action, 1000, bufnr)
            action = resolved and resolved.result or action
        end
        if action.edit then
            vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
        end
    end
end

---@type vim.lsp.Config
return {
    cmd = { 'ruff', 'server' },
    filetypes = { 'python' },
    root_markers = { 'pyproject.toml', 'ruff.toml', '.ruff.toml', '.git' },
    on_attach = function(client, bufnr)
        -- 每个 buffer 独立 augroup，避免重复注册
        local group = vim.api.nvim_create_augroup('user-ruff-' .. bufnr, { clear = true })
        vim.api.nvim_create_autocmd('BufWritePre', {
            group = group,
            buffer = bufnr,
            callback = function()
                organize_imports(client, bufnr)
                -- 整理导入后再格式化（settings.lua 已对 ruff 跳过格式化）
                if client:supports_method('textDocument/formatting', bufnr) then
                    vim.lsp.buf.format { bufnr = bufnr, id = client.id, timeout_ms = 1000 }
                end
            end,
        })
    end,
}
