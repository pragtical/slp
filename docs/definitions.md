# Language definitions

SLP reads `languages/<package>/definitions.lua` at startup to recognize
files, select operators and offer simple vocabulary. Put API declarations,
overloads, import hints, Markdown documentation and value choices in
[library interfaces](libraries.md). The indexing worker reads those files
on demand for the active language and its included packages.

## Edit personal definitions

1. Open a source file and run **SLP → Edit Language Definitions**.
   An unrecognized file prompts for a language name and uses its extension.
2. Edit the new file under
   `USERDIR/storage/slp/languages/<language-key>/definitions.lua`.
   The menu uses `Storage.language_key` for portable file names.
3. Save, run **Reload Language Definitions** and return to the source.
   A validation error leaves the previous catalog active. Check the log for
   the offending field or file. At startup a bad user catalog falls back to
   the bundled catalog.

A definition-only language can offer vocabulary without a project scanner.
To index source and library files, add [rules](rules.md) to the bundled package.
A user file with the same `language` augments the shipped definitions.
Use the existing language name exactly, including case.

## Complete example

This example associates `.wire` files with Wire. Type `mat` to complete
`match`. The [Wire scanner example](rules.md#start-with-the-closest-scanner)
adds declaration and import handling.

```lua
return {
  ["version"] = 1,
  ["language"] = "Wire",
  ["extensions"] = { "wire" },
  ["operators"] = { "." },
  ["words"] = {
    ["keyword"] = "fn let if else match return",
    ["literal"] = { "true", "false" }
  }
}
```

Use `return` followed by a literal Lua table with bracketed keys and quoted
strings. The project-aware `core.storage` loader accepts serialized data.
Bare keys such as `language =`, comments, long bracket strings, module imports,
calls and expressions fail the literal check. Use `\n` in a quoted string for
a line break. Lists must be dense and start at one.

## Package fields

SLP checks these fields on save and load. Unknown fields fail validation.

| Field | Meaning |
| --- | --- |
| `version`, `language` | Required integer `1` and a unique display name |
| `extensions`, `filenames` | Extension list without leading dots and exact base names |
| `files` | Lua patterns against slash-normalized paths, such as `"%.wire$"` |
| `headers` | First-line Lua patterns for open documents, such as a shebang |
| `syntaxes` | Alternate editor syntax names, matched without regard to case |
| `embeds` | Guest languages whose declarations enter the project index for this [host package](embedding.md#decide-which-symbols-belong-in-the-project) |
| `include` | Language names whose vocabulary and library interfaces are included first, once per language |
| `operators` | Complete list of literal member operators, for example `{ ".", "?.", "->" }`. Use `{}` to disable member triggers |
| `namespace_operators` | Separators for qualified names, for example `{ "::" }`. They trigger completion independently. List an operator in both tables if it can also access members. See [operator policies](rules.md#member-operators-and-call-signatures) |
| `sigils` | Single-character prefixes before identifiers, such as `{ "$" }` |
| `preferred_extensions`, `exclude_extensions` | Select or exclude ambiguous file extensions, preserving case |
| `words` | A kind mapped to a space-separated string or list of simple names |

List the usual separator first in each operator list. SLP uses that order
for [qualified symbol labels](rules.md#qualified-symbol-labels) when no
operator is available from the source or the current expression.

Use `words` for keywords, literals and simple vocabulary. The special
`header` kind feeds include-path completion. For a function with typed
arguments, see [Write an interface](libraries.md#write-an-interface).
For property choices such as `text-align: center`, use
[`@value` annotations](libraries.md#formats-without-declarations) and
configure the [completion context](rules.md#context-sensitive-completion).

## Generate a definition file

Trusted tools running inside Pragtical can use `Definitions.save` to validate
and replace the personal definition file for a language.

```lua
local Definitions = require "plugins.slp.protocol.definitions"
local ws = require("plugins.slp").workspace
local spec = {
  version = 1,
  language = "Wire",
  extensions = { "wire" },
  operators = { "." },
  words = { keyword = "fn let if else match return", literal = "true false" }
}
assert(Definitions.save(ws.libraries.root, spec))
require("core.command").perform("slp:reload-definitions")
```

See [catalog maintenance](catalogs.md) for the tools that generate library stubs.
