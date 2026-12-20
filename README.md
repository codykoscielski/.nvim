# NEOVIM, there are many others, but this is mine.

Neovim 0.13 config for Go, PHP/Laravel/Blade, Docker/Podman and Compose.
Plugins are managed by [lazy.nvim](https://github.com/folke/lazy.nvim), language tools by Mason.

## System requirements

Already installed for this user (in `~/.local/bin`): `nvim` 0.13, `rg`, `fd`,
`tree-sitter` (npm global), `lazygit`, `lazydocker`.

Needs `sudo`:

```bash
# clipboard (Wayland), PHP + Composer (pint, phpstan, laravel.nvim, neotest-pest), Podman
sudo apt install wl-clipboard php8.3-cli php8.3-mbstring php8.3-xml php8.3-curl php8.3-zip php8.3-sqlite3 php8.3-mysql php8.3-intl php8.3-bcmath composer podman podman-compose
```

Using Podman with lazydocker and the Docker tooling:

```bash
systemctl --user enable --now podman.socket
export DOCKER_HOST=unix://$XDG_RUNTIME_DIR/podman/podman.sock   # put in ~/.zshrc
```

First run: `:LspCopilotSignIn` to sign in to GitHub Copilot.

## What's in it

| Area | Tools |
| --- | --- |
| Go | gopls (gofumpt, staticcheck, inlay hints, codelens), golangci-lint, goimports, gopher.nvim, delve, neotest-golang, templ |
| PHP / Laravel | intelephense, laravel-ls, laravel.nvim (artisan, routes, make, tinker, hub, `gf`), pint / php-cs-fixer, phpstan, Xdebug, neotest-pest / phpunit |
| Blade | tree-sitter-blade, blade-formatter, html / emmet / tailwind LSPs, laravel-ls |
| Docker / Podman | docker-language-server (Dockerfile, Compose, Bake), hadolint, lazydocker, yamlls with Compose schemas |
| Web | vtsls, tailwindcss, html, cssls, emmet, prettierd, auto-closing tags |
| Misc | jsonls / yamlls + SchemaStore, bashls + shellcheck + shfmt, taplo, lua_ls + lazydev |
| Editor | blink.cmp, Copilot (native inline ghost text), snacks.nvim (picker, dashboard, lazygit, terminal), neo-tree, treesitter (`main`), trouble, flash, surround, gitsigns, fugitive, dadbod (DB UI), kulala (HTTP client) |

Formatting runs on save (`:FormatToggle` or `<leader>tf` to turn it off, `:FormatToggle!` for one buffer).

## Keymaps (leader = space)

| Keys | Action |
| --- | --- |
| `<leader>ff` `fg` `fb` `fh` `fr` `fw` | files, grep, buffers, help, recent, grep word |
| `<leader><space>` | smart find |
| `<leader>n` / `<leader>N` / `<leader>b` | neo-tree reveal / close / buffers |
| `gd` `gr` `gI` `gD` `<leader>D` | definition, references, implementation, declaration, type |
| `K`, `<leader>rn`, `<leader>ca` | hover, rename, code action |
| `<leader>ds` / `<leader>ws` | document / workspace symbols |
| `<leader>f` | format buffer |
| `<Tab>` (insert) | accept completion → accept Copilot → next snippet field |
| `<leader>gg` `gs` `gb` `gh` `gr` `gp` | lazygit, fugitive, blame, stage/reset/preview hunk |
| `<leader>G…` | Go: `j`/`y`/`d` add struct tags, `e` iferr, `i` impl, `t` gen test, `m` mod tidy |
| `<leader>l…` | Laravel: `l` picker, `a` artisan, `r` routes, `m` make, `u` hub, `e` env (local/Sail/Docker), `v` view finder |
| `<leader>T…` | Tests: `n` nearest, `f` file, `a` all, `l` last, `d` debug, `s` summary, `o` output, `w` watch |
| `<leader>d…` | Debug: `b` breakpoint, `c` continue, `i`/`o`/`O` step, `u` UI, `t` stop, `g` Go test |
| `<leader>od` / `ob` / `ot` | lazydocker, database UI, terminal |
| `<leader>R…` | HTTP requests in `.http` files: `s` send, `a` send all, `e` env |
| `<leader>t…` | toggles: `t` trouble, `h` inlay hints, `f` format-on-save, `s` spell, `w` wrap, `d` diagnostics |
| `<leader>x…` | trouble lists |
| `s` / `S` | flash jump / flash treesitter |
| `<leader>u` | undotree |
| `<leader>?` | all buffer keymaps (which-key) |
