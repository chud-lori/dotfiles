# Neovim Configuration (Dotfiles)

This repository contains my personal Neovim configuration, managed with `lazy.nvim`. It aims for a fast, efficient, and feature-rich development environment.

## Features

*   **Plugin Management:** `lazy.nvim` for easy plugin management.
*   **Code Parsing:** `nvim-treesitter` for advanced, accurate syntax highlighting.
*   **Dashboard:** `alpha-nvim` with a custom **NEOVIM ASCII banner** and quick-access **buttons**.
*   **File Explorer:** `nvim-tree` for a modern file system explorer.
*   **LSP Support:** `nvim-lspconfig` and `mason.nvim` for intelligent code completion, diagnostics, and more.
*   **Formatting & Linting:** `conform.nvim` and `nvim-lint` for automated code styling.
*   **Autocompletion & Snippets:** `nvim-cmp` and `LuaSnip` for a powerful autocompletion engine.
*   **Fuzzy Finder:** `telescope.nvim` for quick file navigation and text searching.
*   **Colorscheme:** `catppuccin/nvim` for a beautiful, high-contrast dark theme.
*   **Buffer Bar:** `bufferline.nvim` for a VS Code-style horizontal list of open files.
*   **Status Line:** `lualine.nvim` for a highly customizable and informative status line.
*   **Git Integration:** `gitsigns.nvim` and `git-blame.nvim` for seamless Git workflows.
*   **Keymap Helper:** `which-key.nvim` to display a popup with keybindings.
*   **Markdown Render:** `render-markdown.nvim` for inline rendered Markdown preview inside Neovim.
*   **Editing Enhancements:**
    *   `nvim-autopairs` for automatic bracket and quote closing.
    *   `Comment.nvim` for easy code commenting.
    *   `nvim-surround` for quickly manipulating surrounding pairs of characters.

## Setup
On first launch, `lazy.nvim` installs Neovim plugins. External language tools are managed by `mason.nvim`, but tool installation is intentionally manual so normal startup and file opening stay fast.

Run this after copying the config to `~/.config/nvim`:

```vim
:Lazy sync
```

Restart Neovim, then check Mason:

```vim
:Mason
```

Install the configured formatter, linter, and LSP tool set when needed:

```vim
:MasonToolsInstall
```

You can also install one tool at a time with `:MasonInstall`.

### Kotlin And Java Setup

This config supports Kotlin boilerplate projects and Java project browsing/editing.

Required Mason tools:

```vim
:MasonInstall kotlin-language-server ktlint jdtls google-java-format
```

Tool purpose:

| Tool | Purpose |
|------|---------|
| `kotlin-language-server` | Kotlin LSP for completion, diagnostics, hover, rename, and navigation |
| `ktlint` | Kotlin formatter |
| `jdtls` | Java LSP for project navigation, diagnostics, imports, and code actions |
| `google-java-format` | Java formatter |

Verify Kotlin from a `.kt` or `.kts` file:

```vim
:set filetype?
:echo executable("kotlin-language-server")
:LspInfo
```

Expected:

```text
filetype=kotlin
1
kotlin_language_server attached
```

Verify Java from a `.java` file inside a Java project:

```vim
:set filetype?
:echo executable("jdtls")
:LspInfo
```

Expected:

```text
filetype=java
1
jdtls attached
```

For best Java detection, open files inside a project with at least one root marker such as `.git`, `pom.xml`, `build.gradle`, `build.gradle.kts`, `settings.gradle`, or `settings.gradle.kts`.

If `executable(...)` returns `0`, the Mason tool is not installed or not visible on Neovim's `PATH`. Open `:Mason` or run the relevant `:MasonInstall ...` command again.

## Core Editing Plugins

This section explains the key plugins that enhance the day-to-day editing experience and how to use them.

### `nvim-treesitter` (Better Highlighting)

*   **What it is:** `nvim-treesitter` is a powerful code parsing engine. Instead of using simple patterns to guess what your code is, it builds a complete syntax tree, just like a compiler.
*   **Main Benefit:** This results in far more accurate and detailed syntax highlighting. It can easily tell the difference between a variable, a function call, and a keyword, and color them differently, making code much easier to read and understand.
*   **How to use it:** Highlighting is automatic after the parser is installed. Parser auto-install is disabled to keep file opening fast, so install missing parsers intentionally:

    ```vim
    :TSInstall python
    :TSInstall java
    ```

### `nvim-autopairs` (Automatic Brackets and Quotes)

*   **What it is:** This plugin automatically closes pairs of brackets, parentheses, and quotes as you type.
*   **How to use it:** It works automatically in Insert mode. There are no keymaps to remember.
    *   When you type an opening `(`, `[`, `{`, or `"`, the corresponding closing character is added automatically, and your cursor is placed in the middle.
    *   It's smart: if you're inside an existing pair like `()` and press `)`, it will move your cursor past the closing parenthesis instead of inserting a new one.

### `nvim-surround` (Editing Surrounding Pairs)

*   **What it is:** A powerful tool for adding, changing, and deleting "surrounding" pairs like quotes, brackets, and even HTML tags. This is one of the most useful editing plugins you'll have.
*   **How to use it:** The commands are used in **Normal mode**. The pattern is typically `[action][surrounding]`.

    *   **`cs` - Change Surrounding:**
        *   **Example:** Change `"hello"` to `'hello'`.
        *   **Action:** With your cursor anywhere on the string, type `cs"'`.

    *   **`ds` - Delete Surrounding:**
        *   **Example:** Change `(some text)` to `some text`.
        *   **Action:** With your cursor on the text, type `ds(`.

    *   **`ys` - You Surround (Add Surrounding):** This one is followed by a motion or text object.
        *   **Example:** Change `hello` to `"hello"`.
        *   **Action:** With your cursor on the word `hello`, type `ysiw"` (`iw` is the text object for "inner word").

### `render-markdown.nvim` (Inline Markdown Render)

*   **What it is:** Renders Markdown directly inside the Neovim buffer — no browser, no split window needed. Headers, bold/italic, tables, code blocks, checkboxes, and bullet points are all styled visually, similar to VSCode's Markdown preview but without leaving the editor.
*   **How to use it:** Rendering activates automatically when you open a `.md` file.

    | Keymap / Command          | Description                        |
    |---------------------------|------------------------------------|
    | `<leader>mp`              | Toggle rendered view on/off        |
    | `:RenderMarkdown toggle`  | Toggle rendered view on/off        |
    | `:RenderMarkdown enable`  | Enable rendering                   |
    | `:RenderMarkdown disable` | Disable rendering                  |

*   **Notes:**
    *   No external dependencies — no Node.js or browser required.
    *   Requires `nvim-treesitter` with the `markdown` and `markdown_inline` parsers. Install them with `:TSInstall markdown markdown_inline`.

### `bufferline.nvim` (Open File Bar)

*   **What it is:** Adds a horizontal buffer bar so open files are visible at the top of Neovim, closer to the VS Code workflow.
*   **How to use it:** The bar updates automatically as buffers open and close.

    | Keymap | Description |
    |--------|-------------|
    | `<S-l>` | Move to next buffer |
    | `<S-h>` | Move to previous buffer |
    | `<leader>bd` | Close current buffer, keeping the window open |
    | `<leader>bo` | Close all other buffers |
    | `<leader>bl` / `<leader>bh` | Close buffers to the right / left |
    | `<leader>bc` | Pick a buffer to close by its letter |
    | `<leader>1` to `<leader>9` | Go to buffer 1 to 9 |

### Startup Behavior

The config avoids expensive install checks during normal startup:

| Area | Behavior |
|------|----------|
| Mason tools | Installed manually with `:MasonToolsInstall` or `:MasonInstall` |
| Treesitter parsers | Installed manually with `:TSInstall <parser>` |
| Dashboard | Loads only for empty `nvim` starts, not when opening a file |
| Picker/file tree/git tools | Loaded on their keymaps or commands |

## Keymaps

Leader key: `Space`

### General

| Keymap | Action |
|--------|--------|
| `jk` | Exit insert mode |
| `<leader>nh` | Clear search highlights |
| `<leader>+` | Increment number |
| `<leader>-` | Decrement number |

### Window Management

| Keymap | Action |
|--------|--------|
| `<leader>sv` | Split window vertically |
| `<leader>sh` | Split window horizontally |
| `<leader>se` | Equalize split sizes |
| `<leader>sq` | Close current split |

### Tab Management

| Keymap | Action |
|--------|--------|
| `<leader>to` | Open new tab |
| `<leader>tq` | Close current tab |
| `<leader>tn` | Next tab |
| `<leader>tp` | Previous tab |
| `<leader>tf` | Open current buffer in a new tab |

### Navigation And Search

| Keymap | Action |
|--------|--------|
| `<C-b>` | Toggle NvimTree |
| `<leader>n` | Reveal current file in NvimTree |
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Find open buffers |
| `<leader>fh` | Find help tags |
| `<leader>fd` | Find diagnostics |
| `<leader>fr` | Find LSP references |
| `<leader>fs` | Find document symbols |
| `pd` | Preview documentation hover |
| `s` | Flash jump |
| `S` | Flash Treesitter jump |
| `r` | Remote Flash in operator-pending mode |
| `R` | Flash Treesitter search |

### Sessions

| Keymap | Action |
|--------|--------|
| `<leader>qs` | Restore session for the current directory |
| `<leader>ql` | Restore last session |
| `<leader>qd` | Stop saving the current session |

### Buffers And Git

| Keymap | Action |
|--------|--------|
| `<S-l>` | Next buffer |
| `<S-h>` | Previous buffer |
| `<leader>bd` | Close buffer, keep window |
| `<leader>bo` | Close other buffers |
| `<leader>bl` / `<leader>bh` | Close buffers to the right / left |
| `<leader>bc` | Pick a buffer to close |
| `<leader>1`..`<leader>9` | Go to buffer 1..9 |
| `<leader>gb` | Toggle inline git blame |
| `<leader>gg` | Open LazyGit |

### Diagnostics And TODOs

| Keymap | Action |
|--------|--------|
| `<leader>xx` | Toggle Trouble diagnostics |
| `<leader>xb` | Buffer diagnostics in Trouble |
| `<leader>xs` | Symbols in Trouble |
| `<leader>xq` | Quickfix list in Trouble |
| `<leader>td` | Show TODOs in Trouble |
| `]t` | Next TODO |
| `[t` | Previous TODO |

### Editing

| Keymap | Action |
|--------|--------|
| `<leader>/` | Toggle comment |
| `<leader>mp` | Toggle Markdown render |
| `<leader>cf` | Format the buffer without saving it |
| `mj` / `mk` | Move the line, or the visual selection, down / up |

Formatting also runs on every save. `<leader>cf` is for formatting without
writing the file, and it always formats the whole buffer: prettier has no
range support, so a visual selection would be ignored.

### LSP

These are buffer-local and become available when an LSP server attaches to the file.

| Keymap | Action |
|--------|--------|
| `gD` | Go to declaration |
| `gd` | Go to definition |
| `gi` | Go to implementation |
| `gr` | List references |
| `K` | Hover documentation |
| `<C-k>` | Signature help |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code action |
| `<leader>f` | Format buffer |

## Customization

The config is organized so the main customization points are easy to find.

### Core Files

| File | Purpose |
|------|---------|
| `init.lua` | Entry point that loads options, keymaps, and plugins |
| `lua/config/options.lua` | Editor behavior such as tabs, scroll offset, wrapping, and popup timing |
| `lua/config/keymaps.lua` | Global keybindings |
| `lua/config/lsp_ui.lua` | Shared LSP hover and signature-help floating-window sizing |
| `lua/plugins/init.lua` | Main plugin list |

### Add Or Remove Plugins

Most plugins live in their own file under `lua/plugins/`.

To add a plugin:
1. Create a new plugin spec in `lua/plugins/`.
2. Register it from `lua/plugins/init.lua` if this config uses explicit `require(...)` loading.
3. Open Neovim and let `lazy.nvim` install it.

To remove a plugin:
1. Delete its entry from `lua/plugins/init.lua`.
2. Delete the plugin spec file if it has one.
3. Restart Neovim and clean up the lockfile/plugin install if needed.

### Change Keymaps

Global always-loaded mappings are defined in `lua/config/keymaps.lua`. Plugin-specific mappings are usually declared inside each plugin spec so `lazy.nvim` can load the plugin only when the key is used.

Examples:
- change the leader key by editing `vim.g.mapleader`
- change buffer navigation by editing `<S-h>` and `<S-l>`
- add plugin shortcuts in the relevant `lua/plugins/*.lua` spec when they should lazy-load the plugin

LSP-specific mappings are attached in `lua/plugins/lsp.lua` when a language server starts for the current buffer.

### Change Appearance

Theme and UI plugins are configured in `lua/plugins/`.

Common places to tweak:
- `lua/plugins/colorscheme.lua`: colorscheme flavor and integrations
- `lua/plugins/lualine.lua`: statusline sections
- `lua/plugins/bufferline.lua`: open-file bar behavior
- `lua/plugins/indent-blankline.lua`: indent guides and scope markers
- `lua/plugins/alpha-nvim.lua`: dashboard banner and startup buttons
- `lua/plugins/persistence.lua`: session restore behavior for project workspaces

Plain `nvim` opens only the Alpha welcome dashboard and does not restore project state. When opening a directory with `nvim .`, the config treats it as a project workspace: it changes Neovim's cwd to that directory, restores any saved session for that cwd, opens NvimTree, and shows the Alpha dashboard when there is no saved file state.

Sessions are only saved in this project mode. Plain `nvim`, `nvim file`, or several arguments never write a session, so opening a file from inside a project does not replace that project's saved buffers.

### Java

Java is the one language that does not go through `vim.lsp.enable`. `jdtls`
needs a per-project workspace and a handful of launch arguments, so it is
started by `ftplugin/java.lua` with `nvim-jdtls`, which is where that plugin
documents its setup. `lua/plugins/java.lua` only declares the plugin.

What that file does, and why:

| Setting | Reason |
|---------|--------|
| `vim.fs.root(0, { "gradlew", ".git", "mvnw" })` | The marker list nvim-jdtls recommends. |
| `<cache>` is `stdpath("cache")/jdtls/<project>-<hash>` | The path hash keeps two checkouts with the same directory name apart. |
| `-configuration <cache>/config` | Without it every project shares Mason's own config directory. |
| `-data <cache>/workspace` | The index must live outside the repository. |
| `-Xms1g` / `-Xmx2g` | A large Java repository exhausts the default heap. |
| `-javaagent:.../lombok.jar` | Added only when the jar exists. Lombok rewrites sources at compile time, so without it jdtls reports generated getters as missing. |
| `java.configuration.runtimes` | Filled from `$JAVA8_HOME` when it is set, so a project targeting Java 8 resolves against a Java 8 runtime. jdtls itself needs Java 21 or newer. |

Completion is throttled to three characters for `java` only, in
`lua/plugins/autocompletion.lua`. A request per keystroke overloads jdtls on a
large project, which the nvim-jdtls README calls out directly.

The first file opened in a project triggers a full Gradle or Maven import and
will be slow. Later sessions read the cached workspace. Do not disable the
import to speed it up: it is how dependencies resolve.

Nothing starts when `jdtls` is not installed. Run `:MasonToolsInstall` to get it.

### Change Language Tooling

Language servers are configured in `lua/plugins/lsp.lua`.
Java is the exception, see the Java section above.
Formatters and linters are configured in `lua/plugins/formatting_linting.lua`.
Treesitter parsers are configured in `lua/plugins/treesitter.lua`.

This is where you would:
- add a new LSP server
- change formatter or linter mappings for a filetype
- adjust save-time formatting behavior
- add more Treesitter parsers

Tool and parser installs are intentionally not run on every startup:
- run `:MasonToolsInstall` after changing the Mason tool list
- run `:TSInstall <parser>` after adding a Treesitter parser

### Reproducibility Notes

Plugin versions are pinned in `lazy-lock.json`.
If you intentionally add or upgrade plugins, refresh the lockfile so a new machine installs the same versions you tested.
