# My Neovim Config

## Cheat sheet

Leader is `<Space>` — pause after it (or any prefix) and which-key shows everything available. These are the daily drivers:

| Keys | Action |
|---|---|
| `<Space>sf` | find file |
| `<Space>sg` | grep the project |
| `<Space><Space>` | switch between open buffers |
| `<C-t>` | toggle file tree (`\` reveals current file) |
| `grd` | go to definition |
| `grD` | go to definition in a new tab (`gt`/`gT` to switch tabs — `<C-o>` won't cross tabs) |
| `<C-o>` / `<C-i>` | jump back / forward through the jumplist — how you return after a `grd` (`:jumps` lists it) |
| `<C-^>` | toggle to the previously edited file |
| `grr` | find references |
| `grn` | rename symbol |
| `gra` | code action |
| `<Space>f` | format buffer |
| `<Tab>` or `<CR>` | accept completion (`<C-e>` to dismiss) |
| `ciq` / `cib` | change inside quotes / brackets (works from anywhere on the line) |
| `saiw)` / `sd'` | surround word with `()` / delete surrounding quotes |
| `<C-w>v` | open a vertical split (then `<Space>sf` to pick its file) |
| `<C-w>q` | close current split (`<C-w>o` closes all others) |
| `<C-h/j/k/l>` | move between splits |
| `<Esc>` | clear search highlight |

Maintenance: `:Lazy update` for plugins, `:Mason` + `U` for language servers/tools, `:checkhealth` when something's off.

---

This config is based on [kickstart.nvim](https://github.com/nvim-community/kickstart.nvim) — a single-file starting point for Neovim, not a full distribution. Almost everything lives in one heavily-commented `init.lua`, which is worth reading top to bottom (the comments explain each piece and point to relevant `:help` pages).

## Layout

```
init.lua              -- everything: options, keymaps, plugin setup
lazy-lock.json        -- pinned plugin versions (managed by lazy.nvim)
.stylua.toml          -- formatting rules for the Lua code in this config
lua/kickstart/        -- optional kickstart extras — lint.lua (oxlint) and neo-tree.lua are loaded; the rest (debug, autopairs, etc.) are off
lua/custom/plugins/   -- place for your own plugin specs — currently NOT loaded (the import line in init.lua is commented out)
```

## Plugins

- **Plugin manager** — [lazy.nvim](https://github.com/folke/lazy.nvim): installs and loads everything else, pins versions in `lazy-lock.json`
- **Fuzzy finding** — [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim): search files, project-wide grep, buffers, help, and more
- **Keymap discovery** — [which-key.nvim](https://github.com/folke/which-key.nvim): pause mid-keypress and a menu shows what can come next
- **LSP config** — [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig): go-to-definition, references, rename, diagnostics via language servers (`lua_ls`, `ts_ls`, `denols` — the last two are scoped by project markers so they never fight over JS/TS files)
- **Tool installer** — [mason.nvim](https://github.com/mason-org/mason.nvim): auto-installs the language servers, formatters, and linters above
- **Completion** — [blink.cmp](https://github.com/saghen/blink.cmp): as-you-type autocompletion and signature help, with [LuaSnip](https://github.com/L3MON4D3/LuaSnip) for snippets
- **Formatting** — [conform.nvim](https://github.com/stevearc/conform.nvim): format on save (`stylua` for Lua, `bun fmt` for JS/TS in projects with a `bunfig.toml`, otherwise `oxfmt`; project-local binaries preferred)
- **Linting** — [nvim-lint](https://github.com/mfussenegger/nvim-lint): runs `oxlint` on JS/TS and shows results as diagnostics
- **File explorer** — [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim): sidebar file tree with git status (the NERDTree of Neovim)
- **Syntax** — [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter): structure-aware highlighting and indentation (uses the new `main` branch, so most online tutorials show an older, incompatible setup style)
- **LSP progress** — [fidget.nvim](https://github.com/j-hui/fidget.nvim): unobtrusive language-server status spinner
- **Lua dev** — [lazydev.nvim](https://github.com/folke/lazydev.nvim): completion and docs for the Neovim API when editing this config
- **Git signs** — [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim): change markers in the gutter
- **Text objects** — mini.ai ([mini.nvim](https://github.com/echasnovski/mini.nvim)): smarter around/inside selections that work across lines
- **Surround** — mini.surround: add, delete, or replace surrounding brackets and quotes
- **Statusline** — mini.statusline: the status bar at the bottom
- **Todo highlights** — [todo-comments.nvim](https://github.com/folke/todo-comments.nvim): highlights `TODO:`, `NOTE:`, `FIXME:` in comments
- **Markdown** — [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim): pretty in-buffer rendering of markdown files
- **Indent detection** — [guess-indent.nvim](https://github.com/NMAC427/guess-indent.nvim): matches each file's existing indent style
- **Colorscheme** — [tokyonight.nvim](https://github.com/folke/tokyonight.nvim): the theme (`tokyonight-night` variant)

## Settings that differ from vim defaults

- 4-space indentation (`tabstop`/`shiftwidth` = 4, spaces not tabs)
- System clipboard is shared (`clipboard = unnamedplus`) — `y` and `p` use the OS clipboard
- Persistent undo across sessions (`undofile`)
- Smart-case search: case-insensitive unless you type a capital
- Live preview of `:s` substitutions as you type (`inccommand = split`)
- Yanked text flashes briefly so you can see what you copied
- `<C-h/j/k/l>` moves between splits (no `<C-w>` prefix needed)
- `<Esc>` clears search highlighting
- `<Esc><Esc>` exits terminal mode in `:terminal`
- `vim.g.have_nerd_font = false` — flip this to `true` in `init.lua` if you install a [Nerd Font](https://www.nerdfonts.com/) to get nicer icons everywhere

## Useful commands

- `:Tutor` — the built-in Neovim tutorial
- `:checkhealth` — diagnose problems with the config or dependencies
- `:Lazy` — plugin manager UI
- `:Mason` — LSP/tool installer UI

## Adding your own stuff

Two options, per the kickstart philosophy:

1. Edit `init.lua` directly — add plugin specs to the `require('lazy').setup({...})` list.
2. Uncomment `{ import = 'custom.plugins' }` near the bottom of `init.lua`, then add plugin spec files under `lua/custom/plugins/`.

There are also ready-made optional plugins in `kickstart/plugins/` (debugger, autopairs, indent guides) — enable them by uncommenting the corresponding `require 'kickstart.plugins.…'` lines in `init.lua`. Linting (`lint.lua`, configured for oxlint) and the file tree (`neo-tree.lua`) are already enabled.
