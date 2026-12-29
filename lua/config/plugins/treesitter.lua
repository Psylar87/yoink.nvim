return {
  {
    'nvim-treesitter/nvim-treesitter',
    -- This configuration uses the legacy module API, not the main-branch rewrite.
    branch = 'master',
    build = ':TSUpdate',
    lazy = false,
    dependencies = {
      { 'nvim-treesitter/nvim-treesitter-textobjects', branch = 'master' },
      'windwp/nvim-ts-autotag',
      {
        'JoosepAlviste/nvim-ts-context-commentstring',
        enabled = vim.fn.has 'nvim-0.12' == 0,
      },
    },
    config = function(_, opts)
      -- The legacy installer passes --no-bindings even on CLIs that removed it.
      if vim.fn.executable 'tree-sitter' == 1 then
        local help = vim.system({ 'tree-sitter', 'generate', '--help' }, { text = true }):wait(1000)
        local flags = help.stdout or ''
        if help.code == 0 and flags:find('--abi', 1, true) and not flags:find('--no-bindings', 1, true) then
          require('nvim-treesitter.install').ts_generate_args = { 'generate', '--abi', vim.treesitter.language_version }
        end
      end

      require('nvim-treesitter.configs').setup(opts)
    end,
    opts = function()
      local nvim_012_or_newer = vim.fn.has 'nvim-0.12' == 1

      return {
        ensure_installed = {
          'bash',
          'c',
          'html',
          'javascript',
          'json',
          'lua',
          'markdown',
          'markdown_inline',
          'python',
          'query',
          'regex',
          'tsx',
          'typescript',
          'vim',
          'yaml',
          'rust',
          'go',
        },
        sync_install = false,
        highlight = {
          enable = true,
          disable = nvim_012_or_newer and { 'markdown', 'markdown_inline' } or {},
          additional_vim_regex_highlighting = { 'ruby', 'markdown' },
        },
        indent = { enable = true, disable = { 'ruby', 'python' } },
        autotag = { enable = true },
        context_commentstring = { enable = not nvim_012_or_newer },
        incremental_selection = {
          enable = true,
          keymaps = {
            init_selection = '<C-space>',
            node_incremental = '<C-space>',
            scope_incremental = '<C-s>',
            node_decremental = '<C-backspace>',
          },
        },
        textobjects = {
          select = {
            enable = true,
            lookahead = true,
            keymaps = {
              ['af'] = '@function.outer',
              ['if'] = '@function.inner',
              ['ac'] = '@class.outer',
              ['ic'] = '@class.inner',
            },
          },
          move = {
            enable = true,
            set_jumps = true,
            goto_next_start = {
              [']m'] = '@function.outer',
              [']]'] = '@class.outer',
            },
            goto_next_end = {
              [']M'] = '@function.outer',
              [']['] = '@class.outer',
            },
            goto_previous_start = {
              ['[m'] = '@function.outer',
              ['[['] = '@class.outer',
            },
            goto_previous_end = {
              ['[M'] = '@function.outer',
              ['[]'] = '@class.outer',
            },
          },
        },
      }
    end,
  },
}
