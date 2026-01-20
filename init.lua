local set = vim.opt
set.autoindent = true
set.number = true
set.expandtab = true
set.tabstop=2
set.softtabstop=2
set.backspace = '2'
set.belloff='all'
set.syntax = 'on'

vim.keymap.set('i', 'jj', '<ESC>', { silent = true, noremap = true })
vim.keymap.set('n', 'T', ':NERDTree<CR>', { silent = true, noremap = true })
vim.keymap.set('n', '<C-p>', ':Files<CR>', { silent = true, noremap = true })
vim.keymap.set('n', '<C-g>', ':GFiles<CR>', { silent = true, noremap = true })


vim.g.ruby_host_prog = '/Users/kantarow/.rbenv/versions/3.2.3/bin/neovim-ruby-host'

local Plug = vim.fn['plug#']
vim.call('plug#begin')

-- List your plugins here
Plug 'preservim/nerdtree'
Plug 'github/copilot.vim'
Plug 'sheerun/vim-polyglot'
Plug 'lambdalisue/vim-gin'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'

-- color scheme
Plug 'sonph/onehalf'
Plug 'sainnhe/everforest'
Plug 'rakr/vim-one'

-- finder
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'

-- LSP setting
Plug 'williamboman/mason.nvim'
Plug 'williamboman/mason-lspconfig.nvim'
Plug 'neovim/nvim-lspconfig'

-- Completion plugins
Plug 'hrsh7th/nvim-cmp'
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path'
Plug 'L3MON4D3/LuaSnip'
Plug 'saadparwaiz1/cmp_luasnip'

vim.call('plug#end')

-- LSP keymaps
local on_attach = function(client, bufnr)
  local opts = { noremap = true, silent = true, buffer = bufnr }

  -- Navigate
  vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)           -- 定義ジャンプ
  vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)          -- 宣言ジャンプ
  vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)       -- 実装ジャンプ
  vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)           -- 参照検索
  vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)                 -- ホバー情報

  -- Diagnostics
  vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, opts)         -- 前のエラー
  vim.keymap.set('n', ']d', vim.diagnostic.goto_next, opts)         -- 次のエラー
  vim.keymap.set('n', '<space>d', vim.diagnostic.open_float, opts)  -- エラー詳細

  -- Code actions
  vim.keymap.set('n', '<space>ca', vim.lsp.buf.code_action, opts)   -- コードアクション
  vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, opts)        -- リネーム
  vim.keymap.set('n', '<space>f', vim.lsp.buf.format, opts)         -- フォーマット
end

-- Setup nvim-cmp for completion
local cmp_ok, cmp = pcall(require, 'cmp')
local luasnip_ok, luasnip = pcall(require, 'luasnip')

if cmp_ok and luasnip_ok then
  cmp.setup({
    snippet = {
      expand = function(args)
        luasnip.lsp_expand(args.body)
      end,
    },
    mapping = cmp.mapping.preset.insert({
      ['<C-b>'] = cmp.mapping.scroll_docs(-4),
      ['<C-f>'] = cmp.mapping.scroll_docs(4),
      ['<C-Space>'] = cmp.mapping.complete(),
      ['<C-e>'] = cmp.mapping.abort(),
      ['<CR>'] = cmp.mapping.confirm({ select = true }),
      ['<Tab>'] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_next_item()
        elseif luasnip.expand_or_jumpable() then
          luasnip.expand_or_jump()
        else
          fallback()
        end
      end, { 'i', 's' }),
      ['<S-Tab>'] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_prev_item()
        elseif luasnip.jumpable(-1) then
          luasnip.jump(-1)
        else
          fallback()
        end
      end, { 'i', 's' }),
    }),
    sources = cmp.config.sources({
      { name = 'nvim_lsp' },
      { name = 'luasnip' },
    }, {
      { name = 'buffer' },
      { name = 'path' },
    })
  })
end

-- LSP capabilities
local capabilities = vim.lsp.protocol.make_client_capabilities()
local cmp_nvim_lsp_ok, cmp_nvim_lsp = pcall(require, 'cmp_nvim_lsp')
if cmp_nvim_lsp_ok then
  capabilities = cmp_nvim_lsp.default_capabilities()
end

-- Mason Ruby LSP setting
local mason_ok, mason = pcall(require, "mason")
if mason_ok then
  mason.setup()
end

local mason_lspconfig_ok, mason_lspconfig = pcall(require, "mason-lspconfig")
if mason_lspconfig_ok then
  local servers = {
    ruby_lsp = {},
    rubocop = {},
  }

  mason_lspconfig.setup {
    ensure_installed = vim.tbl_keys(servers),
  }

  mason_lspconfig.setup_handlers {
    function(server_name)
      require("lspconfig")[server_name].setup {
        capabilities = capabilities,
        on_attach = on_attach,
        settings = servers[server_name],
        filetypes = (servers[server_name] or {}).filetypes,
      }
    end
  }
end
-- END

vim.cmd[[colorscheme one]]
set.background = 'dark'
vim.g.airline_theme='one'


vim.g.lsp_settings_filetype_ruby = {'ruby-lsp'}
vim.g['airline#extensions#tabline#enabled'] = 1

-- Ruby specific settings
vim.api.nvim_create_autocmd("FileType", {
  pattern = "ruby",
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
    vim.opt_local.expandtab = true
  end,
})

-- Diagnostic settings
vim.diagnostic.config({
  virtual_text = true,
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
})

-- Diagnostic signs
local signs = { Error = "✖", Warn = "⚠", Hint = "➤", Info = "ℹ" }
for type, icon in pairs(signs) do
  local hl = "DiagnosticSign" .. type
  vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
end

