# Scriptable Language Protocol (SLP) for Pragtical

SLP combines Ctags-style project indexing with LSP-style completion,
signature help and navigation for [100+ languages](docs/languages.md).
It works offline using Pragtical's native tokenizer and SQLite, without
requiring Ctags or a language server.

> [!NOTE]
> SLP is usable today and is still in **alpha**. Expect some bugs and
> changes as development continues.

You can add a language with simple [definitions](docs/definitions.md)
for file patterns, keywords and operators. [Scriptable Lua rules](docs/rules.md)
let you follow imports, infer types and tailor suggestions to the code
at the cursor.

## Features

- Complete names, members and file paths as you type.
- See function signatures, argument hints and Markdown documentation.
- Search project symbols or browse a filterable document outline.
- Jump to definitions and implementations, or switch between header and source files.
- Trace callers and callees, find references and preview renames.
- Get language-specific suggestions inside embedded code, such as CSS in HTML.

## Install

Use a Pragtical build that supports module version 3.16 and includes native
`db` (SQLite), `tokenizer` and thread support. Some older builds lack `db`.

1. Copy or [link](docs/usage.md#link-a-linux-checkout) this directory to
   `USERDIR/plugins/slp` in your Pragtical profile.
2. Disable **Ctags** and **LSP** to avoid conflicting shortcuts and completion
   hooks. Leave **Autocomplete** enabled.
3. Restart Pragtical and open a source file in your project. SLP indexes
   matching files in the background.

Press **Ctrl+Space** for completion, **Alt+D** to jump to a definition
or **Alt+S** to search the document's symbols. Open
**Tools → Scriptable Language Protocol** for call hierarchy, reference
search and rename preview.

## Documentation

- [User guide and shortcuts](docs/usage.md) · [Settings](docs/usage.md#settings)
- [Language examples](docs/examples.md) · [Installed libraries](docs/imports.md)
- [SLP protocol](docs/protocol.md) · [All documentation](docs/README.md)

[MIT license](LICENSE) · [CSS data notice](tools/update_css.lua)
