# AGENTS.md

Personal Neovim config. Everything lives in one file, `init.lua`; there is no build, test suite or CI.

## Files

- `init.lua`: the whole config, in order: plugins, options, plugin globals, keymaps, autocommands, custom commands.
- `autoload/plug.vim`: vendored [vim-plug](https://github.com/junegunn/vim-plug). Don't edit it by hand.
- `install.sh`: copies `init.lua` and `plug.vim` into `~/.config/nvim`.

## This checkout can be the live config

On the author's machine `~/.config/nvim` is a symlink to this repo, so every edit to `init.lua` applies the next time Neovim starts. Run the syntax check below before finishing.

`install.sh` is for machines without the symlink: it overwrites the files in `~/.config/nvim` without a backup. Only run it when asked, and compare first:

```shell
ls -ld ~/.config/nvim
diff init.lua ~/.config/nvim/init.lua
```

## Checking a change

Syntax only, from the repo root (doesn't load plugins or run the config):

```shell
nvim --clean --headless -c 'lua local _, e = loadfile("init.lua"); print(e or "syntax ok")' -c 'qa'
```

To load it for real, use `nvim -u init.lua`. This uses the plugins already installed on the machine. After changing the plugin list, `:PlugInstall` is needed; `:PlugClean` deletes plugin directories, so leave that to the user.

## Conventions

- Keep a single `init.lua`, with vim-plug as the plugin manager. Don't split it into modules or migrate to another manager unless asked.
- 2-space indent. Options go through the local `opt`, keymaps through `vim.keymap.set`, commands through `vim.api.nvim_create_user_command`.
- Autocommands go in a named augroup with `{ clear = true }`.
- Some functions are still Vimscript inside `vim.cmd([[ ... ]])`. Backslashes are literal there, but need escaping in normal Lua strings.
- Put new code in the matching section of the file.
- Leader is `,`, and `;` is mapped to `:` in normal mode. Check for an existing mapping before adding one.
- When plugins, keymaps or commands change, update `README.md` too.
- Commit messages are short, lowercase and present tense: `adds clipboard and autoload`, `removes copilot`.

## External tools

- `ag`: the `:Ag` mappings and `FZF_DEFAULT_COMMAND`
- `fzf`: file search
- `git`: `GFilesOrFiles`, fugitive, gitgutter
- `jq`: `:JSONBeautify`
