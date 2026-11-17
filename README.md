# Minimal Neovim config

`windwp/nvim-autopairs` automatically closes quotes, parentheses, brackets and braces. Enter accepts a selected completion; otherwise it expands paired braces onto separate lines.

Requires Neovim 0.11+, Git, clangd, rust-analyzer, and Yazi. Completion uses Neovim's native LSP client; no completion plugins are needed.

On Arch Linux, install the tools with:

```sh
sudo pacman -S --needed neovim git clang rust-analyzer rust yazi
```

If you use rustup instead of distribution Rust, install rust-analyzer, clippy and rustfmt through rustup. Formatting needs rustfmt for Rust; the configured Rust checks use clippy.

Open `nvim` with internet access to install dashboard-nvim, its devicons dependency, and tiny-glimmer through lazy.nvim. Run `:Lazy sync` to retry plugin installation. Run `:checkhealth vim.lsp` to inspect LSP support.

## Keys

Leader is Space.

| Key | Action |
| --- | --- |
| Space e | Yazi in current window |
| Space h | Dashboard |
| Shift h / Shift l | Previous / next buffer |
| Space bd | Close buffer |
| Space w / Space q | Save / quit |
| gd / K | Definition / hover |
| grr | References; navigate with `:cnext` / `:cprev` |
| Space rn / Space ca | Rename / code action |
| Space f | LSP format |
| Ctrl Space | Request completion |
| Tab / Shift Tab | Select completion |
| Enter | Accept selected completion |
| Ctrl e | Dismiss completion |

Completion also triggers automatically on server trigger characters. Rust support activates when rust-analyzer is available on PATH at startup. For accurate C/C++ flags, generate `compile_commands.json` (for example, CMake's `-DCMAKE_EXPORT_COMPILE_COMMANDS=ON`).

One ordinary window is retained per tab. Split shortcuts are disabled; splits created by commands/plugins are collapsed on the next event-loop tick with their buffer moved into the remaining window. Floating popups are permitted. Yazi replaces the current window temporarily, restores it on exit, and opens selected files as buffers. Unsaved buffers are retained. Yazi's own internal preview panes belong to its terminal UI.

Plugin downloads could not be completed in the setup environment because GitHub DNS resolution was unavailable. Core configuration and split enforcement were checked with headless Neovim; plugin UI and actual language-server/Yazi sessions still need a runtime check after installation.
