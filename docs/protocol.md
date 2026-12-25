# Scriptable Language Protocol

SLP defines how a language package communicates with Pragtical's indexing
engine inside the editor. A package describes a language, turns source into
structured symbols and supplies library declarations. Completion, signature
help, navigation and the Symbols panel share those records.

## Define a language

Each bundled package has a directory under `languages/<package>/`. For
example, the [Lua package](../languages/lua/) has three main parts.

| File | What it tells SLP |
| --- | --- |
| [definitions.lua](../languages/lua/definitions.lua) | Recognize Lua files, offer keywords and recognize `.` and `:` as member operators. |
| [rules.lua](../languages/lua/rules.lua) | Recognize declarations, follow imports and decide how to present a method's receiver at the call site. |
| [libraries/stdlib/](../languages/lua/libraries/stdlib/) | Read documented declarations for the Lua standard library, grouped by module. |

Start with [language definitions](definitions.md) and choose a
[scanner](rules.md#start-with-the-closest-scanner) that understands the
grammar. Use declarative rules for common behavior. When a language needs
more context, implement a Lua callback in its `rules.lua`. Only bundled
packages supply executable rules.

SLP reads the definition file at startup. Keep vocabulary in `words` and
put documented APIs in [library stubs](libraries.md). The worker indexes
those stubs when their language is needed.

## Represent a symbol

A [scanner](rules.md#scanner-operations) emits one declaration record for
each symbol. For example, the [Lua math library](../languages/lua/libraries/stdlib/math.lua)
declares `math.abs` with a native documentation comment.

```lua
---**Lua 5.1–5.5**
---Get the absolute value.
---@param x number
---@return number
function math.abs(x) end
```

The library reader produces these fields in the [`slp.tag` record](../index/symbols.lua).

```lua
{
  name = "abs",
  kind = "method",
  scope = "math",
  scope_kind = "module",
  operator = ".",
  signature = "(x: number)",
  parameters = { { name = "x", typeref = "number" } },
  typeref = "number",
  documentation = "**Lua 5.1–5.5**\nGet the absolute value.",
  line = 15,
  col = 15,
}
```

Typing `math.` selects members of the `math` scope. At `math.abs(`, signature
help uses the parameter list. The outer `typeref` describes the result.
Hover and **Symbol Information** present a callable's `typeref` next to or
below the signature. Keep literal unions intact so the package can also
offer [comparison choices](lua.md#completing-comparisons). Use
[`code_fence`](rules.md#documentation) for a declaration that needs a
different highlighting context from the surrounding document.

Each documented entry in `parameters` supplies its `name`, optional
`typeref` and `documentation`. Hover and symbol information list these
in call order. Signature help uses the entry under the active argument.
The [documentation reader](../protocol/documentation.lua) preserves the
return description as a `**Returns**` paragraph in `documentation` so it
survives SQLite lookups alongside the summary. Typed comments retain the
documented result in that paragraph. This lets the popup show a complete
union such as `string|int|false` even when receiver lookup records one type.

Navigation uses the source path and the one-based line and byte column of
`abs` in the stub. If a project also declares `math.abs`, the completion
row shows library help first and retains the project declaration. Matching
uses the declared name, scope and kind, allowing callable signatures to
match across declaration kinds. Inferred containers and bare vocabulary
entries do not qualify. Explicit project imports and local bindings keep
their own identities.

For display, `Context.definitions` can return a second list of library
candidates. SLP selects overloads separately for each source so that a
library provider cannot hide project signatures. Navigation and reference
search keep using the source binding. A global call can resolve to an
untyped function or [callable binding](rules.md#call-results) in an unrelated file.
In that case, member lookup can use the return type shared by matching
library signatures. Local bindings, same-file declarations, imports and
explicit return types take precedence.

For chained expressions, [call results](rules.md#call-results) distinguish
members on the function from members on the returned value. The resolver
compares overloads using their signatures, parameter types and the optional
names recorded in `extra.optional`. This information survives a cached
library lookup and does not change the stored declaration order.

While editing a documentation comment, SLP scans a short section of the live
buffer immediately after it. The package's [documentation completion rules](rules.md#documentation-completion)
map tag arguments to fields such as `parameters` and `typeref` on the
declaration. A suggestion can therefore reflect an unsaved parameter rename
before the project index changes.

Other records can include visibility, inheritance, aliases and export
information. Keep those facts on the declaration. Apply context such as
[implicit receivers](rules.md#member-operators-and-call-signatures) to the
current lookup so a later call can use a different operator.
An accessor can use `receiver_kinds` to tell whether a named declaration
is a value or a type. The package can also define `receiver_identifier`
for expression parsing and `receiver_union` for nullable results. These
[receiver rules](rules.md#member-operators-and-call-signatures) leave
the stored name, member flags and return type intact.
Keep dotted scope keys for resolution. Use [`Access.qualified`](rules.md#qualified-symbol-labels)
for labels and matching the displayed name in symbol search. It formats the
owning path separately from the operator used to access the final member.

At a qualified callable definition, `query.declarator` holds the exact
source record under the caret. [Declaration pairing](rules.md#declaration-and-file-pairing)
uses its scope, name and signature to find the matching prototype.
For explicit interface implementations, `extra.declaration_scope` identifies
the interface used for pairing and member access. The implementing class
remains in `scope` for the outline and receiver inference.
A `destructor` keeps its prefix in the name so it remains distinct from
a zero-argument constructor.

Packages with [separate variable names](rules.md#sigiled-receivers) can set
`sigil_variables` to resolve a variable from its binding even when a class,
function or import has the same name. For a free name, `query.variable_only`
is true with a sigil and false without one. A missing value leaves lookup
unrestricted by spelling. [`sigil_bindings`](rules.md#variable-completion-after-a-sigil)
selects which bindings to offer after each prefix in code. A prefix on
a member still uses the accessor policy. For unqualified declarations,
[`allow_bare`](rules.md#bare-declarations) can check the candidate's scope
and named import before the index ranks it. The same check applies to a
selected identifier and to the function name used for argument help.
Packages can share the explicit and implicit receiver policies in
[analysis/access.lua](../analysis/access.lua).

[Iteration rules](rules.md#iteration-variables) identify names introduced
in loop headers. A target can write to the enclosing scope or declare a
new local. A body-scoped local keeps its header position for navigation
and its `body_line` and `body_col` for visibility. These fields belong to
live lexical records. Completion and reference resolution share the same
scope check.

[Namespace visibility](rules.md#relative-and-rooted-names) also applies
before the first separator. The package can use `qualify` or declare
`namespace_completion` to specify which names are in scope. Completion
checks both explicit namespace declarations and names inferred from members.

The [reference scanner](rules.md#identifier-references) records positions
of code identifiers during tokenization. A location identifies a candidate.
The reference resolver checks the declaration at that position against
the selected binding using the file's imports, scope and receiver. Keep
declaration coordinates exact and set `write` on live reassignment records
so they can resolve to a parameter or earlier local.

For [call hierarchy](usage.md#call-hierarchy), record a call with
`s:reference(token)` and give the enclosing callable an accurate body range.
SLP resolves each reference at its own location. It uses the same scope,
name, signature and type-family metadata for [declaration and implementation
pairing](rules.md#declaration-and-file-pairing). The optional `signature_key`
and `callable_scope` callbacks normalize language-specific spellings.
Packages with separate source and header files can declare `source_extensions`
alongside `header_extensions` and restrict file-local declarations through
`source_local_modifiers`. A [grouped declarator](rules.md#typed-declaration-prefixes)
keeps the name's exact position even when parentheses separate it from the
parameter list.

Brace grammars can [group conditional declarations](rules.md#other-declaration-options).
The scanner records the opening directive's line in `extra.reference_group`
on each alternative. Reference search compares this value within one file,
kind, scope and name. Each declaration keeps its own source location.
For callables, `extra.condition` holds the text of the surrounding
directives for display. The project index stores this metadata with the symbol.
The `"skip"` directive action excludes non-declaration directives from
symbol and call extraction without changing the surrounding scope.
For inline forms, the typed brace scanner skips only the `attribute`
token and its parenthesized arguments.

The shared brace scanner can also record [restart positions](database.md#incremental-buffer-updates)
for live edits. These stay in the editor. A partial scan emits ordinary
symbol records with absolute line numbers and byte columns. Complete
preprocessor directives can serve as boundaries between declarations.
A grammar with a custom `declaration` callback uses a full scan unless
it sets [`incremental_declarations`](rules.md#context-sensitive-completion)
to confirm the callback can restart at those boundaries.

Both layouts of the Symbols tree sort a copy of the outline, leaving
the scanner's source order intact. Markdown tabs and completion descriptions
share the same declaration, documentation, parameter and example fields.
The [documentation rules](rules.md#documentation-completion) can use
`param_pattern` and `summary` for tags that contain prose without a type.

For [forward declarations](rules.md#forward-declarations), use the same
symbol kind as the definition and leave the body range unset. The
`forward_types` rule groups compatible kinds. Navigation uses the name,
scope, family and body range to find the definition across files.

An [embedding scanner](rules.md#embedded-languages) can return an
`outline` table in its line state to group the declarations of a whole
code block. This affects the open document's tree only. The guest symbols
retain their original scope and source positions.
An embedding marked [`lookup_only`](embedding.md#query-strings) provides
language context for the caret without contributing declarations.
A host can pass a distinct [region table](rules.md#embedded-languages)
to isolate the text used for completion. HTML uses one table per
[`style` attribute](embedding.md#inline-styles). This leaves the shared
symbol index and original byte positions intact.

### Commands

A command keeps its original kind and signature for indexing. The package's
[`commands` policy](rules.md#command-invocations) presents its invocation
in descriptions, labels and signature help. A library can provide a literal
`declaration` with `@syntax`, an `options` map from switch spelling to Markdown
and a `subcommands` map from spelling to a record with `description` and
optional `options`. The interface reader stores both maps in `extra` and
the SQLite reader exposes them on the tag. See the [command interface
example](libraries.md#command-help).

An [interpolation field](interpolation.md#string-and-field-options) can
opt into the same invocation policy with `commands = true`. Its body
defines the command context for completion and signature help.

A scanner can also return a fifth result, `commands`, keyed by command
name. Each list contains literal `parent`, `spelling` and `line` observations.
These are hints from source, separate from declarations and references.
The worker persists them in [the project database](database.md#schema).
An unsaved file masks its saved examples.

Packages may opt into `path` and provide an `external` callback to discover
[installed commands](libraries.md#installed-commands). The executable
inventory and parsed completion data live in memory for the current editor.
They never become project symbols, references or navigation targets.

## Provide a library

Put standard library stubs in `languages/<package>/libraries/stdlib/`.
To add a personal library, use `USERDIR/slp/libraries/<package>/<library>/`.
Group files by module or type. Document each declaration and overload,
including parameter types, results and usage. Use the language's native
syntax where possible. For formats without suitable declarations, use the
[`.api` annotation format](libraries.md#formats-without-declarations).

For property completion the worker stores `@value` spellings in order
in `extra.values` and optional Markdown descriptions in `extra.value_docs`.
The SQLite reader exposes the array as `tag.values` and the descriptions
as `tag.values.descriptions[spelling]`. Language rules can narrow these
[choices at the caret](rules.md#context-sensitive-completion) without
changing the stored list.

For [relative path completion](rules.md#relative-path-completion), a
language declares [`file_paths`](rules.md#import-operands) for literal
operands or returns a destination range and `paths` from `word_range`
for other syntax. The package controls the directory and spelling.
A worker lists the directory on demand. The list stays in memory briefly
and creates no symbol records. A package can combine these choices with
indexed declarations, as EditorConfig does for section names.
The `imports` rules still determine navigation for a complete import.
Packages using `modules` also look up filenames published with the
project index. Header and module candidates have separate inventories.
When a package is checked out separately, its [named entry point](rules.md#imports-and-context)
can establish the public import prefix for navigation and module completion.

The indexing worker reads stubs as text and stores symbols in a separate
library index. It never executes the stubs. Packages can also [map a public
import name to a stub](rules.md#library-scanning). For example, Alt+D on
`#include <vector>` opens `vector.hpp` when the project has no matching header.
[Header contexts](rules.md#header-paths) use the same public name for
completion. They combine library names with indexed source paths, including
directory suffixes such as `SDL3/SDL.h`.

For installed source, a package can declare [`import_search`](rules.md#installed-library-search).
The worker takes the literal `spec` recorded by `s:import`, checks for
existing project and personal interface matches, then tries relative
candidates under approved directories. The package declares [filename
templates, directory members, manifest entry points and optional tools](imports.md).
`literal` preserves exact filenames during navigation and can be a
predicate for languages mixing module and file imports. `Search.new`
prefers installed declarations over bundled ones unless the package
overrides `prefer_installed`. `interface` selects
declaration files within a package, and `exports` can limit its public surface.
`packages` registers project-relative directories and trusted cache layouts
using static metadata. A package entry point already present in the project
index gains a lookup alias and keeps its existing source identity.
The [package context](rules.md#installed-library-search) provides checked
directory, manifest and source archive access. A rule can select entries
by version or map an import to a different relative filename. A source
archive member has a virtual path and opens in an untitled buffer.
A single import can select several files. Several imports can also point
to one file. The worker validates each path, bounds traversal and handles
cancellation and [cache reuse](database.md#installed-library-records).
It passes the source through the importing language's ordinary scanner.
The resulting `external` file retains its public `import_name`, alternate
spellings in `import_aliases`, path and declaration positions. Only library
queries see these declarations.

After editing a library, run
**SLP → Reload Language Definitions**. After changing scanner code, restart
Pragtical and run **SLP → Rebuild Index** for the affected language.

See [library authoring](libraries.md), [storage](database.md) and
[testing](testing.md) for implementation details and verification.
