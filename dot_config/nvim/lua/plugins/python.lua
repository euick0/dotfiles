return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      basedpyright = {
        settings = {
          -- Without this, basedpyright uses the first python3 on PATH, which is
          -- macOS's 3.9 and flags 3.10+ syntax like `int | None` as errors.
          -- Only on the Mac: elsewhere (WSL) the path doesn't exist, so keep the default
          python = {
            pythonPath = vim.fn.executable("/opt/homebrew/bin/python3") == 1 and "/opt/homebrew/bin/python3" or nil,
          },
          basedpyright = {
            analysis = {
              -- same strictness as pyright, basedpyright's default is much noisier
              typeCheckingMode = "standard",
              inlayHints = {
                variableTypes = true,
                functionReturnTypes = true,
                callArgumentNames = true,
                genericTypes = false,
              },
            },
          },
        },
      },
    },
  },
}
