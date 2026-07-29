return {

  { -- Linting
    'mfussenegger/nvim-lint',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      local lint = require 'lint'

      -- Prefer the project's own oxlint (the version CI runs); fall back to PATH (e.g. Mason's).
      lint.linters.oxlint.cmd = function()
        local local_bin = vim.fs.find('node_modules/.bin/oxlint', {
          upward = true,
          path = vim.fs.dirname(vim.api.nvim_buf_get_name(0)),
          stop = vim.env.HOME,
        })[1]
        return local_bin or 'oxlint'
      end

      lint.linters_by_ft = {
        javascript = { 'oxlint' },
        javascriptreact = { 'oxlint' },
        typescript = { 'oxlint' },
        typescriptreact = { 'oxlint' },
      }

      -- To allow other plugins to add linters to require('lint').linters_by_ft,
      -- instead set linters_by_ft like this:
      -- lint.linters_by_ft = lint.linters_by_ft or {}
      -- lint.linters_by_ft['markdown'] = { 'markdownlint' }
      --
      -- However, note that this will enable a set of default linters,
      -- which will cause errors unless these tools are available:
      -- {
      --   clojure = { "clj-kondo" },
      --   dockerfile = { "hadolint" },
      --   inko = { "inko" },
      --   janet = { "janet" },
      --   json = { "jsonlint" },
      --   markdown = { "vale" },
      --   rst = { "vale" },
      --   ruby = { "ruby" },
      --   terraform = { "tflint" },
      --   text = { "vale" }
      -- }
      --
      -- You can disable the default linters by setting their filetypes to nil:
      -- lint.linters_by_ft['clojure'] = nil
      -- lint.linters_by_ft['dockerfile'] = nil
      -- lint.linters_by_ft['inko'] = nil
      -- lint.linters_by_ft['janet'] = nil
      -- lint.linters_by_ft['json'] = nil
      -- lint.linters_by_ft['markdown'] = nil
      -- lint.linters_by_ft['rst'] = nil
      -- lint.linters_by_ft['ruby'] = nil
      -- lint.linters_by_ft['terraform'] = nil
      -- lint.linters_by_ft['text'] = nil

      -- Create autocommand which carries out the actual linting
      -- on the specified events.
      local lint_augroup = vim.api.nvim_create_augroup('lint', { clear = true })
      vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
        group = lint_augroup,
        callback = function()
          -- Only run the linter in buffers that you can modify in order to
          -- avoid superfluous noise, notably within the handy LSP pop-ups that
          -- describe the hovered symbol using Markdown.
          if vim.bo.modifiable then
            -- Skip linters whose executable can't be found, instead of erroring (ENOENT)
            local names = lint.linters_by_ft[vim.bo.filetype] or {}
            names = vim.tbl_filter(function(name)
              local cmd = lint.linters[name].cmd
              if type(cmd) == 'function' then
                cmd = cmd()
              end
              return vim.fn.executable(cmd) == 1
            end, names)
            -- Use the project's oxlint config if there is one (also matches the
            -- non-dotted `oxlintrc.json` some repos use with an explicit -c in CI)
            if vim.tbl_contains(names, 'oxlint') then
              local conf = vim.fs.find({ '.oxlintrc.json', 'oxlintrc.json' }, {
                upward = true,
                path = vim.fs.dirname(vim.api.nvim_buf_get_name(0)),
                stop = vim.env.HOME,
              })[1]
              lint.linters.oxlint.args = conf and { '--format', 'github', '-c', conf } or { '--format', 'github' }
            end
            lint.try_lint(names)
          end
        end,
      })
    end,
  },
}
