local map = vim.keymap.set
local opts = { noremap = true, silent = true }
local diga = vim.diagnostic

local function o(desc)
  return vim.tbl_extend("force", opts, { desc = desc })
end

map("n", ";", ":", opts)

map("n", "<leader>w", ":w<CR>", o("Save"))
map("n", "<leader>q", ":q<CR>", o("Quit"))
map("n", "<leader>o", ":NvimTreeToggle<CR>", o("Toggle tree"))

-- telescope
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", o("Find files"))
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", o("Grep ในโปรเจกต์"))
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>", o("show buffers"))
map("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>", o("show old files"))

-- nvim tree
map("n", "<leader>o", "<cmd>Neotree toggle<cr>", o("Explorer"))

map("n", "<S-h>", "<cmd>BufferLineCyclePrev<cr>", o("prev tab"))
map("n", "<S-l>", "<cmd>BufferLineCycleNext<cr>", o("next tab"))
map("n", "<leader>x", "<cmd>bprevious | bdelete #<cr>", o("close tab"))
map("n", "<leader>bp", "<cmd>BufferLinePick<cr>", o("choose tab"))

-- jump to error
map("n", "<F8>", function()
  diga.jump({ count = 1, float = true })
end, { desc = "Next diagnostic" })

map("n", "<S-F8>", function()
  diga.jump({ count = 1, float = true })
end, { desc = "Next diagnostic" })

map("n", "<leader>e", function()
  diga.jump({ count = 1, severity = diga.severity.ERROR, float = true })
end, { desc = "Next Error" })

vim.o.updatetime = 250

-- show error when cursor at error line
vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    vim.diagnostic.open_float(nil, { focus = false, scope = "cursor" })
  end
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local function _map(keys, fn, desc)
      vim.keymap.set("n", keys, fn, { buffer = ev.buf, desc = desc })
    end

    _map("gd", vim.lsp.buf.definition, "go to definition")
    _map("gi", vim.lsp.buf.implementation, "show implementations")
    _map("K", vim.lsp.buf.hover, "check info")
    _map("<leader>rn", vim.lsp.buf.rename, "Rename")
    _map("<leader>ca", vim.lsp.buf.code_action, "Code action")

    -- inlay hints (let a: i32 = 10; same VS Code)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method("textDocument/inlayHint") then
      vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
      _map("<leader>th", function()
        local on = vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf })
        vim.lsp.inlay_hint.enable(not on, { bufnr = ev.buf })
      end, "Toggle inlay hints")
    end
  end,
})
