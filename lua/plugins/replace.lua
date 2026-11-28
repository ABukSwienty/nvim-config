vim.pack.add({
  { src = 'https://github.com/MagicDuck/grug-far.nvim', version = vim.version.range('^1') },
})

require('grug-far').setup({
  -- grug-far only has split options; this opens a centered float instead
  windowCreationCommand = 'lua vim.api.nvim_open_win(0, true, {'
    .. 'relative = "editor", border = "rounded",'
    .. 'width = math.floor(vim.o.columns * 0.8), height = math.floor(vim.o.lines * 0.8),'
    .. 'row = math.floor(vim.o.lines * 0.1), col = math.floor(vim.o.columns * 0.1) })',
  -- Pre-filled (visible, editable) Files Filter excludes; delete lines in the panel to search them
  prefills = {
    filesFilter = table.concat({
      '!**/node_modules/**',
      '!**/dist/**',
      '!**/build/**',
      '!**/.next/**',
      '!**/coverage/**',
      '!*.lock',
      '!package-lock.json',
      '!pnpm-lock.yaml',
      '!*.min.{js,css}',
      '!*.map',
    }, '\n'),
  },
})

vim.keymap.set('n', '<leader>sr', '<cmd>GrugFar<CR>', { desc = 'Search and replace (project)' })
