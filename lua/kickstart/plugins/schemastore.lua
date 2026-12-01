vim.pack.add({ 'https://github.com/b0o/schemastore.nvim' })

-- Pick the version that matches your cluster's Kubernetes version
local k8s = 'https://raw.githubusercontent.com/yannh/kubernetes-json-schema/master/v1.31.0-standalone-strict/all.json'

vim.lsp.config('jsonls', {
  settings = {
    json = {
      schemas = require('schemastore').json.schemas(),
      validate = { enable = true },
    },
  },
})

vim.lsp.config('yamlls', {
  settings = {
    yaml = {
      validate = true,
      schemaStore = { enable = false, url = '' }, -- schemastore.nvim supplies the catalogue instead
      schemas = vim.tbl_extend('force', require('schemastore').yaml.schemas(), {
        [k8s] = { 'k8s/**/*.yaml', 'manifests/**/*.yaml', 'deploy/**/*.yaml' },
      }),
    },
  },
})

vim.lsp.enable({ 'jsonls', 'yamlls' })
