local lsp_installer = require 'nvim-lsp-installer'
local function on_attach(client, bufnr)
    -- Set up buffer-local keymaps (vim.api.nvim_buf_set_keymap()), etc.
    local opts = { noremap = true, silent = true }
    vim.api.nvim_buf_set_keymap(bufnr, "n", "gD", "<cmd>lua vim.lsp.buf.declaration()<CR>", opts)
    vim.api.nvim_buf_set_keymap(bufnr, "n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>", opts)
    require 'lsp_signature'.on_attach({
        bind = true,
        floating_window_above_cur_line = true,
        max_width = 120,
        hi_parameter = 'Cursor',
        hint_enable = false,
        handler_opts = {
            border = 'single'
        }
    }, bufnr)
end

