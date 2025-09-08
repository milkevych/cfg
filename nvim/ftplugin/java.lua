local jdtls = require("jdtls")
local jdtls_bin = vim.fn.stdpath("data") .. "/mason/bin/jdtls"
local root_dir = vim.fs.dirname(vim.fs.find({'gradlew', '.git', 'mvnw'}, {upward = true})[1])
local workspace_dir = vim.fn.stdpath("cache") .. "/jdtls-workspace/" .. vim.fn.fnamemodify(root_dir, ":p:h:t")
local config = {
  cmd = { jdtls_bin, "-data", workspace_dir },
  root_dir = root_dir,
  settings = { java = {} },
  init_options = { bundles = {} },
  settings = {
    java = {
      import = {
        gradle = {
          wrapper = {
            checksums = {
              {
                sha256 = "7d3a4ac4de1c32b59bc6a4eb8ecb8e612ccd0cf1ae1e99f66902da64df296172",
                allowed = true,
              },
            },
          },
        },
      },
    },
  }
}
jdtls.start_or_attach(config)

