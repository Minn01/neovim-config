# Neovim Configuration

Personal Lua-based Neovim configuration managed by `lazy.nvim`.

The leader key is `Space`. For example, `<leader>ff` means press `Space`, then
`f`, then `f`.

## Web development

### Completion and Emmet

Completion is powered by Blink with icons, source labels, ghost text, automatic
documentation, and native snippets. In HTML, JSX, and TSX buffers, type an
Emmet abbreviation and accept the completion with `Enter`:

```text
h1                  -> <h1></h1>
div.card>h2+p       -> <div className="card"><h2></h2><p></p></div>
ul>li*3             -> <ul> with three <li> elements
```

| Key | Action |
| --- | --- |
| `<C-Space>` | Open completion manually |
| `<Tab>` | Select the next completion or jump to the next snippet field |
| `<S-Tab>` | Select the previous completion or snippet field |
| `<Enter>` | Accept the selected completion |
| `<C-b>` / `<C-f>` | Scroll completion documentation |
| `<C-k>` | Show or hide function signature help |
| `<C-e>` | Close the completion menu |

Use `:BlinkCmp status` to inspect the completion engine and its fuzzy matcher.

### Tailwind CSS IntelliSense

The official Tailwind language server provides class-name completion, hover
previews, lint diagnostics, color information, and code actions in HTML, JSX,
and TSX. Completion also works inside `clsx()`, `cn()`, `cva()`, and
`twMerge()`.

Tailwind must be installed in the project. Tailwind v4 projects need a CSS
entry point containing `@import "tailwindcss"`; Tailwind v3 projects need a
`tailwind.config.*` file.

| Key | Action |
| --- | --- |
| `<C-Space>` | Open Tailwind suggestions manually |
| `<Enter>` | Accept the selected Tailwind class |
| `K` | Show the generated CSS for the class under the cursor |
| `<leader>ca` | Show Tailwind code actions and quick fixes |

### Context-aware comments

Comments use the correct syntax for the cursor location. JavaScript and
TypeScript use `//`, while JSX uses `{/* ... */}`.

| Key | Action |
| --- | --- |
| `gcc` | Toggle the current line |
| `gc{motion}` | Toggle a linewise comment over a motion |
| `gc` in visual mode | Toggle the selected lines |
| `gb{motion}` | Toggle a block comment |

### Sticky code context

The enclosing component, function, class, or block stays pinned at the top when
its declaration scrolls off-screen. At most three context lines are shown.

| Key or command | Action |
| --- | --- |
| `[c` | Jump to the enclosing pinned context |
| `:TSContext toggle` | Toggle sticky context |

### Colors

CSS-compatible colors receive a small inline color swatch in CSS, HTML,
JavaScript, JSX, TypeScript, TSX, Sass, SCSS, and Less buffers.

| Key or command | Action |
| --- | --- |
| `<leader>cp` | Edit the color under the cursor, or insert a new color |
| `:CccConvert` | Convert the color under the cursor to another format |
| `:CccHighlighterToggle` | Toggle inline color swatches for the current buffer |

Inside the color picker:

| Key | Action |
| --- | --- |
| `h` / `l` | Decrease/increase the current slider by 1 |
| `s` / `d` | Decrease/increase by 5 |
| `m` / `,` | Decrease/increase by 10 |
| `i` | Cycle input color space: RGB, HSL, or CMYK |
| `o` | Cycle output format: hex, RGB, or HSL |
| `a` | Toggle the alpha/transparency slider |
| `g` | Show or hide previously used colors |
| `<Enter>` | Apply the color |
| `q` | Cancel |

### Formatting and preview

| Key or command | Action |
| --- | --- |
| `<leader>fm` | Format the current file |
| `:Fm` | Format the current file asynchronously |
| `:LiveServerStart` | Start the web development server |
| `:LiveServerStop` | Stop the web development server |

Indent guides are always visible, with the current scope highlighted more
brightly.

## Files, buffers, and windows

| Key | Action |
| --- | --- |
| `<leader>w` | Save the current file |
| `<leader>q` | Stop LSP clients and quit Neovim |
| `<leader>iq` | Quit normally |
| `<leader>!q` | Force the clean quit path |
| `<leader>x` | Force-close the current buffer |
| `<Tab>` / `<S-Tab>` | Cycle buffer tabs in normal mode |
| `-` | Open the current directory in Oil |
| `<leader>e` | Open the Snacks file explorer |
| `<leader>h` / `<leader>v` | Create a horizontal/vertical split |
| `<C-h/j/k/l>` | Move between splits |

## Search and navigation

| Key | Action |
| --- | --- |
| `<leader>ff` | Find files from the project root |
| `<leader>fg` | Search project text |
| `<leader>fa` | Search text including hidden and ignored files |
| `<leader>fb` | List open buffers |
| `<leader>fh` | Search help pages |
| `<leader>fz` | Search inside the current buffer |
| `<leader>s` | Jump to a word with Hop |
| `<leader>S` | Jump to a line with Hop |
| `<leader>/` | Jump to a pattern with Hop |
| `]t` / `[t` | Jump to the next/previous TODO-style comment |

## LSP and diagnostics

Code actions are supplied by attached language servers such as `ts_ls`; they
are not powered by Copilot.

| Key | Action |
| --- | --- |
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gi` | Go to implementation |
| `gt` | Go to type definition |
| `grr` | List references |
| `K` or `gk` | Show hover documentation |
| `gkb` | Show signature help |
| `<leader>rn` or `grn` | Rename symbol |
| `<leader>ca` | Show available code actions and quick fixes |
| `[d` / `]d` | Go to previous/next diagnostic |
| `<leader>d` or `<leader>ge` | Show the diagnostic under the cursor |
| `<leader>gl` | Put diagnostics in the location list |
| `<leader>tt` | Toggle project diagnostics in Trouble |
| `<leader>tX` | Toggle current-buffer diagnostics in Trouble |
| `<leader>ts` | Toggle the file symbol list in Trouble |

## Git, terminals, and running code

| Key | Action |
| --- | --- |
| `<leader>gg` | Open LazyGit at the project root |
| `<leader>ch` | Open the horizontal project terminal |
| `<leader>cv` | Open the vertical project terminal |
| `<Esc>` | Leave terminal mode |
| `<leader>rr` | Run the current project/file with Code Runner |
| `ml` | List all bookmarks/marks |

After closing a project-terminal split with `:q` or `<leader>iq`, its shell
stays open as a regular buffer. Reopen it with `<Tab>`, `<S-Tab>`, or
`<leader>fb`.

## Copilot

| Key | Action |
| --- | --- |
| `<C-l>` | Accept the current Copilot suggestion |
| `<M-]>` / `<M-[>` | Show the next/previous suggestion |
| `<C-e>` | Dismiss the current suggestion when completion is closed |
| `<leader>ac` | Toggle Copilot suggestions |

## Codex

The `codex` CLI must be available on `$PATH`.

| Key | Action |
| --- | --- |
| `<leader>cc` | Focus or hide Codex |
| `<leader>cq` | Ask Codex about the current file |
| `<leader>cA` | Add the current file to Codex |
| `<leader>cf` | Follow up with Codex |
| `<leader>cs` in visual mode | Send the selection to Codex |
| `<leader>ce` in visual mode | Ask Codex to edit the selection |
| `<C-]>` in the Codex terminal | Send Escape to Codex |

## Miscellaneous

| Key | Action |
| --- | --- |
| `<leader>?` | Show buffer-local mappings with Which Key |
| `<leader>ln` | Toggle relative line numbers |
| `<leader>th` | Open the colorscheme picker |
| `<leader>md` | Start the Markdown preview |

Useful management commands include `:Lazy`, `:Mason`, and `:checkhealth`.
