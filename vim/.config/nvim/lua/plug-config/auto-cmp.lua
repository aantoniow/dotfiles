local kind_icons = {
    Class = "ﴯ",
    Color = "",
    Constant = "",
    Constructor = "",
    Enum = "",
    EnumMember = "",
    Event = "",
    Field = "",
    File = "",
    Folder = "",
    Function = "",
    Interface = "",
    Keyword = "",
    Method = "",
    Module = "",
    Operator = "",
    Property = "ﰠ",
    Reference = "",
    Snippet = "",
    Struct = "",
    Text = "",
    TypeParameter = "",
    Unit = "",
    Value = "",
    Variable = "",
}

local cmp = require 'cmp'
cmp.setup({
    snippet = {
        expand = function(args)
            -- For `vsnip`, uncomment the following.
            -- vim.fn["vsnip#anonymous"](args.body)
            -- For `luasnip`, uncomment the following.
            -- require('luasnip').lsp_expand(args.body)
            -- For snippy, uncomment the following.
            -- require('snippy').expand_snippet(args.body)
            -- For `ultisnips`
            vim.fn["UltiSnips#Anon"](args.body)
        end,
    },

    window = {
	    completion = cmp.config.window.bordered({
		    max_width = 55,
		    max_height = 12,
	    }),
	    documentation = cmp.config.window.bordered({
		    max_width = 80,
		    max_height = 20,
	    }),
    },

    formatting = {
        fields = { "kind", "abbr", "menu" },
        format = function(entry, vim_item)
            -- Kind icons
            vim_item.kind = string.format("%s %s", kind_icons[vim_item.kind], vim_item.kind) --Concatonate the icons with name of the item-kind
            vim_item.menu = ({
                nvim_lsp = "[LSP-haha]",
                spell = "[Spell]",
                zsh = "[Zsh]",
                buffer = "[Buf]",
                ultisnips = "[Snip]",
                nvim_lua = "[Lua]",
                path = "[Path]",
                cmdline = "[Cmd]"
            })[entry.source.name]
            return vim_item
        end,
    },
    mapping = {
        ['<C-n>'] = cmp.mapping(cmp.mapping.select_next_item(), { 'i', 'c' }),
        ['<C-p>'] = cmp.mapping(cmp.mapping.select_prev_item(), { 'i', 'c' }),
        ['<C-M-k>'] = cmp.mapping(cmp.mapping.scroll_docs(-4), { 'i', 'c' }),
        ['<C-M-j>'] = cmp.mapping(cmp.mapping.scroll_docs(4), { 'i', 'c' }),
        ['<C-Space>'] = cmp.mapping(cmp.mapping.complete(), { 'i', 'c' }),
        ['<C-y>'] = cmp.config.disable,
        ['<C-e>'] = cmp.mapping({
            i = cmp.mapping.abort(),
            c = cmp.mapping.close(),
        }),
        ['<CR>'] = cmp.mapping.confirm({ select = false }),
    },
    completion = {
        keyword_length = 2,
    },
    matching = {
        disallow_fuzzy_matching = false,
    },
  sources = cmp.config.sources({
    { name = "nvim_lsp" },
    { name = "ultisnips" },
  }, {
    { name = "buffer" },
    { name = "path" },
  }),
})

vim.cmd [[
let g:UltiSnipsJumpForwardTrigger='<Tab>'
let g:UltiSnipsJumpBackwardTrigger='<S-Tab>'
]]

-- cmd completition
cmp.setup.cmdline(':', {
  sources = cmp.config.sources({
    { name = 'path' },
    { name = 'cmdline' },
  })
})

cmp.setup.cmdline('/', {
  sources = {
    { name = 'buffer' },
  }
})