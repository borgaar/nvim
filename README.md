## Introduction

This Neovim config is written from scratch and is my daily driver for 95% of my
programming work. The main focus of this Neovim config is to stay close to the native
Neovim experience while still providing some nice-to-haves. My personal motivation for
this is to avoid my annoyance of having to essentially relearn Neovim anytime I attempt
to edit some files on a remote server or some other machine with a default-like Neovim
config.

## Compatibility

This config is built mainly for Arch-based Linux distributions, but may work on many
other distributions (no guarantees provided). I have no clue about this config's MacOS
and Windows support (so assume unsupported). The install script only works on Arch-based
Linux distributions.

## Language servers and parsers

The language servers and parsers for the following languages are installed by default.
Every server is installed through Mason, except `metals`, which is installed with
[coursier](https://get-coursier.io) (`cs install metals`).

| Language | Mason package | Language server |
| --- | --- | --- |
| Bash | bash-language-server | bashls |
| C | clangd | clangd |
| C++ | clangd | clangd |
| C# | csharp-language-server | csharp_ls |
| CSS | css-lsp | cssls |
| Go | gopls | gopls
| HTML | html-lsp | html |
| JavaScript | vtsls | vtsls |
| JSON | json-lsp | jsonls |
| JSX | vtsls | vtsls |
| Lua | lua-language-server | lua_ls |
| Markdown | marksman | marksman |
| Python | pyright | pyright |
| Rust | rust-analyzer | rust_analyzer |
| Scala | (coursier, not Mason) | metals |
| TOML | taplo | taplo |
| Tailwind CSS | tailwindcss-language-server | tailwindcss |
| TypeScript | vtsls | vtsls |
| TSX | vtsls | vtsls |
| XML | lemminx | lemminx |
| YAML | yaml-language-server | yamlls |

## Dependencies

The following are the config's dependencies:

- [Neovim v0.12.0+](https://neovim.io)
- In you PATH:
    - `tar` (GNU Tar)
    - `curl` (cURL)
    - `tree-sitter` ([Tree-sitter CLI v0.26.1+](https://github.com/tree-sitter/tree-sitter/blob/master/crates/cli/README.md))
        -  Tree-sitter must **NOT** be installed from npm.
    - `go` ([Go CLI](https://go.dev/doc/install))
    - `dotnet` ([.NET CLI](https://learn.microsoft.com/en-us/dotnet/core/install/))
    - `npm` ([npm CLI](https://github.com/npm/cli))
    - `cs` ([coursier](https://get-coursier.io/docs/cli-installation)) — only needed for
      Scala; install Metals with `cs install metals`

The installation script (see [_Installation: Method A_](#method-a)) should automatically
install all the required dependencies. The Go, npm, and .NET CLIs are used to install the
language server binaries.

## Installation

There are multiple ways of installing the config. Method A is automatic and recommended
if supported by your system.

### Method A (Arch-based Linux distros only) (automatic) (recommended) <a name="method-a" />

The command below executes an install script and should automagically install the Neovim
config and its dependencies. It only works on Arch-based Linux distributions using `pacman`. A backup
of your current Neovim config is automatically created before installation happens.

```bash
curl -L "https://raw.githubusercontent.com/borgaar/nvim/main/install.sh" | /bin/bash
```

## Method B (manual)

> [!WARNING]
> Do **not** install Tree-sitter CLI from NPM.

0. Create a backup of your current config if you have one:
    ```bash
    mv "$HOME/.config/nvim" "$HOME/.config/nvim.backup"
    ```
1. Make sure you have Neovim v0.12.0+. If not, [install
   it](https://github.com/neovim/neovim/blob/master/INSTALL.md#install-from-package).
1. Make sure you have installed the following and that they are in your PATH:
    - `tar` (GNU Tar)
    - `curl` (cURL)
    - `tree-sitter` ([Tree-sitter CLI v0.26.1+](https://github.com/tree-sitter/tree-sitter/blob/master/crates/cli/README.md))
        -  Do **NOT** install Tree-sitter from npm.
    - `go` ([Go CLI](https://go.dev/doc/install))
    - `dotnet` ([.NET CLI](https://learn.microsoft.com/en-us/dotnet/core/install/))
    - `npm` ([npm CLI](https://github.com/npm/cli))
    - `cs` ([coursier](https://get-coursier.io/docs/cli-installation)) — only needed for
      Scala; install Metals with `cs install metals`
1. Install the Neovim config itself:
    ```bash
    git clone "https://github.com/borgaar/nvim" "$HOME/.config/nvim"
    ```
