return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      prolog_lsp = {
        cmd = {
          "swipl",
          -- lsp_server plus fixes for its bugs (see the file)
          "-g", "consult('" .. vim.fn.stdpath("config") .. "/prolog/lsp_live.pl')",
          "-g", "lsp_server:main",
          "-t", "halt",
          "--", "stdio",
        },
        on_init = function(client)
          -- Send the whole buffer on each change: lsp_server's incremental edit
          -- tracking starts from the file on disk, so it breaks on unsaved files
          client.server_capabilities.textDocumentSync.change = vim.lsp.protocol.TextDocumentSyncKind.Full
        end,
        filetypes = { "prolog" },
        root_markers = { "pack.pl", ".git" },
      },
    },
  },
  init = function()
    -- lsp_server's formatter reads the file from disk, not the buffer, so
    -- format-on-save replaces your unsaved text with the stale file content
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "prolog",
      callback = function(args)
        vim.b[args.buf].autoformat = false
      end,
    })
    -- .pl is otherwise detected as perl
    vim.filetype.add({ extension = { pl = "prolog", pro = "prolog" } })
  end,
}
