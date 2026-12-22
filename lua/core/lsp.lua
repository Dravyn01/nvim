require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = {
    -- "jdtls",
    -- "gopls",
    "rust_analyzer",
    "lua_ls",
    "clangd",
    "ts_ls",
    "html",
    "emmet_ls",
    --"basedpyright",
    "pyright",
    "ruff",
    "powershell_es",
  },
})

local ok, cmp_lsp = pcall(require, "cmp_nvim_lsp")
if ok then
  vim.lsp.config("*", { capabilities = cmp_lsp.default_capabilities() })
end

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local function map(keys, fn, desc)
      vim.keymap.set("n", keys, fn, { buffer = ev.buf, desc = desc })
    end
    local tb = require("telescope.builtin")

    map("gd", vim.lsp.buf.definition, "ไปที่นิยาม")
    map("<C-LeftMouse>", vim.lsp.buf.definition, "ไปที่นิยาม (ctrl+click)")
    map("gr", tb.lsp_references, "หาจุดที่ถูกใช้")
    map("gi", vim.lsp.buf.implementation, "ไปที่ implementation")
    map("gy", vim.lsp.buf.type_definition, "ไปที่ type definition")
    map("K", vim.lsp.buf.hover, "ดูข้อมูล")
    map("<leader>rn", vim.lsp.buf.rename, "Rename")
    map("<leader>ca", vim.lsp.buf.code_action, "Code action")

    -- inlay hints (let a: i32 = 10; same VS Code)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method("textDocument/inlayHint") then
      vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
      map("<leader>th", function()
        local on = vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf })
        vim.lsp.inlay_hint.enable(not on, { bufnr = ev.buf })
      end, "Toggle inlay hints")
    end
  end,
})

-- Lua lsp for neovim
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      diagnostics = { globals = { "vim" } },
      workspace = {
        library = { vim.env.VIMRUNTIME },
        checkThirdParty = false,
      },
      hint = { enable = true }, -- inlay hints for lua
    },
  },
})

-- clangd: use your existing MSYS2 installation
vim.lsp.config("clangd", {
  cmd = { "C:/msys64/ucrt64/bin/clangd.exe", "--background-index", "--clang-tidy" },
})

-- rust settings
vim.lsp.config("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      inlayHints = {
        typeHints = { enable = true },      -- let a: i32 same vscode
        parameterHints = { enable = true }, -- parameter names - fn(body: user_data) {}
        chainingHints = { enable = true },
        closingBraceHints = { enable = true, minLines = 25 },
      },
      check = { command = "clippy" },
    },
  },
})

-- typescript inlay hints
vim.lsp.config("ts_ls", {
  settings = {
    typescript = {
      inlayHints = {
        includeInlayVariableTypeHints = true,
        includeInlayParameterNameHints = "literals",
        includeInlayFunctionLikeReturnTypeHints = true,
      },
    },
  },
})

-- python settings
vim.lsp.config("ruff", {})
vim.lsp.config("pyright", {
  settings = {
    pyright = { disableOrganizeImports = true },
    python = { analysis = { ignore = { "*" }, typeCheckingMode = "off" } }
  },
})

vim.lsp.enable({
  "lua_ls",
  "clangd",
  "ts_ls",
  "html",
  "emmet_ls",
  -- "basedpyright",
  "pyright",
  "ruff",
  "powershell_es",
  "rust_analyzer",
})
