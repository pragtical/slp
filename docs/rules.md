# Writing a language package

Put `definitions.lua` and `rules.lua` in `languages/<package>/`. Choose a
short folder name containing letters, digits and underscores. Discovery
uses the `language` name in [definitions](definitions.md). It needs no
central registration. Rules are executable plugin code and load only from
the bundled directory. Personal library files and project caches are data.

## Start with the closest scanner

For a language using braces, an explicit `fn` keyword and arrow return
types, this is a complete `rules.lua`.

```lua
return require("plugins.slp.scanners.language").build {
  name = "Wire",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "fn",
  types = "class struct interface",
  variables = "let const",
  blocks = "braces",
  literals = { string = "Text", integer = "Int", array = "List" },
  imports = { import = true },
  package_keyword = "package",
  constructors = { "^new%s+([%w_.]+)" },
  bases = { extends = true, implements = true },
  receivers = { this = "owner", super = "base" },
  instance_fields = "."
}
```

Use these settings with `style = "code"`.

| Setting | Purpose |
| --- | --- |
| `comment`, `block` | Literal line marker and pair of block delimiters |
| `functions`, `types`, `variables` | Whitespace-separated declaration introducers |
| `blocks` | `braces`, `end` or `indent` for lexical ranges |
| `fold` | Lowercase declaration keywords before lookup |
| `member_keywords` | Allow keywords as method, field and constant names in brace-delimited classes |
| `callable_members` | Set of declaration kinds whose functions can have their own members. See [call results](#call-results). |
| `callable_bindings` | Additional symbol kinds that may hold a function. An untyped global of one of these kinds in an unrelated file may borrow an unambiguous library call result. Defaults to declarations with a signature only. |
| `qualified_keywords` | Allow keywords as segments of qualified names and namespaces |
| `receiver_list`, `trailing_types` | Receiver before the function name, and type after a variable or parameter list |
| `receiver_group` | Opening delimiter, closing delimiter and receiver name for a separate receiver group |
| `raw_strings`, `single_quotes` | Enable backtick strings or disable single-quoted strings |
| `generics`, `constructor_params` | Skip generic arguments and capture primary constructor signatures before base names |
| `package_keyword`, `import_group` | Introduce a package or a parenthesized group of imported paths |
| `file_class`, `file_base` | Keywords for a script that declares one outer class and its parent |
| `bases`, `base_arguments` | Map an inheritance marker to `true` or a closing delimiter. Skip a balanced pair of argument delimiters after each base |
| `inheritance` | Ordered patterns capturing a base from an assignment that defines a class |
| `type_bindings` | Set of type keywords on the right of a binding, as in Zig and Odin |
| `type_separator`, `end_labels` | Optional separator before a type name and whether to skip the trailing tokens on an end line |
| `typed_lines` | Ordered patterns for a typed declaration on its own line. Capture the type, the byte offset `()` and the name. See [Fortran](../languages/fortran/rules.lua) |
| `parameter_labels` | Use the inner parameter name before a colon in a two-name parameter, as in Swift |
| `import_search` | [Installed filenames, search directories and optional tools](#installed-library-search) |
| `exports` | Public names, aliases, default exports and returned module objects |
| `factories`, `returns` | Call results and inference from a function body |
| `branches` | Conditional assignments visible at the caret |
| `loops` | [Iteration variables](#iteration-variables) and their lexical scope |
| `sigil_variables` | [Separate variable and bare names](#sigiled-receivers) |
| `sigil_bindings` | [Variable completion after a sigil](#variable-completion-after-a-sigil) |
| `allow_bare` | [Visibility of unqualified declarations](#bare-declarations) |
| `display` | [Qualified symbol labels](#qualified-symbol-labels) for search, documentation and hints |
| `contexts`, `value_contexts` | Symbol ranges and catalog value choices at the caret |
| `receivers` | Map instance names to `"owner"` and parent names to `"base"` |
| `receiver_parameters` | First parameter names that stand for the enclosing instance or class |
| `instance_fields` | Literal separator between a receiver and a field on assignment |
| `construction` | [Constructor candidates and parameter hints](#constructor-completion-and-signature-help) |
| `constructors` | Ordered Lua patterns capturing a constructed type at the start of an assignment expression |
| `dynamic_returns` | Return markers that preserve the type of the receiver at the call site |
| `impl` | Keyword that opens a type implementation block |
| `binding` | Function keyword on the right of an assignment |
| `inline_assignments` | Capture assignments that occur partway through a line |
| `literals` | Type names for `string`, `integer`, `float`, `boolean`, `array` and `object` |

The `typed` style uses the C-family declaration scanner. The optional
`control` string replaces its default space-separated list of control words.
These words cannot introduce a function declaration or a call. Omit words
that can be ordinary identifiers, such as `throw` in AngelScript.

Set `type_alias` to the introducer for a record with a trailing name, such as
`typedef`. For an anonymous record, the scanner attaches fields when the
closing brace reveals the name. The type jump lands on that name and its
documentation comes from the start of the declaration.

For the brace scanner, `type_modifier(kind, current, following, after)`
can recognize extra words around a declared type name. It runs when the
next token is another identifier. Return `"prefix"` to discard `current`
and use `following` as the name, `"suffix"` to consume `following` while
keeping the name, or `nil` to stop. The scanner repeats this check after
each consumed modifier. Without the callback it keeps the first identifier.
The [C++ rules](../languages/cpp/rules.lua) use this for declarations such
as `class KIT_API KIT_WARN_UNUSED Panel final : public View`. Check that
an ordinary `struct Point origin;` still declares a variable.

### Forward declarations

Set `forward_types` to a map from declaration kinds to matching type families.
For example, [C++](../languages/cpp/rules.lua) groups `class` and `struct`
under `"record"` so that `class Panel;` can resolve to `struct Panel { … };`.
Keep incompatible kinds such as `union` in separate families. If the map is
absent, the resolver leaves declarations with missing ranges alone.

Emit the tag at the first name in `typedef struct Node Node;`. A distinct
trailing alias gets a separate `type` symbol with `typeref = "Node"`. A
forward declaration has no `last` or `stop`. Use `s:close` to set both for
a body, including an empty one. Definition lookup prefers bodies in the
same scope and family. For a shared header, navigation also searches the
`compatible` language indexes if the current index has no body. An opaque
type still has a declaration to jump to.

### Declaration and file pairing

For the [two-way toggle](usage.md#switch-between-declarations-and-implementations),
emit a callable declaration with kind `prototype` or `declaration` and
a body with its normal callable kind. Keep the same name and canonical
scope on both records. Provide the signature and parameters at both sites.
The toggle also understands the type families in `forward_types`.

For a qualified definition, emit the callable at the exact byte column
of its name and keep its owning scope. When the caret or selection matches
that name on the recorded line and a configured accessor precedes it,
`Context.symbol` sets `query.declarator` to the callable. This lets SLP
resolve an instance method in `void Panel::draw(int x) { … }` or a Kotlin
extension in `fun Panel.draw(x: Int) { … }`. Ordinary calls still go through
the package's [accessor policies](#member-operators-and-call-signatures).

- `signature_key(tag)` optionally returns a comparable string for an
  overload. SLP calls it on the source and candidate. If either result is
  absent, SLP checks the signature text and then the ordered parameter
  types. [C](../languages/c/rules.lua) and C++ keep pointer and reference
  qualifiers while allowing different argument names and defaults.
- The typed brace scanner calls `callable_scope(line, col, scope, owner)`
  for a possible qualified definition outside a function. It passes the
  source line, the name's one-based byte column, the enclosing scope and
  its symbol, if any. Return the qualified owner or `nil` for ordinary
  scanner behavior. [C++](../languages/cpp/rules.lua) and
  [HLSL](../languages/hlsl/rules.lua) use this to associate
  `ui::Button::click` with the scope `ui.Button`.
- For an implementation callable only through an interface, return the
  implementing scope first and the interface scope second. In
  [C#](../languages/csharp/rules.lua), `void IPanel.Draw(int x) { … }`
  inside `UI.Panel` returns `"UI.Panel", "UI.IPanel"`. The second scope
  drives declaration pairing. The implementation stays under its class
  in the outline, and the class receiver cannot call the interface method
  directly. Omit the second result for ordinary members.
- Set `source_extensions` and `header_extensions` to sets of suffixes
  without the dot. A source suffix takes precedence when headers can also
  be compiled directly. Without `source_extensions`, SLP skips file pairing.
  Matching stems or corresponding declarations identify candidates.
  Includes and proximity help order them. Shared headers can also use
  `compatible` indexes.
- A brace grammar can define `source_local_modifiers` as a set of words
  that give a declaration file-local visibility in a source file. For
  example, C uses `{ static = true }`. A private helper in another source
  file cannot supply the body of a public prototype. This option leaves
  class members and header declarations alone, so a header can still
  supply inline functions to its includers. Without a matching path or
  modifier, ordinary visibility applies.

For grammars with `conditionals`, the brace scanner saves a short display
label in `extra.condition` for callables inside conditional branches. SLP
offers each candidate separately and leaves the choice of build target
to the user.

### Other declaration options

Set `property_accessors` to the tokens introducing an accessor
body and `inferred_types` to placeholder types such as `auto` that permit
inference from the initializer or return statements.

For a grammar with case-insensitive keywords, set `fold = true` and use
lowercase entries in `rules.symbols`. The scanner checks identifier tokens
against that table after native tokenization. Compare `token.word or
token.text` with a keyword. Emit declarations from `token.text` to retain
the exact source spelling and byte position. Folding applies to keyword
recognition only. Both keyword-as-name options default to off.
[PHP](../languages/php/rules.lua) enables them so `Class LogBook` opens a
class and `public function Class()` declares a member with that spelling.

Brace grammars can supply a `conditionals` table. Set `marker` to the
directive prefix, optionally set `continuation` to a line continuation
character, and map directive names to `"open"`, `"branch"` and `"close"`.
Each alternative starts with the scopes and pending declaration at the
opening directive. The last alternative supplies the state for the code
after the conditional. All alternatives contribute symbols. See the
[C directives](../languages/c/conditionals.lua) for a reusable example.

All scanners can map a directive to `"skip"` in `conditionals`. For example,
`pragma = "skip"` consumes `#pragma warning(...)` and any continued lines
while preserving the current scope, pending declaration and conditional
branch. The single-character `marker` or optional `alternate` must be the
first non-whitespace character on the line. Use lowercase directive names
with `fold`. Identifiers remain available to reference search. Leave
symbol-producing directives such as C's `#define` to their token patterns.
In a brace grammar, the token pairs `directive` and `macro` or `directive`
and `header` identify a macro definition or a header reference. The
scanner records calls in macro replacement text and keeps modifiers and
braces there from changing the next declaration. A standalone directive
can also provide a [restart position](database.md#incremental-buffer-updates).
The shared language builder treats branch directives as `"skip"` outside
the typed brace scanner, so a package such as Fortran can reuse the C
preprocessor rules without adopting its scope handling.

Set `conditionals.reference_kinds` to a set of declaration kinds whose
mutually exclusive definitions share a binding for reference search and
rename. For example, `{ macro = true }` groups definitions of the same
macro in sibling branches of a single `#if` chain. The scanner groups nested
conditionals from the inside out. Each arm can contribute at most one
independent binding per kind, name and scope. An arm with a redefinition
prevents the outer merge. Without this option the scanner leaves the
declarations separate. The outline retains every declaration either way.

Set `enum_kind` to the type keyword that introduces comma-separated enum
members. For a language with scoped enums, `enum_modifiers` is a set of
keywords permitted before the name, as in `enum class Mode` in C++.

Use `compatible = { "C" }` to let declarations in files shared by two
languages find implementations in the other index. The other package's
file matchers must also accept the current filename. For example, a C++
document ending in `.h` can find a function defined in a `.c` file.

For a container grammar, supply `structure` to the shared builder as in
[JSON](../languages/json/rules.lua). Map each opening token in `containers`
to a closing token in `close` and a symbol `kind`. Add `indexed = true` for
arrays. Use `key` for the key/value delimiter and `separator` for the entry
delimiter. The optional `number` pattern matches a complete numeric token.
`types` maps individual literal words to symbol kinds. The scanner retains
the original spelling of keys, assigns zero-based array positions and
tracks ranges through the closing delimiter. It shows up to 128 levels.

The record styles in [records.lua](../scanners/records.lua) recognize
headings, labels, configuration keys and shell functions.
Check the [catalog](languages.md) for related packages. A dialect can return
a parent's rules directly. Copy any table you need to modify, as loaded
modules are shared in the editor.

During pre-release development, keep the existing rule revision and use
**Rebuild Index** when the scanner starts recording different information.

For a line-oriented grammar supply `records`. Each entry contains a kind and
an anchored Lua pattern. The first capture `()` returns a byte position, the
next captures the name, and a third may capture a complete parenthesized
signature. The scanner uses the first match per line. With `fold = true`
patterns match lower-case text and the symbol retains the original spelling.
See [CMake](../languages/cmake/rules.lua) and [Erlang](../languages/erlang/rules.lua).

## Embedded languages

Declare `embeddings` in the host package. The [embedding guide](embedding.md)
covers marker pairs, dynamic selection, layering and project visibility.
Use [interpolation](interpolation.md) for substitutions that keep the same
language.

For a grammar that needs more than a marker pair, define
`embeddings.scan(spec, text, previous, emit, line, path, ahead, offer, group)` in the
package's `rules.lua`. Without this callback the engine uses
`Embedding.markers` with the same arguments. A callback can delegate
to that helper and wrap `emit` to preserve host expressions inside a guest.

- `spec` is the embeddings table. `text` is the current line, including
  its newline when present. Higher-priority regions are blanked. `line`
  is one-based and `path` can be nil.
- `previous` is the state returned for the preceding line or nil at the
  start. Treat it as immutable because incremental scans reuse it. Return
  the next state, or nil to reset. Do not hold source buffers in the state.
- For a whole-line block, the returned state can include
  `outline = { name = "Lua", kind = "code", col = 3, guest = "Lua" }`.
  Create the table on the opening line and reuse that same table until the
  closing line. Omit it on the closing line. `col` is the opening marker's
  byte column. `guest` optionally selects the language that owns nested
  declarations, such as HTML in a block containing a script. Without
  `outline`, guest roots appear directly in the enclosing host section.
  The editor derives the range from the current lines, including after edits.
  See [fenced examples](embedding.md#fenced-examples).
- Call `emit(first, stop, language, mode, exclusive)` for each guest
  range in ascending order. Use one-based byte columns with an exclusive
  stop, allowing `#text + 1`. Adjacent regions are allowed. Equal bounds
  create an empty insertion point. Omit `mode` or pass false for a regular
  region. Pass true to mask delimiters from all scanners while routing
  their positions to the specified language. Pass `"lookup"` for fragments
  such as [query strings](embedding.md#query-strings) that should only
  provide language context at the caret.
  Set `exclusive` to return control at the stop column. By default, the
  caret immediately before a closing marker still receives guest help.
- To isolate a fragment during lookup, pass a fresh table as `mode`.
  For example, HTML calls `emit(first, stop, "CSS", region)` with
  `region = { kind = "declarations" }`. Reuse the same table for each line
  of one attribute. A new table starts a separate region even when its
  `kind` is identical. Guest rules receive the kind in `doc.slp_region`.
  Their text view masks other regions and ordinary blocks of that language.
  Ordinary blocks also mask the isolated regions. Indexing still sees
  all regular and isolated declarations.
- `ahead(offset)` reads up to 128 following lines and returns nil outside
  that range or after EOF. Rows using lookahead are recomputed on edits.
  Use it sparingly, for instance to confirm that a Go comment precedes
  an import of C. Nested fragments have no lookahead.
- `offer(targets, kind, first, stop, marker, options)` contributes a name to the
  listed languages while leaving the region and caret in the host.
  `targets` is an array of package language names. `kind` is the symbol
  kind in each target. Use a nonempty byte span with an exclusive end.
  The source spelling determines the lookup key. An optional `marker`
  prefixes the declaration displayed in the popup. For instance, HTML
  calls `offer({ "CSS", "Sass" }, "class", first, stop, ".")` for each
  static class name. A masked expression touching the name invalidates
  it. Omit this call when a host has no additional symbols to share.
  The optional final table supports `fold = true` to lowercase the key and
  `hidden = true` to reserve a name for grouped lookups. Both default to
  false. Use a second call with `{ detail_for = key }` and the same kind
  to associate a source span with that key in the current group. The
  first detail wins. The name and detail can be on separate lines.
  Limit detail length in the host scanner. Never attach executable
  expressions or fragments of a masked value.
- `group(targets, name, kind, col)` opens a named group before its
  `offer` calls. Use `group(targets, name)` to close the nearest matching
  group, including for a self-closing element. Use the same name spelling
  in both calls. `col` is the one-based byte column of the opening name.
  Group names are hidden from ordinary completion and the outline.
  Without groups, only the first location of a contributed name and kind
  per file is recorded. Within groups, the engine records the first
  location in each group, in source order. The lexer can reuse unchanged
  lines because the engine replays these calls when rebuilding the tree.

Keep callbacks deterministic in the editor and worker. The worker receives
file matchers for project hosts and scans a projection in a single pass.
The editor keeps separate token caches, rechecks the line state after
edits and merges the language trees only for display. See
[HTML](../languages/html/rules.lua) and
[Inno Setup](../languages/iss/rules.lua) for two examples.

## Nested outlines

Document symbols merge declarations and file-level locals in source order.
A local can own child declarations while remaining private to its file.
A block-scoped local has an end position, even in an unfinished block.
It stays available for contextual completion without appearing as a root.

Keep searchable identifiers at their original source positions. When
several identifiers share a declaration, give the first tag an
`outline = { name = display_text, line = line, col = col }` table.
Set `outline = false` on any remaining tags that share that row. Only
`name` is required. The optional position overrides the jump target in
the Symbols tree in either layout. The tag's original range end,
depth and kind still apply. These display overrides are built for open
buffers. Project lookup and SQLite use the individual identifiers.

For example, [CSS](../languages/css/rules.lua) presents
`fieldset.closed > div, #sidebar .note` as one row starting at `fieldset`.
The names `closed`, `sidebar` and `note` each retain their own source
column for completion and navigation. Purely structural rows such as
`fieldset legend` have no project identifier. Give these rows
`indexed = true` as for array positions. The CSS scanner limits the
display text of a long selector list to about 1 KiB.

For headings and sections, use `levels` with the record kinds that open a
group. For example, [INI](../languages/ini/rules.lua) uses
`levels = { section = 1 }`. Each property belongs to the current section.
A new section closes the previous one. For varying heading levels, a
function takes the visible line text and captured name and returns the
level. Larger numbers nest under the last smaller level. Returning nothing
leaves the record as a leaf. A second return value can supply a normalized
dotted path. [TOML](../languages/toml/rules.lua) uses this to nest a table
under an open parent only when the paths agree.

For delimited records, set `record_blocks` instead of `levels`.

```lua
record_blocks = { open = "{", close = "}", separator = ";" }
```

The record preceding the opening token becomes the parent. The scanner
checks for another record after the opener or optional separator, including
on the same line. Anonymous blocks preserve the previous parent.
`emit_open = true` lets the opening token itself declare a symbol.
Use `start_pattern` and `end_pattern` for line-oriented markers. An optional
`prepare(scanner, tag)` callback runs immediately after a record matches.
It can consume a bounded parameter group before the opening token, as in
[Tcl](../languages/tcl/rules.lua). Without it the scanner continues normally.
Set `record_blocks.label` to a Lua pattern whose first capture supplies
the block's display name. It matches the trimmed header before the
opening token, or the opening line for `start_pattern` rules. Headers
longer than 512 bytes keep the original symbol name. See
[Nginx](../languages/nginx/rules.lua) and
[.htaccess](../languages/htaccess/rules.lua).

For prose, `prose = true` disables programming-language string tokens.
`fences` lists patterns whose first capture identifies a delimiter. The
scanner skips lines through a matching closing fence. See
[Markdown](../languages/md/rules.lua).

The [markup scanner](../scanners/markup.lua) pairs opening and closing
element names. Set `markup.id` to the attribute used for a row's display
name and jump position. To customize the label, set `markup.attributes`
to a set of additional attribute names and define
`markup.label(element, attributes)`. The callback receives the element
spelling and quoted attribute values with their delimiters removed,
including the ID if present. Only values up to 256 bytes are collected.
Return a display string or omit it to keep the original name. The
`fold`, `empty` and `raw` settings control case
matching, elements without end tags and elements containing raw text.
The builder's `opaque` list contains delimiter pairs with an optional third
escape character. Use it to skip XML CDATA or multiline TOML strings.
[HTML](../languages/html/rules.lua) shares its element settings with the
template packages. This scanner follows explicit nesting and does not
infer every optional closing tag.

For a custom grammar use [the structure helpers](../scanners/structured.lua).
`Tree.emit(scanner, parent, token, kind, indexed)` takes the actual parent
tag or `nil` at the root. Emit parents before children in source order.
Depth determines the tree, so repeated names and keys containing dots
remain distinct. Set `indexed` for synthetic array positions to exclude
them from project searches. At the depth limit the helper returns nothing.
Set `last` and exclusive `stop` on every row. Use
`Tree.finish(scanner, tag, nextToken)` for a block ending before the next
record, or omit the token at end of file.

[YAML](../languages/yaml/rules.lua) combines indentation with the same
flow collection reader used by JSON. After consuming the opener, call
`Tree.container(scanner, spec, container, owner)` to attach its contents
to an existing row. An optional `spec.boundary(owner, token)` returns true
to stop before a later line when the closing delimiter is missing. By
default parsing continues to the matching delimiter or end of file.
The YAML scanner follows source structure. It leaves aliases unexpanded
and does not resolve merge keys or evaluate embedded scripts.

## Write a custom scanner

Use a private syntax when a language needs its own tokens or scope rules.
This minimal alternative recognizes functions and calls and pairs bodies
with braces. It uses the native tokenizer through [scanner.lua](../scanners/scanner.lua).
It never registers the grammar with `core.syntax` or modifies highlighting.

```lua
local rules = {
  name = "Wire symbols",
  imports = { import = true },
  patterns = {
    { pattern = "//.*", type = "comment" },
    { pattern = { '"', '"', "\\" }, type = "literal" },
    { pattern = "[%a_][%w_]*", type = "name" },
    { pattern = "%s+", type = "space" },
    { pattern = "[(){};,:]", type = "punct" }
  },
  symbols = { fn = "function" }
}

function rules.extract(s)
  local pending
  while s:peek() ~= s.eof do
    local t = s:take()
    if t.role == "function" and s:peek().role == "name" then
      pending = s:emit(s:take(), "function")
      s:signature(pending)
    elseif t.text == "{" then
      s:open(pending)
      pending = nil
    elseif t.text == "}" then
      s:close(t)
      pending = nil
    elseif t.text == ";" then
      pending = nil
    elseif t.role == "name" and s:peek().text == "(" then
      s:reference(t)
    end
  end
end

return rules
```

Patterns are ordered. Put comments, strings and compound tokens before
generic names. The stream skips spaces and comments. It separates native
`normal` and `punct` runs into individual tokens and preserves string tokens
as `literal`. Tokens carry `text`, `role`, `line` and `col`. Columns refer to
one-based UTF-8 byte positions in the original line. A split token must
keep its adjusted column so navigation lands at the right character.

## Scanner operations

`Scanner.scan(language, lines, cache, checkpoint, options)` returns
declarations, references, locals and imports. Pass `options.path` for a
project document so `s.file_role` can be `"header"` or `"source"` when
the package defines [file pairing](#declaration-and-file-pairing). Otherwise
the role is `nil`. The worker can supply an empty `options.occurrences`
table to collect identifier positions or set `options.interface` to scan
library declarations. The options table itself is optional.

| Operation | Effect |
| --- | --- |
| `s:peek(n)`, `s:take()` | Inspect the next token or consume one. Both return `s.eof` at end of file |
| `s:emit(token, kind, scope, doc_line)` | Return a declaration record. The current scope is the default. Locals and parameters go to a separate list. Optional `doc_line` identifies the start of a multiline declaration |
| `s:signature(tag)` | Consume a balanced parameter list and record argument names. Keep a compact signature for argument help and a multiline source declaration for completion. Set `rules.type_first` for C-style parameters |
| `s:type_before(token)` | Look for a qualified type immediately before a declaration |
| `s:open(tag)`, `s:close(token)` | Enter a block and finalize ranges. Opening a callable makes its parameters visible inside |
| `s:qualified()`, `s:namespace(token)` | Consume a qualified name or declare a namespace using the active package's separators |
| `s:is_name(allow_keywords)` | Check whether the next token can be used as an identifier in the current context |
| `s:bases(tag, delimiter)` | Read qualified base names after consuming the configured delimiter and append them to `tag.inherits` |
| `s:skip_group(open, close)` | Consume a complete balanced group within 128 tokens. An incomplete group stays in the stream |
| `s:instance_field(token)` | Emit an assignment on the nearest unshadowed instance as a field |
| `s:reference(token, kind, roles)` | Record a call or other occurrence with its receiver and position |
| `s:import(line, spec, alias, name, default, forward)` | Record a file or module dependency with optional binding, original name, default and forwarding flags |

Assign `typeref` for a value or function result, `inherits` for bases,
`access` for visibility, `container` for an exported object and `exported`
for members of the returned interface. Avoid guessing when the source
doesn't give a reliable answer. Keep token lookahead bounded and consume
input on every loop iteration. The scanner resumes native tokenization
on long rows. The active document reuses rows whose text and incoming
state match. Workers use the same rules without loading the editor UI.

### Identifier references

Use `name` for an identifier or `variable` for the name after a sigil.
The worker collects those roles during the normal scanner pass. The
caret lookup and live buffer search use the same roles. The optional
`reference_roles` set **replaces** this default. For example, C and C++
accept `{ name = true, macro = true }` so a macro definition and its uses
can share a binding. Keep comments, quoted literals and punctuation out
of the set. Use `s:reference(token)` as well for a call that should appear
in **Find Calls** and **Call Hierarchy**. Use the callee's identifier.
Open and close a callable's scope so `last` and `stop` cover its body.
SLP attributes calls to the innermost matching range. A prototype can
provide outgoing calls through its paired implementations. For named
imports, record both the original name and its local alias.

Emit locals with precise token positions and close their blocks. If a
scanner emits an assignment to track a changed type, set `tag.write = true`
on the returned live record. This lets a previous visible declaration
keep its identity. Leave the flag unset for a new declaration that shadows
an outer binding. Separate variable names follow `sigil_variables`.

The optional `reference_filter(lines, line, col, name)` callback can
return `false` to exclude a bare use before resolving a local or project
name. Other return values and an absent callback allow normal resolution.
`lines` is the current language projection, `line` and `col` are one-based
and `col` is a byte offset. Explicit declarations and member access use
their own resolution paths. JavaScript and TypeScript exclude a property
key in `{count: count}`. Lua uses the same hook for `{count = count}`.

For an unambiguous namespace separator, a package can implement
`reference_namespace(text, col, name)`. It receives the projected source
line, one-based identifier byte column and token spelling. Return the
original path through the token and a boolean indicating whether it
starts at the root. Returning no path uses ordinary member and lexical
resolution. SLP resolves a supplied path with `qualify`, considering
aliases and the current namespace for relative paths. PHP uses this for
segments followed by `\`, which keeps a namespace distinct from a class
with the same name. Repeated declarations of a namespace share its
qualified name.

Set `reference_imports = true` to require import evidence for bare names
from other files, as in Python. A set of kinds restricts the check to
those declarations. For example, `reference_imports = { macro = true }`
requires a direct or transitive include for a macro in a different file,
while an external function can resolve without one. By default a unique
project global can be visible without an import. Qualified lookups follow
the package's namespace and receiver policies. Test an unrelated declaration
with the same name, an alias and a shadowing parameter in the
[reference tests](../tests/references.lua).

## Imports and context

`rules.imports` maps a line's first token text or role to `true` for a
simple import or to a function `function(text, add)`. The callback calls
`add(spec, alias, name, default, forward)` for each binding. Reuse
[the shared helpers](../analysis/imports.lua) for module lists, literal paths and
named imports. See [Python](../languages/python/rules.lua) for `from`,
[JavaScript](../languages/javascript/rules.lua) for re-exports and
[C](../languages/c/rules.lua) for includes. Call `s:import` directly for
multiline forms. Mark a forwarding edge only if its names should
be visible to an importer of this file.

Use `directory_modules` to identify package entry points. A table such as
`{ init = true }` lets a file named `core/init.lua` represent `core`.
Set it to `true` when all source files in a directory contribute to the
package. For quoted imports, mark the path token as `literal` so **Go to
Definition** can distinguish it from a binding with the same spelling.
Declare [import operands](#import-operands) to offer candidates while
the user is still typing a path.

SLP checks the path relative to the importing file first. Explicit relative
paths stay local. For other imports, SLP also matches module suffixes and
prefers the nearest search root containing the importer. For example, in
`src/core/view.lua`, importing `core` prefers `src/core/init.lua` over
`src/core/commands/core.lua`. Equally ranked matches remain available for
selection. Interactive lookups only use indexed paths. The indexing worker
can also [locate installed source](#installed-library-search) for unresolved
imports. It never evaluates an import or executes imported code.

For a standalone checkout, the installation path can have extra directories.
Suppose `widget/init.lua` imports `vendor.widget.ui.panel`. If no indexed
path matches the full name, SLP can resolve it to `widget/ui/panel.lua`.
The enclosing directory must match a component of the import and its named
entry point must import through that prefix. Other files inside `widget`
can then use the same prefix for navigation and module completion.
Explicit relative paths and literal filenames keep their usual meaning.

SLP caches the immediate targets of forwarded imports in memory. A source
edit invalidates that file's entries. Adding or removing a module or
editing a package entry point clears the cache because these changes
can affect imports in other files. A custom
`module_paths` resolver bypasses this cache. Each lookup still computes
its own visible names, preferred paths and transitive imports.

For Lua, see [returned tables and aliases](../languages/lua/rules.lua).
An assignment such as `local common = require "path.to.lib"` binds the
receiver to matching indexed modules. A module returning a table can
provide fields and methods through `common.`. A local shadowing the alias
takes precedence. PHP project declarations stay searchable without imports.
An explicit namespace or import helps narrow duplicate names. Dynamic
autoloaders and runtime module search paths are never run.

### Installed library search

Any package that records imports can use the
[`import_paths` setting](imports.md#choosing-a-directory). Without an
`import_search` rule the worker tries the spelling as a relative filename.
See [installed library search](imports.md) for the layouts and environment
variables already supported. The scanner must record the import first.
For a single literal use `Imports.literal(pattern, ...)` as the parser in
`imports`. The first matching pattern captures the exact source spelling.
Use an anchored pattern and let the scanner discard comments and strings.

Most packages can use [`Search.new`](../libraries/importsearch.lua). Pass its result as
`import_search` in the package rules or lexical builder.

```lua
local Search = require "plugins.slp.libraries.importsearch"

local search = Search.new {
  env = { "EXAMPLE_PATH", "EXAMPLE_HOME/src" },
  unix = { "/usr/local/share/example" },
  names = Search.dotted,
  files = { "?.src", "?/init.src" },
  folders = { "?" },
  member = Search.members("src"),
  relative = true,
}
```

- `names(spec)` returns one stem, an ordered array of stems, or `nil` to
  skip the import. The default stem is the original spelling. `Search.dotted`
  maps dots to slashes and `Search.qualified` maps double colons to slashes.
  `Search.owners(path)` includes successively shorter parent paths for
  languages that import a symbol from a module.
- `files` and `folders` contain ordered templates. Each `?` expands to the
  stem. The worker tries files first. For a directory, supply `member`
  to choose its files. `package_names(spec)` can return a separate list of
  directory stems, for example to avoid treating every enclosing namespace
  of a class as an imported package.
- `env` names path-list variables with optional subdirectories. The example
  appends `/src` to each `EXAMPLE_HOME` entry. `unix` lists fallback paths
  for non-Windows hosts. `roots` can add locations between these two steps.

The helper also passes through `entry`, `probe` and `relative`. A package
can supply the following lower-level policy directly for custom layouts.

```lua
import_search = {
  candidates = function(spec)
    if not spec:match("^[%w_]+[%.%w_]*$") then return {} end
    local path = spec:gsub("%.", "/")
    return { path .. ".src", path .. "/index.src" }
  end,
  roots = function(add, platform, getenv)
    local home = getenv("EXAMPLE_SDK")
    if home then add(home .. "/modules") end
    if platform == "Mac OS X" then add("/opt/example/modules") end
  end,
  children = true,
  relative = false,
  probe = {
    args = { "--print-module-dirs" },
    parse = function(output)
      local paths = {}
      for line in output:gmatch("[^\r\n]+") do
        paths[#paths + 1] = line
      end
      if paths[1] then return paths end
      return nil, "No module paths reported"
    end,
  },
}
```

- `candidates(spec)` receives a literal import with forward slashes.
  Return an ordered array of relative filenames and an optional second
  array of package directories. Return `nil` or two empty arrays to ignore
  the spelling. Omit the callback to try `spec` as written.
  [Lua](../languages/lua/rules.lua) maps `a.b` to `a/b.lua` and
  `a/b/init.lua`. [Python](../languages/python/rules.lua) tries `.pyi`,
  `.py` and package `__init__` files.
- `literal = true` compares full filenames when resolving indexed imports.
  The default also tries extensionless stems and directory modules. Use
  literal matching for include directives that distinguish `x` from `x.h`.
  For languages with both forms, `literal(spec)` returns a truthy value
  for a filename. For example, `literal = Search.members("rb")` leaves
  extensionless Ruby module lookups alone.
- `prefer_installed = true` allows installed files to satisfy a spelling
  already in the bundled library. A predicate `prefer_installed(spelling)`
  can opt in selectively. `Search.new` defaults to installed sources.
  Set `prefer_installed = false` to keep bundled matches. A low-level
  table without the field accepts the bundled interface.
  Project and personal sources keep priority. Leave the bundled catalog
  loaded so missing declarations remain available in shared scopes.
- `member(filename)` accepts immediate children of a package directory.
  The first directory with eligible files supplies the group. The helper
  `Search.members("ext", "other")` checks filename extensions. See
  [Go](../languages/go/rules.lua) for exclusions. If any eligible files
  also match `interface(filename)`, the worker selects only those files.
  The default includes all eligible members.
- `exports(symbols, lines, path)` returns the declarations to publish
  after a newly read installed file has been scanned. It receives ordinary
  scanner records and one-based source lines. Keep the original coordinates.
  The default publishes all declarations. [V](../languages/v/rules.lua)
  uses this hook to qualify public names with their module.
- `entry(spec, read)` can return an ordered list of filenames for this root
  before normal candidates. `read(relative_name)` returns up to 64 KiB of
  manifest text or `nil`. Treat it as data, handle invalid input and keep
  a fallback when a manifest is missing. See the [JavaScript and TypeScript
  policy](../languages/javascript/search.lua).
- `packages(project)` runs once per project root on the first applicable
  lookup in a worker pass. Without it, no package directories are added.
  The worker supplies these helpers.
  - `project.read(name)` returns a project-relative manifest up to 2 MiB
    or `nil`. Treat the contents as untrusted data. `Search.json(text)`
    decodes a table and returns an empty table for missing or malformed
    JSON. Check the types of its fields before using them.
  - `project.add(directory, map, pattern, suffix)` registers a directory
    below the project. Pass `""` for the project root itself. A Lua
    pattern selects matching immediate subdirectories. The optional suffix
    selects a directory under each match, as in Python virtual environments.
  - `project.dirs(directory)` lists immediate non-hidden directory names
    in sorted order. `project.files(pattern)` lists up to 64 matching regular
    filenames in the root. Both return an empty list for missing entries.
  - `project.relative(path)` accepts an absolute path with forward slashes.
    It returns a relative name only for a path beneath this root. Pass that
    name through the usual checked helpers before use.
  - `project.at(absolute)` returns a context for an existing, trusted cache
    directory or `nil`. Derive its path only from `project.getenv(name)`,
    `project.home`, `project.platform` or a fixed SDK location. Never let
    manifest values or imports name an absolute root. A cache has the same
    `add`, `read`, `dirs`, `files`, `relative` and `archive` helpers.
    `project.cache(absolute, map, pattern, suffix)` combines `at` and `add`
    for a trusted cache root.
  - `archive(name, accept, strip)` registers a relative ZIP32 archive.
    `accept(member_name)` selects source members by their full names.
    An optional `strip(member_name)` returns the lookup key, for example
    without a module prefix. The original member path stays available for
    navigation. See [JVM sources](../languages/java/packages.lua).
  - Optional `map(spec, files, folders)` receives the normalized import
    and the rule's candidate lists. Leave the lists unchanged and return
    new relative files and directories in the
    same format as `candidates`. A missing match tries the next root.
    Omitting `map` uses the normal entry and candidate rules. See
    [Composer](../languages/php/composer.lua), [Cargo](../languages/rust/cargo.lua)
    and [Go](../languages/go/modules.lua) for static mappings.
- `roots(add, platform, getenv, variants)` supplies automatic directories.
  Pass one absolute directory per `add` call. `platform` and `getenv` are
  Pragtical's `PLATFORM` string and `os.getenv`. For a versioned installation,
  `variants(directory, pattern, suffix)` adds matching immediate subdirectories
  with an optional suffix in reverse filename order. Only use trusted paths
  here. Source text must never supply a root or program.
- `relative = true` tries a dependency beside the importing installed file
  first. It cannot leave that file's search root. `children = true` permits
  a final check one directory below each root, in filename order. Both
  options default to false.
- `probe.args` is a fixed array of arguments and `probe.env` can supply fixed
  environment overrides. `probe.parse(output, platform)` receives combined
  standard output and error on successful exit and the host platform.
  Return an ordered array of absolute directories or `nil, reason`.
  SLP only starts a probe
  when the user sets `import_tools[language]` to a trusted absolute
  executable outside the project. It runs in the executable's directory
  with empty input and no shell. The worker limits the probe to three
  seconds and 128 KiB of output, and remembers the result for the language
  session. Failure leaves the other search directories available.

The [worker](../libraries/external.lua) checks indexed project paths and known library
spellings before searching installed files. It tries registered package
locations, configured paths, probe results, `SLP_<PACKAGE>_PATH` and
language defaults in that order.
Each direct root gets all candidate spellings before any child-directory
search. For example,
`#include <wx/app.h>` can select `/usr/include/wx-3.4/wx/app.h` once the
closing delimiter is present. A partial `#include <wx/` completes from
already indexed headers. SLP does not enumerate the SDK during completion.

The [C family](../languages/c/includes.lua) checks `CPATH` and the dialect's
[include variable](https://gcc.gnu.org/onlinedocs/cpp/Environment-Variables.html).
Windows also uses [`INCLUDE`](https://learn.microsoft.com/en-us/cpp/build/reference/i-additional-include-directories)
and `MINGW_PREFIX/include`. Unix defaults include `/usr/local/include` and
`/usr/include`. macOS adds `SDKROOT/usr/include`, `/opt/homebrew/include`
and the Command Line Tools SDK. The optional probe runs `-E -x <dialect> - -v`
and parses the [compiler search list](https://gcc.gnu.org/onlinedocs/cpp/Search-Path.html).
It skips framework entries. Choose explicit roots for cross-compilation,
project-specific flags or a particular SDK version.

The worker rejects absolute candidate names, hidden components in imported
filenames and symlinks below a root. A package rule may explicitly register
a hidden directory such as `.venv`. For an installed importer with
`relative = true`, leading
`./` and `../` resolve inside its existing root. A path that would escape
is rejected. Each directory search inspects at most 4,096 entries. A package
can contribute up to 256 immediate files. The worker follows imports breadth
first, visits each file once per root and uses the normal language scanner.
It limits a pass to 64 shared search roots, 128 additional package locations
per project, 1,024 child directories per root and 65,536 candidate checks.
A pass reads at most 16 MiB of manifest data and admits up to 32,768
archive members. The ZIP reader limits the central directory to 8 MiB and
each member to 2 MiB both compressed and uncompressed.
Each project root contributes up to 4,096 import
requests and 1,024 files totaling at most 16 MiB per language. The editor's
per-file limit also applies. A live buffer contributes up to 256 import
spellings in addition to those in the saved project. **Index Status**
reports truncated searches. See
[storage and invalidation](database.md#installed-library-records)
and [tests](testing.md#installed-imports).

### Public names and module objects

The same settings work in a custom rules table or the shared builder.
`exports` is optional. Without explicit exports, module completion uses
visible top-level declarations. With explicit exports, it offers the public
spellings and keeps each original declaration as the navigation target.

| Field in `exports` | Meaning |
| --- | --- |
| `named`, `default` | Patterns on the source prefix before a top-level declaration name |
| `marker` | A statement that establishes an explicit interface even if it exports no local names |
| `list`, `item`, `rename` | Capture a single-line comma-separated list, then the original name and optional alias in each item |
| `default_name`, `default_alias` | Pattern capturing an existing declaration and the public name of the default binding |
| `scope` | Pattern capturing an object whose members form the module interface |
| `returned`, `inline` | Top-level return keyword and optional map of opening tokens to the scope assigned by the scanner to an inline object |

The [JavaScript package](../languages/javascript/rules.lua) uses declaration
prefixes and export lists. [Python](../languages/python/rules.lua) uses
`list` and `item` for simple literal lists. [Lua](../languages/lua/rules.lua)
uses `returned` and `inline`. Dynamic export construction and computed
names require more analysis than these single-statement rules provide.

### Structural member paths

Some languages let other files add fields to an existing object. Implement
`rules.member_scope(tag)` to return its exact dot-separated member path.
A second result of `true` limits the lookup to the declaration file. Return
`nil` to keep ordinary type and alias inference. When an intermediate field
has no declaration, the resolver calls `rules.member_scope(nil, parent, name)`
with the resolved parent path and the missing field's name. The callback
may join them to look for indexed children. It never needs to scan a file.

For example, [Lua](../languages/lua/rules.lua) keeps `---@type table` as
type information. For `options.plugins = {}`, members live under
`options.plugins`, including fields added by other files. The global
`table` library has its own functions. A qualified `---@class` on a field
can describe the children of that field with `---@field` declarations.
When the first argument of a wrapper call is a table literal and its first
key matches a declared field, the Lua scanner also includes the literal's
other keys. This is a heuristic for option tables. It does not call the
wrapper or assume arbitrary function arguments become return values.

### Factories and function results

This example uses a custom result keyword. Place the following fields in
the builder table from the first example.

```lua
exports = { named = "^publish%s+" },
inheritance = { "^derive%(([%w_]+)%)" },
factories = {
  spawn = { pattern = "^%('([%w_]+)'%)$", types = { child = "Panel" } },
  open = { receiver = "Storage", type = "File" }
},
returns = { keyword = "yield", stop = "^(.-);" },
contexts = { { pattern = "lookup%('()[%w_]*()", kind = "function" } },
value_contexts = { { pattern = "([%w_]+)%s*=%s*[%w_]*$" } }
```

With these settings, `let Panel = derive(Base);` establishes inheritance.
The result of `publish fn build() { yield spawn('child'); }` is a `Panel`.
A caller completing `ui.build().` can see methods on `Base` and navigate to
their original declarations. This works across indexed files.

Factories are keyed by the final call name. Omit `receiver` for a free
function. A receiver rule matches the resolved receiver during expression
lookup. `pattern` matches the parenthesized argument text. Its first capture
can be the type itself or a key in `types`. `type` provides a fixed result
or a fallback for an unmapped key. With `kind`, the capture names an indexed
declaration whose type supplies the result. With `import = true`, assigning
the result of a bare call also creates a module binding. See
[Meson](../languages/meson/rules.lua) for both forms.

`returns.keyword` opts in to simple single-line inference. `stop` captures
the expression before a statement delimiter. Optional `patterns` capture
types in order before ordinary constructors, literals and bare factories.
`identifier` can capture a returned parameter or local with a sigil.
Explicit types take priority. Unknown or conflicting return statements
discard the guess. This analysis does not prove that all branches return.

### Explicit local declarations

Brace scanners may define `local_declaration(s, token, previous, before)`.
The scanner calls it for a variable token inside a function, before
classifying an assignment. Return true to declare a binding, even if the
initializer is absent. Otherwise ordinary write detection applies.
`previous` and `before` are the preceding two tokens and can be absent.
The PHP package uses this hook for `static $first, $second = 1;` and
`global $config, $db;`.
Type inference follows later writes while Go to Definition follows the
explicit declaration. Class properties use their existing member rules.

### Iteration variables

`rules.loops` maps a loop keyword to a description of the binding list.
For example, the following form recognizes `for (Entry value : items) {`
and records `value` as an `Entry` at its original byte column.

```lua
loops = {
  ["for"] = {
    open = "(",
    separators = { [":"] = true },
    typed = true,
    qualifier = ".",
    skip = { final = true, var = true },
    close = ")",
    body = "{",
  },
}
```

The [shared scanner](../scanners/loops.lua) looks ahead from the keyword.
It leaves the collection expression in the token stream for normal
reference and call tracking. Packages without `loops` keep their usual
declaration rules.

- Set `line_start` to require the first nonspace word on the line. A
  `when(s, head)` callback can check the scanner and keyword token for
  context. Return a false value to skip this occurrence.
- `open` requires one initial token. `prefix` is a set of allowed spellings
  for one required token after it, such as `let` or `const`. Both are optional.
- The default reader accepts comma-separated names followed by one of
  `separators`. Use `tail` for additional required tokens in order.
  For example, Go checks the tokens `=` and `range` after `:`.
- `skip` lists modifiers and grouping tokens to pass over. `ignore` lists
  discarded names such as `_`. With `typed`, a preceding name supplies
  an explicit type. `qualifier` joins parts of a type such as `std::string`.
  Put inferred type markers such as `auto` in `skip`.
- With `body`, the existing grammar must open a block at that token.
  If `close` is specified, the opener must directly follow the closing
  delimiter. Targets are locals of that block. In a Lua loop such as
  `for item in pairs(item) do`, the collection still uses the outer name.
- Use `block = true` to open a local scope at the keyword when the
  scanner already closes blocks on dedent or an end keyword.
  `block = "outer"` opens the block after writing the names into the
  containing scope, as in Ruby's `for`. Use `finish` for a dedicated
  terminator such as Meson's `endforeach`. With no scope option, the
  targets are ordinary writes in the current scope.

For other grammars, supply `targets(s, spec, bind, head)` in place of the
default reader. `s:peek(1)` is the token after the keyword. Call
`bind(identifier_token, optional_type)` for each target. Return the next
lookahead index from which to search for the body. Returning `nil`
discards all proposed targets. Use bounded lookahead without consuming
tokens. `Loops.find(s, first, word)` searches up to token 256, skipping
nested groups, literals and sigiled variable names.

[PHP](../languages/php/rules.lua) looks past the collection to `as`.
It records both names in `$index => &$value` and follows nested `list()`
and bracket patterns. In `[$selector => $value]`, only `$value` is a
target. [Zig](../languages/zig/rules.lua) reads captures after the
collection. See [the loop tests](../tests/loops.lua) for example headers
and expected visibility.

### Assignments and branches

Emit a `variable` at each assignment with the identifier's source line and
byte column. Use `tag.typeref` for an explicit type. Otherwise the resolver
can follow literals, constructors, aliases and the return types of indexed
functions or catalog entries. It resolves an alias where it was assigned.
Later changes to the original variable leave the captured type intact.
The inferred type shown by Symbol Info belongs to the current query.

For a call beginning on the assignment line, the scanner can collect a
multiline initializer and a chain of calls into the stored declaration.
Lookahead uses the native token stream without advancing the grammar. It
stops at 256 tokens, 64 additional lines or 1,536 bytes of normalized text.
Use the package's member operators and give each callable a return type
matching its member scope. No package-specific call parser is required.

By default, the most recent visible assignment wins. To distinguish
mutually exclusive assignments, map the first code token of a line to a
branch action. Both a custom scanner using `s:take()` and the shared code
scanner accept this setting.

```lua
branches = { ["if"] = "open", elif = "next", ["else"] = "else", endif = "close" }
```

`open` starts a group. `next` starts another conditional arm and `else`
marks the final, unconditional alternative. Use `close` for an explicit
terminator or set `indent = true` for a group ending on dedent. See
[Meson](../languages/meson/rules.lua) and
[GDScript](../languages/gdscript/rules.lua).

Inside an arm, writes in its siblings are hidden. After the group, the
previous value remains possible if any path skipped the assignment.
Completion merges known member sets and considers up to 16 alternative
writes per lookup, including nested aliases. Branch information belongs
to the open buffer. The resolver does not evaluate conditions, simulate
loops or infer a concrete type from an unconstrained dynamic return.

### Receivers and inheritance

Declare separators in [definitions.lua](definitions.md). The longest
literal token wins. A language can distinguish member access from a
namespace, as PHP does with `->` and `\`. The index stores canonical dotted
scope paths. It resolves parents in the file declaring the child, follows
imports and walks the hierarchy breadth first. Nearest declarations win,
including overrides. At equal depth it retains candidates for overloads.
The traversal stops after 128 scopes and ignores repeated scopes.

Use `receivers` for a fixed keyword. For an explicit first parameter
use `receiver_parameters`. A scanner can also set `tag.receiver` and
`tag.implicit = true` before `s:open(tag)`. This exposes the name to
closures and allows a local binding to shadow it. Use `dynamic_returns`
for fluent methods whose return type follows the instance, even when a
base declares the method. The [PHP rules](../languages/php/rules.lua)
distinguish this case from a return bound to the declaring class.

For parenthesized base lists, use `bases = { ["("] = ")" }`. A separator
such as `extends` can instead map to `true`. The scanner also accepts
multiple bases, visibility modifiers and qualified names. In a language
that constructs classes by assignment, `inheritance` patterns capture a
base from the start of the right-hand side. A match makes the binding a
class. The current lookup resolves base names in the declaring file.

### Constructor completion and signature help

Declare `construction` in the package's rules. It controls what the user
sees while typing and which declaration supplies arguments. The separate
`constructors` patterns infer the value assigned by a completed expression.

```lua
construction = {
  patterns = { "%f[%w_]new%s+" },
  separators = { ["."] = true },
  kinds = { "class", "struct" },
  method = true,
  declare = true,
  direct = true,
}
```

- Each Lua pattern in `patterns` matches the end of the text before the
  optional path and partial name. Put required whitespace in the pattern.
  For example, `"%f[%w_]new%s*%(%s*"` matches a type argument to `new(`.
  The matcher respects `fold`, sigils, member access and the normal
  string and comment checks. The optional `identifier` is a single-character
  Lua pattern. The default accepts letters, digits, underscores and non-ASCII
  bytes. Omit `patterns` to enable just signature help for direct calls.
- `separators` selects allowed operators from the language definition.
  A separator listed in `namespace_operators` also enables navigation
  through child namespaces. Inside `Example`, PHP can resolve both
  `new Module\` and `new \Example\Module\` one segment at a time.
  A namespace never supplies the parameters of a class with a similar name.
- Supply a nonempty list of declaration `kinds`. The reader filters by kind
  before limiting the SQL results. Optional `exclude` patterns reject
  matching declarations, for instance abstract classes. `allow(tag, query)`
  can further restrict the list. Return a truthy result to accept a tag.
  Without either option all matching types remain eligible.
- `qualify(name, tag, query)` returns the insertion text for an out-of-scope
  type. An absent callback or a nil result keeps the short name. The editor
  preserves explicit qualifiers, import aliases and names in scope. If two
  short names collide, the popup can show both insertion paths separately.
- Use `method = true` when the initializer has the type's name. A string
  selects a dedicated method such as `__construct` or `__init__`.
  `declare = true` lets the typed and code scanners recognize bare
  initializer declarations in a class body. Use `constructor_params = true`
  on the outer rules table for primary constructor arguments written on
  the type itself. These are available even without a separate method.
  The `signature_pattern` rule captures a parameter list without parentheses
  after a function's name in a line-oriented declaration such as Ring's.
- Set `destructor_prefix = "~"` in `construction` to let the typed brace
  scanner recognize `~Panel()` or D's `~this()`. The prefix must touch the
  initializer name. For an out-of-line definition, the name must match the
  last component of the owner returned by `callable_scope`. The scanner
  includes the prefix in the `destructor` symbol's name and starts its
  column there. Without this option it skips destructor recognition.
  [Pairing](#declaration-and-file-pairing) treats a `constructor` or
  `destructor` without a closing line (`last`) as a declaration.
- `direct = true` enables `Type(...)` calls without a prefix. For
  `Type.new(...)`, set `member_call = "new"` and name the initializer
  in `method`. An explicit callable member takes precedence. The ordinary
  [argument presentation callbacks](#member-operators-and-call-signatures)
  `arguments` and `present` apply to the call-site copy. For example, the
  Python rules remove the receiver from a bound initializer.
- For another call form, `call(before, after, opener, index, library)`
  receives the text before an unmatched opener, text between it and the
  caret on the same line, the delimiter, the project index and the optional
  library index. Return the byte offset from the opener to the position
  immediately after the type name and optionally the active argument number
  starting at one. A zero offset uses the name immediately before the
  opener. Return nil for ordinary call handling. The C++ rules recognize
  direct initialization and smart pointer factories. Clojure uses a
  positive offset to find the name inside the parentheses and adds
  `extra_records` for `deftype` and `defrecord` ahead of the shared Lisp
  record patterns. The optional `trigger` pattern requests automatic
  signature updates on additional input such as an opening brace.
- Without a construction policy the ordinary completion and call handlers
  continue to operate. A class with no recorded signature or initializer
  has no inferred list of parameters. Duplicate overloads are resolved
  using the same argument highlighting as ordinary calls.

### Member operators and call signatures

List the literal operators in [definitions.lua](definitions.md). Add an
`accessors` table to the package rules when operators have different
meanings or an argument is supplied by the caller's syntax.

```lua
local member = { members = "receiver" }

return require("plugins.slp.scanners.language").build {
  name = "Example",
  style = "typed",
  static_modifiers = { static = true },
  accessors = {
    ["."] = member,
    ["?."] = member,
    ["::"] = { receiver = "type", members = "type" },
  },
}
```

The resolver uses a separate query for each lookup. It filters the
candidates before choosing overrides, ranking completions or looking up
a definition. A failed member lookup produces no global completions.
The longest matching literal wins, including overlapping forms such as
`::` and `:::`. A package without `namespace_operators` keeps ordinary
member lookup. When the package lists namespace separators, the two
operator lists determine which owners are eligible.

- A separator listed only in `namespace_operators` selects children of a
  namespace. A method declared on a type with the same qualified name
  stays out of the results.
- A separator listed only in `operators` selects members. Namespace
  declarations and their direct children stay out of the results.
- A separator listed in both tables supports both uses. The resolver
  checks the receiver and applies the package policy at the lookup site.

For example, PHP defines `\` for namespace access, `::` for class access
and `->` and `?->` for objects. When a class and namespace both have the
name `Site\Form`, `\Site\Form\` can offer a child namespace while
`\Site\Form::` can offer a static method. A package that uses modules as
namespaces can set `module_namespace = true` on its rules. This permits
module scopes supplied by interfaces and keeps their exports out of
member-only lookups. The interface scanner records the kind of the
enclosing declaration when it can identify the owner.

Within the eligible scope, a missing policy keeps visible members.
A package can choose how to handle a receiver whose type is unknown.

| Accessor field | Behavior |
| --- | --- |
| `receiver` | Require `"type"` or `"instance"`. A known mismatch stops the lookup. |
| `members` | Select `"type"`, `"instance"` or `"receiver"` to match the inferred receiver. A function `(tag, query)` may return either kind or nil to allow both. Members without classification remain eligible. |
| `valid_receiver(part, query, index, receiver)` | Return false to reject this access before looking up candidates. True or nil preserves the other checks. C, C++ and C# inspect explicit pointer declarations this way. |
| `classify` | Set to true to fill `query.receiver_kind` for callbacks that need it without filtering members. |
| `namespace` | Set to true to apply the policy when the operator selects a namespace. |
| `strict` | Stop following a member chain if this step has no matching declaration. |
| `callable` | Only offer functions, methods and symbols with signatures. |
| `context(part, query, index, receiver)` | Compute `query.access_context` once for this receiver. The project index and resolved receiver name are available for ancestry checks. |
| `namespace_member(tag, query)` | Return truthy to let a direct namespace child participate in member lookup. By default these children are excluded. Perl uses this for callable package routines after `->`. |
| `alias_root` | Restrict the separator to a leading imported namespace alias or this reserved global alias, such as C# `global::`. Omit for ordinary qualified names. |
| `root_kinds` | A set of declaration kinds to offer alongside top-level namespaces at the root. Defaults to namespace names alone. |
| `allow(tag, query, depth)` | Return truthy to keep a candidate. Inheritance depth starts at zero. |
| `spelling(name, tag, query)` | Return the name to insert, including any sigil still needed at the caret. |
| `arguments(tag, query)` | Return `"insert", label`, `"remove"` or `"keep"` to adapt the first argument. Returning nil preserves the original presentation. |

The terminal receiver `part` has a `name`, optional `sigil`, preceding
`operator` and balanced `call` text. At a namespace root the part is nil.
`query.operator` is the operator at the caret. `query.member_sigil` records
a sigil already present after it. The query also carries the enclosing
`owner`, its `scope`, visible bindings and imports. For configured receiver
keywords, `query.owner_static` describes the enclosing declaration.

At the package level, `static_modifiers` names declaration modifiers.
`static_scopes` maps the kind of the enclosing declaration to a boolean.
For example, Scala uses `{ object = true, class = false, trait = false }`
to distinguish companion members from instance members.
`is_static(tag)` can return true for a type member, false for an instance
member or nil for the default classification. Explicit catalog `static`
metadata takes precedence. `library_static` gives a default for unmarked
library methods and fields. Leave it unset in mixed catalogs. Constants,
nested types and enumerators are treated as type members.

When an accessor uses `members = "receiver"`, SLP decides whether the
expression to its left denotes a type or a value. Use `receiver_kinds`
to map declaration kinds to `"type"` or `"instance"`. For example,
JavaScript, TypeScript and EJS share these rules.

```lua
receiver_kinds = { object = "instance" },
receiver_identifier = "[%w_$\128-\255]",
receiver_union = {
  separator = "|",
  skip = { null = true, undefined = true },
},
```

This makes `document.getElementById` an instance lookup while
`Array.isArray` remains a type lookup. Calls, locals and implicit
receivers keep their context. SLP checks project declarations before
library declarations, preferring an explicit mapping within each source.
Unmapped kinds retain the default classification. For example, Scala
uses the default type lookup for its companion objects.

`receiver_identifier` is a Lua pattern character class for a single
identifier byte in member expressions and assignment targets. Both the
in-memory and SQLite indexes use it when extracting the owner name from
a scope. Type decorations such as array dimensions still use the shared
type parser, so `double[<2>]` and `double[<3>]` share the lookup key
`double` and retain their distinct scopes. Include
`$` when it belongs to the name, as in `$("a").find("span")` and
`$items.addClass("active")`. Keep variable prefixes that are separate
from the name in [sigils](#variable-completion-after-a-sigil).

`receiver_union` handles simple unions in a declaration's `typeref`.
SLP splits on the literal `separator`, trims the alternatives and skips
the spellings in `skip`. An optional `unwrap` pattern captures the inner
text first, as in Ruby's `(Proc | nil)`. If exactly one alternative
remains, SLP uses it for member lookup. Otherwise the usual type resolver
receives the original text. The popup still shows the complete return
type, including `null`, `None` or other possible results.

### Call results

In languages where a function itself can have properties, set
`callable_members = { ["function"] = true, method = true }`. Then
`build.` looks for members declared on the function, and `build().`
follows its result. The same distinction applies to nested calls and
assignments. Without this setting the usual type lookup applies.

For a call with several result types, SLP compares up to 16 ranked
declarations. Candidates must share the first declaration's language,
file, owner, name and kind. The resolver counts arguments after
[receiver adjustments](#member-operators-and-call-signatures) and scores
known argument types against parameter types. A parameter marked in
`tag.extra.optional` by name can be omitted even before a required input.
An exact type match scores higher than membership in a
`receiver_union`. An unknown argument contributes only to the count.
Ties retain declaration order. This choice affects the result of the
expression and leaves signature help and navigation unchanged.

The shared resolver uses `literals`, `constructors` and `factories`.
For additional syntax, `argument_type(text)` receives one trimmed argument.
Return its type name, or nil to use the shared inference. For example,
the JavaScript package recognizes template strings and arrow functions.
The callback must treat source as text.

### Receiver expressions

Use `receiver_kind(part, query, receiver)` to override inference. Return
`"type"`, `"instance"` or nil for the shared inference. The optional
`receiver_expression(prefix, operator)` hook returns a replacement prefix
to parse, nil to use the original or false to reject a malformed receiver.
For example, [PowerShell](../languages/powershell/rules.lua) extracts
the type from `[Type]::` and rejects the bare spelling `Type::`. The code scanner also accepts
`method_line` to match a method declaration line inside a class,
`type_receiver` for a qualifier naming the enclosing class and
`arrow_receiver(scanner, tag)` to identify an implicit parameter after a
function signature.

The code scanner calls `type_block(word, scanner)` inside a type body.
Return true after consuming the rest of a class-level block header to
keep its children on the enclosing type with `scope_kind = "object"`.
Otherwise leave the tokens untouched and return nil. See
[Kotlin](../languages/kotlin/rules.lua) for `companion object` and
[Ruby](../languages/ruby/rules.lua) for `class << self`.

[Lua](../languages/lua/rules.lua) provides an example of adapting signatures.
Given `function View:draw(x)`, `view.draw` shows `draw(self, x)` and
`view:draw` shows `draw(x)`. The same logic handles `View.draw(self, x)`.
The popup, argument highlight and parameter documentation use a temporary
copy. The outline and navigation retain the original declaration.
See the [Lua function call rules](https://www.lua.org/manual/5.4/manual.html#3.4.10)
and the [Go method expression rules](https://go.dev/ref/spec#Method_expressions).

### Qualified symbol labels

Keep the canonical dotted scope on the symbol. `Access.qualified(tag, query)`
returns a display name without arguments and, when present, its formatted
owner. For example, PHP displays `Demo\UI\View::addStyle` for a static
method whose stored scope is `Demo.UI.View`. A parameter like `$path`
has a lexical owner for lookup but needs only its own name in the label.
`Access.type_name(language, name)` formats a simple dotted type or base
class for the outline and tooltip. It preserves compound source expressions.

The first `namespace_operators` entry separates the owner's components.
The default falls back to the first member operator, then a dot.
Set `display.scope_separator` to preserve a different spelling inside the
owner. Clojure uses `"."` so that `clojure.string/join` keeps its dot.

For the final separator, SLP tries the operator at the caret, then the
declaration's operator. Without either, it uses the namespace separator
for namespace members and the first member operator for ordinary members.
Set `display.static` and `display.instance` to override the member default
when the [accessor rules](#member-operators-and-call-signatures) can classify
the declaration. This lets PHP show `View->show` in a symbol search and
`View?->show` at a nullsafe call.

Use `display.format(tag, scope, operator, query)` for other spellings.
It receives the formatted owner and selected operator. The query can be
absent in searches and outlines. Return the full name without arguments,
or nil to join the owner, operator and name as usual. PHP adds the sigil
in `View::$count`, PowerShell brackets the owner in `[View]::Create` and
C++ uses `std::vector::push_back` even for a call through an object.
Keep the original tag and query unchanged.

### Sigiled receivers

Use `sigil_variables` in a package where variables have a distinct spelling
and can coexist with a class or import of the same name. The language's
`sigils` list in `definitions.lua` identifies the prefix characters.

```lua
sigil_variables = {
  implicit = { this = true },
  local_only = true,
}
```

An empty table enables the default policy. For a sigiled root, SLP follows
the visible variable, including its declared type, previous assignments
and aliases. When no local binding is visible, SLP checks preceding file
assignments. Set `local_only` to disable that fallback inside a callable.
A missing or untyped variable has no member suggestions. The lookup
stops before searching for an unrelated type or import with that name.
Bare names continue to resolve independently of those variables.
This separation applies to completion, signature help, symbol information
and definition jumps. For example, `date` can complete a function in a
scope that also has a `$date` parameter. Type `$da` to select the parameter.
SLP excludes variable declarations from bare names before ranking live
or indexed matches.

`implicit` names a receiver that refers to its enclosing instance when
prefixed, such as `$this` inside a nonstatic PHP method. The names in
the table omit the sigil. Member sigils after an operator, such as
`Form::$count`, still follow the accessor policy.
See [PHP scope resolution](https://www.php.net/manual/en/language.oop5.paamayim-nekudotayim.php)
and the [PHP](../languages/php/rules.lua), [PowerShell](../languages/powershell/rules.lua),
[Perl](../languages/perl/rules.lua) and [Sass](../languages/sass/rules.lua)
packages. Omitting `sigil_variables` retains ordinary shared name resolution.

### Variable completion after a sigil

Use `sigil_bindings` to restrict the popup after a variable prefix in
ordinary code. Declare each prefix in `definitions.lua` under `sigils`.
Each key maps to a [binding policy](interpolation.md#callbacks-and-results).
The same policy can be used in a string interpolation callback.

```lua
sigil_bindings = {
  ["$"] = {
    names = { variable = true, parameter = true, ["local"] = true },
    local_only = true,
    library = "variable",
    receiver = "this",
    accept = visible,
  },
}
```

SLP matches the identifier after the sigil, including an empty prefix.
It keeps the sigil when inserting the result. Visible locals take priority
over earlier declarations in the file and library entries. `local_only`
excludes file bindings inside a callable. Set `library` to a symbol kind
to filter before SQLite limits the results, or use `true` for ordinary
library lookup. Omit it to search only source bindings.

The optional `accept(tag, query)` predicate must return a truthy value for
each eligible candidate, including library entries and the synthetic
`receiver`. For example, [PHP](../languages/php/rules.lua) checks whether
the current method is static. [Perl](../languages/perl/rules.lua) checks
the prefix on the declaration. The popup excludes fallback words.
An unconfigured prefix keeps its existing completion behavior. Member
operators, explicit string fields and documentation tags keep their own
policies.

### Relative and rooted names

`qualify(raw, full, namespace, binding)` receives the source spelling,
the canonical name after alias substitution, the active namespace and
the import binding when present. Return an exact dotted path to prevent
fallback to a global short name. Return nil to use the default search.
`attached_namespace` keeps a leading separator next to its identifier,
so the expression after `return` can begin at the root. If
`import_context(prefix)` returns truthy, qualification starts at the
root for this prefix and ignores existing aliases. The prefix also covers
the text before the first name in an import or namespace declaration.
For line-based syntax, `Imports.root_context(boundary, keywords, fold)`
builds this callback. The Lua pattern `boundary` matches a statement
delimiter. Only the first word after the last delimiter is checked
against the keyword set. Pass `true` for `fold` to match lowercase keys
regardless of case. For instance, PHP uses the following rule so that
`namespace Site; use Other;` ends both contexts on the same line.

```lua
local Imports = require "plugins.slp.analysis.imports"

rules.import_context =
  Imports.root_context("[;{}]", { use = true, namespace = true }, true)
```

[PHP](../languages/php/rules.lua) follows the [namespace resolution rules](https://www.php.net/manual/en/language.namespaces.rules.php).
Inside `namespace Site`, `Site\Form` means `Site\Site\Form` unless an
alias changes the first component. A bare `Sit` therefore offers `Site`
as a namespace only if it names a child or an import. Typing `\Sit`
or `use Sit` searches the root. `\Site\Form` and `Form` both select
the class in `Site`. Imports, parent classes, return annotations and
factory chains use the declaration's namespace. The completion policy
keeps static methods under `::` even though PHP also permits calling a
[static method via an object](https://www.php.net/manual/en/language.oop5.static.php).
Explicit parent calls in an instance method can also use inherited
instance methods.

#### Bare namespace completion

Before a separator, SLP checks a namespace's full path before ranking
matches with the same short name. The check also applies when a member's
scope supplies the namespace. A class or local with the same name stays
eligible independently. After a separator, the resolved receiver and its
accessor policy determine the results.

An existing `qualify` callback takes precedence. SLP compares its exact
result with the candidate's full path. Returning nil leaves the candidate
eligible. For packages without that callback, declare
`namespace_completion` in the rules. Omitting both keeps the usual
project-wide suggestions.

```lua
namespace_completion = { root = true, enclosing = true, opened = true },
```

Each field is optional. Named import bindings are considered separately.

| Field | Additional namespace names to offer |
| --- | --- |
| `root` | Top-level names. Use `{ root = false }` for packages that require an import. |
| `current` | Direct children of the current namespace. |
| `enclosing` | Children of the current namespace and its named ancestors. Set `root` separately for the global scope. |
| `opened` | Children of namespaces brought into scope by directives such as C++ `using namespace`. |
| `allow(full, query)` | Return truthy to admit another dotted path. A false or nil result continues through the other fields. |

For example, [C#](https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/language-specification/basic-concepts#78-namespace-and-type-names)
searches enclosing namespaces, while [Java](https://docs.oracle.com/javase/specs/jls/se25/html/jls-6.html#jls-6.5.3.1)
starts package paths at the root. [Go](https://go.dev/ref/spec#Import_declarations)
uses imported package names. [C3](https://c3-lang.org/language-fundamentals/modules/)
uses `allow` to include submodules of imported modules.

### Bare declarations

Define `allow_bare(tag, query, binding)` to restrict declarations that can
be referenced by name alone. The callback receives a project or library
symbol, the current lookup and an optional named import. Return true to
keep the candidate. A false or nil result removes it from completion
and definition lookup before ranking. Without this callback the usual
visibility and namespace rules apply.

Use `query.namespace` for the caller's namespace and `binding.qualified`
for an import's full name, including the original name of an alias. Both
use dots as separators. Member operators, variable prefixes, import paths
and inferred namespace segments keep their own rules.

Use `Access.explicit_members` from [analysis/access.lua](../analysis/access.lua)
when fields and methods require a receiver. It also accepts the member at
its declaration and through a matching import. For languages with an
implicit receiver, `Access.implicit_members` also checks the caller's type,
its ancestors and opened scopes. Both helpers work with `allow_bare` in
completion, symbol information, navigation and signature help.

For example, in [Lua](../languages/lua/rules.lua) a field named `type`
in a table cannot shadow the global `type(value)` call. The lookup for
`math.type(value)` uses the qualified receiver. A local function named
`type` takes precedence from its declaration onward.

For example, [PHP](../languages/php/rules.lua) follows the
[PHP name resolution rules](https://www.php.net/manual/en/language.namespaces.rules.php)
for a bare function. Inside `namespace App`, `date()` can call a function
from `App` or the global namespace. A separate `Calendar\date` enters
that lookup through `use function Calendar\date;`. The fully qualified
call `\date()` still refers to the global function.

### Context-sensitive completion

Use [string interpolation rules](interpolation.md) to declare which
literals contain substitutions, their delimiters and permitted symbol
kinds. The optional `select(before, quote)`, `context(body, blocked)` and
`string_context(doc, line, col, role, before, literal)` callbacks handle computed markers,
restricted fields and dynamic strings respectively. Without a matching
rule, literals suppress ordinary symbol lookup. Explicit contexts below
still work inside strings.

Each `contexts` entry contains a Lua `pattern` with two position captures
`()` and a `kind`. They mark the first byte and exclusive end of the text
to replace. The first matching span containing the caret wins. The match
must begin in code, even when the span itself lies inside a string.
The selected kind controls completion and definition lookup. The popup
matches and replaces only the captured span, including when the editor's
word boundaries would also include a preceding operator.

An optional `accept(prefix, name, suffix, marker, library)` on a context entry can reject
a match by returning a false value. `prefix` is the bounded, tokenized
source before the pattern starts, with comments and strings masked.
Set `keep_literals = true` on the entry to retain preceding literals.
The pattern must still begin outside a string or comment.
`name` is the captured text, including any suffix of the name after the
caret. `suffix` is the rest of the line after that span. `marker` is the
part of the pattern match preceding the first position capture. `library`
is the current language's library index, which can be missing or still
loading. CSS checks it to distinguish a property name from a type selector.
Without this callback, every match beginning in code is eligible.

Return an optional second result to restrict the lookup to names in
[host groups](#embedded-languages). Each step gives the kind and spelling
of a name and the relationship to the next step or requested candidate.
For instance, for `#panel > button.` the class context can return the
following constraints.

```lua
return true, {
  { kind = "id", name = "panel", relation = "child" },
  { kind = "element", name = "button", relation = "same" },
}
```

The available relationships are `same`, `child`, `descendant`, `next`
(immediate sibling) and `following` (any later sibling). Omit the list
for ordinary kind filtering. An unknown first group also uses ordinary
lookup. Once the first group matches, only matching paths contribute
candidates. See [selector completion](embedding.md#complete-a-selector-inside-a-parent).

A step can supply `matches(detail, tag)` to select individual occurrences.
It receives the host detail string or nil and the contributed tag. Return
true to keep an occurrence. A known name whose values all fail the test
yields no candidates. An empty step list searches contributed names
without a parent constraint.

The step list also accepts optional named fields for the completion site.

- `source = { kind = ..., name = ..., project = fn }` retrieves the
  specified name's occurrence details within the matching groups.
  `fn(detail, emit)` calls `emit(spelling, offset)` for each candidate.
  The optional zero-based byte offset within the detail defaults to zero.
  Both completion and navigation use the resulting locations. Without
  `source`, the final lookup uses the requested kind and name directly.
- `choices` maps fixed spellings to Markdown descriptions. When present
  it replaces completion lookup with a prefix match on these choices.
- `exclusive = true` keeps ordinary editor words and syntax suggestions
  out of this popup, even if no candidates match. By default the editor
  can fill remaining rows with those suggestions.
- `paths` requests [relative path completion](#relative-path-completion)
  for this range. Path lists are exclusive by default.
- `fallback(catalog, partial)` returns a name-to-item map for an empty
  completion with no known parent. Each item supplies a `tag` with a
  `kind`, and optionally `desc` and `rank`. Set `rules.context_library` to
  a language name to make its indexed library available as `catalog`.
  The worker scans the interfaces separately from the project. Expect
  nil or an incomplete catalog while loading. Without a fallback the
  result stays empty.
- `library = true` looks up the requested kind in the active language's
  library. Without it, contextual names come from the project. An optional
  `priority(tag)` returns a numeric adjustment to the library completion
  score before the list is capped. The default adjustment is zero.
- `insert(spelling, tag)` returns the text to insert when the user accepts a
  candidate. Omit it to insert the displayed spelling. An optional second
  result gives the caret's zero-based byte offset from the start of the
  replacement on the current line. By default the caret follows the text.
  CSS uses this to place the caret inside functional pseudo-selectors.
  Return `true` as a third result to request another completion at the
  new caret after insertion. By default the popup closes.

See [CSS attribute selectors](embedding.md#complete-attribute-selectors)
for an example combining these settings.

Set `rules.context_only` to a set of kinds to exclude from ordinary
completion. By default all kinds are eligible. For instance,
[CSS](../languages/css/rules.lua) reserves classes and IDs for their
respective selector markers and rejects colors in declarations.

`value_contexts` is an ordered list of patterns on a tokenized prefix.
Each `pattern` captures a catalog key. An optional `scope` pattern first
captures a parent name and the remaining text. A scoped key such as
`input.type` wins over `type`. Use `lower = true` for lowercase keys and
`quoted = true` to accept a quoted value. The markup builder supplies
these settings. The `value_pattern` shortcut supplies a single pattern.

Set `keyword_separator` to the syntax character used for a named argument.
Use `keyword_suffix` to override the inserted separator and spacing.
The catalog can supply explicit `keywords` or a `keyword_name(text)`
callback can extract names from individual parameter labels. Return
nothing for a positional-only parameter. The manual command requests
these choices. Set `rules.auto_keywords = true` to offer them during typing.

For identifiers inside a literal argument, `rules.word_range` can return
the start, exclusive end and wanted symbol kind. To follow the result,
`rules.call_symbol(name, arguments, receiver)` returns a declaration name
and kind, or a type name alone. The arguments include parentheses. The
receiver is absent for a free function. Lua uses this hook for inline
`require("module").` lookups. Return nothing to use normal lookup.
Use these callbacks for cases that
fall outside the declarative patterns. They read bounded text and must
never evaluate the expression.

`rules.declaration(scanner, token, text)` receives the first token of
each nonempty line under 2 KiB. It can emit extra targets such as a
[Starlark build rule's name](../languages/starlark/rules.lua).

The brace scanner normally runs a full pass when `rules.declaration` is
present. Set `rules.incremental_declarations = true` only if the callback
can restart at a top-level boundary with an empty scope stack. It must
leave no pending state or dependencies on earlier declarations at that
point. [Objective-C](../languages/objc/rules.lua) tracks its additional
scopes with the scanner's own `open` and `close` operations.

For context-specific choices, implement
`rules.value_context(doc, line, caret, values)`. Return a key in `values`
or return nothing for ordinary completion. `Scanner.prefix` provides a
bounded tokenized prefix and masks strings and comments. Its optional
fifth argument enables completion in quoted attribute values. Only
languages defining a value rule and a value table pay for this step.

For context that needs a parser, `rules.word_range(text, col, doc, line, rules)`
runs before the pattern list. It receives the current line text, caret
byte column, projected document, line number and active language rules.
Return the first byte, exclusive end, required symbol kind and optional
group list. Return nothing to try `contexts`. Return `false` to skip
the pattern list while allowing value completion. For example, CSS
skips selector patterns in inline styles. The callback checks for
comments and strings itself. The editor replaces only the returned span.
See [CSS](../languages/css/rules.lua) for an example.

The value callback can also return the value text through the caret as
a second result. Optional third and fourth results give the first and
exclusive end byte columns of the value to replace on the current line.
These bounds control filtering, signature help and insertion. Omit them
to use the editor's word boundaries. CSS supplies both so `inline-b`
matches `inline-block` even when the host splits words at hyphens.
`rules.value_signature(property, text, partial, values)`
may then return `{ rows = { { text = label, parameter = active } }, help = message, choices = subset }`.
The choices narrow the popup. Omit the callback to keep the original list.
Return an optional `format(value)` function in this table to render the
selected value as a complete expression in the description. It leaves
the accepted text alone. The default shows `property: value`.
Set `exclusive = true` on the returned table to suppress unrelated word
suggestions, just as for a context group. For example,
[EditorConfig](../languages/editorconfig/rules.lua) shows `key = value`
with [per-value descriptions](libraries.md#formats-without-declarations).
Use `rows = {}` when the popup alone provides enough guidance.
[CMake](../languages/cmake/rules.lua) uses the current call and earlier
arguments to show the complete command. Both callbacks are available
through `scanners.language.build`.
See [CSS](../languages/css/rules.lua) for argument positions and layers.

For a type-first brace scanner, `type_suffixes` is an optional set of
single-character type modifiers. A declaration such as
`socket@ accept(int64 timeout)` uses `type_suffixes = { ["@"] = true }`
in AngelScript. The scanner looks past the modifier for the return type.

### Import operands

Use `file_paths` when a statement or call takes a literal filename or a
module name. The example below handles `load('assets/icon.png')` and
`require "lib.tool"` in a language with `.lua` modules.

```lua
local Imports = require "plugins.slp.analysis.imports"

rules.file_paths = {
  {
    "%f[%w_]load%s*%(%s*",
    exclude = "[.:]$",
    trailing = "%)%s*$",
  },
  {
    "%f[%w_]require%s*%(?%s*",
    exclude = "[.:]$",
    modules = Imports.module_paths(".", ".lua"),
  },
}
```

Each numbered string is a Lua pattern for the code immediately before
the opening delimiter. Include any optional whitespace. The matcher
checks the current line and can match a call starting on the preceding
line when the operand begins with punctuation. It skips introducers in
comments and strings. The first matching rule supplies the replacement
range for completion only. The normal `word_range` and `contexts` rules
still apply elsewhere. Keep `imports` for navigation and use
[header paths](#header-paths) for a language's include search.

- `quotes` lists the allowed one-byte quote characters. The default
  accepts both single and double quotes. Use `quotes = ""` to turn them
  off. `delimiters = { ["{"] = "}" }` adds a pair of delimiters.
- `bare` is a Lua pattern for an unquoted operand, without anchors or
  captures. For example, `"[%w_+./%-]*"` accepts a partial path after
  `source `, including an empty one. Quoted operands take precedence.
  Set `backslash = true` and allow backslashes in `bare` to preserve
  Windows-style paths when the user types that separator.
- `fold = true` lowercases the text for the introducer match only.
  `exclude` is a pattern on the preceding text, usually ending in `$`.
  `reject` skips matching operand text or candidate entries, for example
  interpolation syntax. `trailing` matches punctuation to keep outside an
  unfinished string. Accepting a suggestion supplies a missing closer.
- `directories = true` offers only directories and finishes the operand
  without adding a slash. Otherwise, selecting a directory continues
  completion inside it. `format(entry, marker)` can return an insertion
  spelling and optional description or nil to omit an entry. The marker
  is the opening character or an empty string for a bare path.
- `configure(paths, partial, marker, raw)` can adjust the
  [directory options](#relative-path-completion) for this lookup or return
  false to decline. `partial` ends at the caret. `raw` includes the
  remaining text up to the delimiter. Set `paths.rewrite(name)` to return
  a different spelling on acceptance. [PHP](../languages/php/rules.lua)
  uses this to join a path to `__DIR__`. [JavaScript](../languages/javascript/rules.lua)
  adds `./` to a local filename when needed.
- Use `modules = Imports.module_paths(separator, suffix, ...)` in place
  of `configure` to combine local entries, indexed project modules and
  imports from the current document. Put longer suffixes first, such as
  `".d.tl", ".tl"`. The helper removes the matching extension and joins
  directory names with the separator. A typed slash selects slash syntax.
  `directory_modules` supplies package entry points such as `init.lua`.
  A project containing `data/core/init.lua` and `data/core/view.lua`
  can therefore offer `core` and `core.view` for `cor`. Explicit `./` and
  `../` paths stay local. Using the helper as `configure` only applies
  the spelling rules, as in [Liquid](../languages/liquid/rules.lua).

### Relative path completion

Return a `paths` table on the fourth result of `word_range` to offer
directory entries. The range should cover the destination, including the
path before the caret and any filename suffix to replace. Leave delimiters
outside it. For a language that accepts literal relative paths, a callback
can finish with the following code.

```lua
local partial = text:sub(first, col - 1)
local directory = partial:match("^.*/") or ""
return first, last, "file", {
  paths = { directory = directory },
  insert = function(name, tag)
    return name, nil, tag.kind == "directory"
  end,
}
```

- `directory` is the decoded directory relative to the document. Use
  `""` for its own folder and `/` between components on every platform.
  Omit the field to skip the filesystem lookup. `prefix` is the text
  prepended to each suggestion and defaults to `directory`, so include
  the trailing slash when completing a child.
- Set `parents = true` to allow `../` within the open project. By default
  the document's folder is the upper limit. Standalone files always use
  that limit. `parent` changes the displayed parent spelling. Set
  `rooted = true` to resolve `directory` from the project root, as for
  GDScript's `res://`. Absolute paths and symlinks are excluded.
- Ignored entries are excluded by default. Set `include_ignored = true`
  for an [ignore file](../languages/ignore/rules.lua) so the user can
  name entries already hidden by the editor. The cache distinguishes
  filtered and unfiltered lists.
- `format(entry, is_directory)` returns a spelling and optional Markdown
  description. The entry is a single name with a trailing slash for a
  directory. Return nil to skip it. The default preserves the entry.
  [Markdown](../languages/md/rules.lua) encodes special characters in link
  destinations and uses `insert` to preserve closing delimiters.
- `patterns(entries, offer)` can contribute additional choices before the
  files. It receives the raw array of names, possibly empty, and calls
  `offer(leaf, kind, description, rank)` without the path prefix. Omit the
  callback for files and directories alone.
- On the same table as `paths`, supply `project(tag)` to include indexed
  symbols of the requested kind when the callback returns true. By default
  the list has no project symbols. [EditorConfig](../languages/editorconfig/rules.lua)
  includes other sections and derives glob patterns from file extensions.

The worker examines one directory at a time and caches its entries for
three seconds. It checks up to 2,048 names per request. In larger folders
a more specific prefix starts a narrower lookup. The popup receives up to
100 filesystem and pattern suggestions. A late reply can update only the
unchanged document at the original caret. Omitting `paths` leaves the
ordinary symbol lookup unchanged.

### Command invocations

Use `commands` in a package where some callables take space-separated
arguments. Omit it to retain the usual expression completion. A minimal
example follows.

```lua
commands = {
  kinds = { ["function"] = true },
  option = "^%-[%w_%-]*$",
  suffix = "^[%w_%-]*()",
  separators = { ["|"] = true, [";"] = true },
  quotes = { ['"'] = true, ["'"] = true },
  literal = "'",
  escape = "\\",
  terminator = "--",
  path = true,
  observe = true,
}
```

- `kinds` selects unscoped symbols. Methods keep their receiver and call
  syntax. `usage(tag, doc)` can return a complete invocation string for the
  active dialect. Returning nil selects the interface's `@syntax` or the
  name and space-separated arguments. The document can be absent for
  standalone labels. Stored signatures remain unchanged.
- `option` matches the complete switch token before the caret, including
  the introducer. `suffix` starts at the caret and captures the exclusive
  end column for replacement. Keep separators such as `=` outside it.
  `fold` enables case-insensitive lookup, filtering and duplicate detection.
- `separators` starts a new command outside quoted words. `escape` quotes
  the next byte except inside the optional `literal` quote. A completed
  `terminator` stops flag suggestions. Interpolation and comment checks
  run first. Parsing stays within the first 4096 bytes of the current line.
- Enable `commands = true` on individual [interpolation fields](interpolation.md#string-and-field-options)
  to reuse this policy for command substitutions. Completion and manual
  signature help start at the field body. Other fields keep their usual
  expression or name lookup.
- `command(args, doc)` returns the executable spelling and one-based index
  of its first argument, defaulting to 2. A command-position probe appends
  the unfinished word to detect a name following assignments or wrappers.
  Argument completion passes only finished words. Return nil to decline. Without this hook the first word is the command.
  The scanner also uses the hook without a document when `observe` is true.
- `options(tag, doc, used, offer)` can call `offer(spelling, markdown, rank)`.
  `used` contains earlier complete words. A true return replaces the tag's
  top-level options for this lookup. Otherwise these suggestions supplement
  the library. A higher rank wins. A matching subcommand enables its own
  flags. If the first argument is a global switch, SLP also checks for an
  action name later in the command, as in `git -C dir commit --`. A switch
  with its own option group, such as `cmake --build`, takes precedence.
  See [command help](libraries.md#command-help).
- Set `path = true` to include executable names alongside visible symbols
  at command positions. A worker scans the environment on demand. Up to
  512 matching filenames enter the candidate list before the editor's
  display limit. An existing declaration of the same name wins.
- A visible project command takes precedence over library entries. Personal
  entries take precedence over bundled entries. For unknown commands or
  provider-labelled system utilities, `external(name, doc, executable)`
  may supply a tag with `name`, `language`, `kind`, `options` and
  `subcommands`. The resolved executable path may be absent. Return nil
  for a miss. For an asynchronous lookup return nil and a table with
  `loading = true`. Store the result in its `tag` and clear `loading` on
  completion. SLP retries at the unchanged caret if a tag became available.
  Cache results, including misses. Read bounded static data only. Never
  evaluate a completion script or launch a command during editing. See the
  [completion reader](../languages/sh/completions.lua).
- With `observe`, the scanner records up to 64 distinct examples per command
  per file. A bounded lookup offers project spellings as a last resort.
  Observations remain outside the outline, definition and rename indexes.

### Header paths

Use `kind = "header"` when the user types a literal path to another
source file. Set `header_extensions` to the lowercase extensions that may
appear in a suggestion. Also include these files in the package's file
matchers so the worker indexes them. The [OpenSCAD rules](../languages/openscad/rules.lua)
handle both [include and use](https://en.wikibooks.org/wiki/OpenSCAD_User_Manual/Include_Statement).
A minimal example for one directive follows.

```lua
local Imports = require "plugins.slp.analysis.imports"

local contexts = {
  Imports.header("^%s*include%s*<()[^>\n]*()", { ["<"] = ">" }),
}

rules.contexts = contexts
rules.header_extensions = { scad = true }
rules.imports = { include = Imports.from_headers(contexts, true) }
```

`Imports.header(pattern, closers)` builds a context entry. Use two position
captures around the path and allow an empty path. The byte just before
the first capture selects a closing delimiter in `closers`. On acceptance,
SLP adds that delimiter when the rest of the line is empty or whitespace.
The caret stays at the end of the path. Use a plain `{ pattern = ...,
kind = "header" }` entry to leave delimiters entirely to the user.

`Imports.from_headers(contexts, forward)` returns an import callback that
reads the same two captures from the first matching header pattern with a
nonempty path. When `closers` is present, the closing delimiter must match
the opener before the callback records the import. Register the callback
for the directive's first token or role. Set
`forward` to true to make included declarations visible transitively.
Keep a custom import parser when other directives share that token.
For example, [Jiyu](../languages/jiyu/rules.lua) completes file paths
in [`#load` directives](https://github.com/machinamentum/jiyu_game/blob/master/src/main.jyu).
The [C++ rules](../languages/cpp/rules.lua) give
[header units](https://www.eel.is/c%2B%2Bdraft/library) separate token
roles for `import` and `export import`. Only the latter forwards symbols.

Completion considers nearby files, prefixes imported in the current
document, personal interfaces, catalog headers and the public import
names of bundled interfaces. A typed prefix such as `Kit/` matches
`deps/include/Kit/` at a directory boundary. Explicit `./` and `../`
paths stay relative to the source. The index caches directory spellings
and sorted filenames. It never walks the filesystem on a keystroke.
These are candidates for [import resolution](#imports-and-context).
The compiler's search order depends on the build configuration.

See [Objective-C](../languages/objc/rules.lua) for
[`#import`](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/DefiningClasses/DefiningClasses.html),
[Inno Setup](../languages/iss/rules.lua) for
[preprocessor includes](https://jrsoftware.org/inno-setup/documentation/topic_include.htm)
and [Fortran](../languages/fortran/rules.lua) for
[quoted file names](https://docs.oracle.com/cd/E19957-01/805-4939/6j4m0vna1/index.html).
Some hosts enable includes through extensions, such as the
[AngelScript script builder](https://www.angelcode.com/angelscript/sdk/docs/manual/doc_addon_build.html).

## Documentation

Use `comment` for ordinary comment tokens. The scanner collects adjacent
leading comments and recognizes summary lines, `@brief`, `@description`,
`@param`, `@arg`, `@return`, `@returns`, `@type` and `@var`. Common PHPDoc,
JSDoc and Lua parameter forms are supported. Lua additionally handles
`---@class` and `---@field` in its rules. Python reads a triple-quoted
docstring after a declaration. The extraction limits are in
[documentation.lua](../protocol/documentation.lua). Keep an explicit source type
when an annotation disagrees with it.

Attach each argument description to the corresponding
`tag.parameters[i].documentation`. A package with a custom documentation
reader can put return prose in a separate `**Returns**` paragraph in
`tag.documentation`. SLP shows this paragraph below the parameter list
in symbol information and hover. The shared reader recognizes typed result
tags such as `@return array List of field references.` and
`@returns {string} The display name.` For a prose-only tag, set
[`summary = "Returns"`](#documentation-completion).

Use `rules.code_fence(text)` to choose the syntax for standalone code in
completion descriptions, documentation tabs, hover, symbol information
and parameter hints. The callback receives the snippet and returns a
file extension, or nil for the default language identifier. For example,
the [PHP rules](../languages/php/rules.lua) select `phps` for a bare signature
and `php` for a declaration that starts with an opening tag. The `phps`
grammar starts directly in PHP mode, so the popup can show the original
declaration without inserting `<?php`.

`Documentation.code(language, text)` wraps the source in a Markdown fence.
Floating hints use the same identifier to look up an editor syntax and
fall back to the document's syntax if the editor has no matching extension.

Keep prose, parameter lists and source locations outside the fence.
Pass prose from source comments through `Documentation.markdown(text)`
to disable automatic image loads. Leave plain text in the index so other
views can display it without Markdown formatting.

## Library scanning

A declaration file goes through [interfaces.lua](../libraries/interfaces.lua) in the
indexing worker. Use the regular scanner whenever it can read the
declarations. Keep source line numbers and byte columns intact.

- `rules.prepare_interface(lines, comments)` runs before tokenization. It
  may mask attributes with spaces or join a comment block across a masked
  line by setting `comments[n] = ""`. The [PHP rules](../languages/php/rules.lua)
  use this to preserve PHPDoc above attributes.
- `rules.finish_interface(scanner)` runs after extraction and export
  handling. It can adjust `scanner.tags`, including return types, overloads,
  provider, documented keys and imports. The [Lua rules](../languages/lua/rules.lua)
  make a distinct entry for each annotated overload.
- Both hooks are optional and apply only to ordinary source interfaces.
  When a hook is absent the corresponding step does nothing.

JavaScript and TypeScript source interfaces can attach methods or properties
to callable objects with top-level assignments. For example, a documented
`build.load = function(path) {};` belongs to `build.`, while `build().`
uses the return type of `function build() {}`. Give each overload its own
JSDoc block. Mark optional inputs with `@param {boolean} [animate=false]`.
The [call resolver](#call-results) uses this information to distinguish
getters from chainable setters.

Set `interface.explicit_constructors = true` when the SDK expresses
constructibility with a public constructor declaration. The interface
scanner then marks class containers as constructible only when a child
uses a `constructor` form. Leave the flag unset when missing constructors
can be implicit. The optional `interface.preserve_documentation` tells
the catalog generator to retain the checked-in summaries of unchanged
declarations when the SDK supplies replacement prose.

For bundled interfaces with a restricted declaration grammar, declare
`rules.interface`. It is a table consumed by
[scanners/interface.lua](../scanners/interface.lua). A small example follows.

```lua
interface = {
  extension = "example",
  comment = "///",
  ignore = { ["}"] = true },
  forms = {
    { "import", "import $module;" },
    { "class", "class $name extends $base {", "}" },
    { "class", "class $name {", "}" },
    { "method", "static $result $name$args;", static = true },
    { "method", "$result $name$args;" },
    { "property", "$result $name;" },
  },
}
```

The first matching form wins. The third item marks a container and holds
the closing text for the generator. Indentation determines nesting.
`$args` captures a balanced parameter list, `$result` the type and
`$base` the inherited type. Use `$owner` for an explicit receiver,
`$receiver` for a receiver expression containing generic arguments,
`$signature` for a free-form signature and `$arguments` for an unwrapped
parameter sequence. Use `relative_owners = true` when extension methods
may precede types in the enclosing module. After scanning the file, the
reader groups the methods with a matching local container in the outline.
The lookup owner stays unchanged so extensions can be called on imported
types. The default uses the same scope for display and lookup.

An import supplies the module and statement for
following entries. A package may compute them from the filename using
`requirement(stem)`, returning `{ module = name, statement = code }`.
With `module_file = true`, `finish_file(stem)` supplies the same information
and the scanner emits a module declaration. Return nil for a file that
provides globals without an import. These functions must depend only on
the file stem. SLP uses them to restore navigation targets from the cached
file list without reading the source or loading declarations.

**Go to Definition** first tries indexed project files and ordinary library
sources. It then matches the exact `module` spelling of bundled interfaces.
An including package can also use `alternatives` when the exact name is
absent. For example, C++ can open the C interface for `assert.h` through
`<cassert>`. If a module has several files, the shallowest path takes
priority. Ties open a picker. These mappings only affect navigation.
Downloaded tags and plain `.api` blocks supply no module file targets.

`finish(tag, item, stem)` can refine a matched tag using the captured
fields before it is stored. Without these callbacks the matched fields
are used directly.

Use `block = { "/**", "*/", true }` for block comments with leading stars.
Use `after = true` when the docstring follows the declaration.
For a language with several comment forms, list the additional delimiters
in `blocks`. Each entry accepts its own `after` flag. Set `kind` on an
alternative delimiter pair to tell the catalog generator which form to
use when restoring a description for that declaration kind. For example,
[Elixir](../languages/elixir/rules.lua) places `@moduledoc` after the module
header and `@doc` before a function specification.
`ignore` accepts an anchored Lua pattern or a set of exact trimmed lines.
An unrecognized declaration fails the scan so a broken grammar is visible.
Test the output through the actual worker and SQLite reader. Personal
source files use normal scanning, even when a bundled grammar exists.
The [annotation format](libraries.md#formats-without-declarations) is
available for libraries without suitable source declarations.

## Symbols in comments

Hover, symbol information and navigation use the native token covering the
requested byte. Comment prose is excluded. A package can allow type names
in documentation by declaring `comment_types` in its rules.

```lua
comment_types = {
  leaders = { "^%s*%-%-%-@" },
  fields = {
    class = true,
    param = "[%w_]+%??%s+",
    ["return"] = true,
  },
}
```

Each leader ends immediately before the annotation keyword. A field set
to `true` starts a type immediately after the keyword and whitespace.
A string is a Lua pattern for a prefix to skip, such as a parameter name.
The matcher keeps nested delimiters and type unions together and stops
at trailing prose. The optional `identifier` pattern matches a whole type
name. For a richer grammar, supply `comment_types(raw, col)` instead.
Return true only for a byte in a type reference. Optionally return the
start and exclusive end of the type as the second and third results.
Columns are one-based byte offsets into the comment. The [Lua rules](lua.md)
use this form to follow qualified names to their actual bindings. No rule
means no symbol lookup inside comments.

## Documentation completion

Set `doc_comments` in a language's rules to offer tags and arguments
inside documentation. Each tag has a Markdown summary and a source
example. SLP wraps the example in a fenced code block for the current
language. Accepting the tag inserts its name and preserves the marker.

The following examples show where to type a name in the bundled packages.

| Packages | Start of a parameter entry or reference |
| --- | --- |
| Lua, Teal, Nelua, PICO-8 | `---@param te` |
| C, C++, Objective-C, GLSL, HLSL, AngelScript | `/// @param[in] te` or `//! \param te` |
| C3 | `@param [in] te` inside a `<* *>` contract |
| JavaScript, TypeScript | `@param {string} te` inside a documentation block |
| PHP | `@param string $te` inside a PHPDoc block |
| Java, Kotlin, Scala, Haxe, Groovy | `@param te` inside a documentation block |
| C# | `/// <param name="te` |
| Swift | `/// - Parameter te` |
| Ruby | `# @param [String] te` |
| R | `#' @param te` |
| Blade | `@param string te` inside a documentation block |
| Buzz, Zig | `/// @param te` following the convention used by the bundled stubs |
| GDScript | `## Split [param te` |
| Dart | `/// Split [te` |

For a package with line and block documentation, a minimal configuration
can share the same tags across both formats.

```lua
doc_comments = {
  lines = { "///" },
  blocks = { { "/**", "*/", "^%*?%s*" } },
  markers = { "@" },
  tags = {
    param = {
      "Describe a parameter by name.",
      "/// @param text The input to split.\nvoid split(String text) {}",
      target = "parameter",
      param_pattern = "^([%w_]+)%s+(.+)",
    },
    ["return"] = {
      "Describe the result.",
      "/// @return The number of lines read.",
      summary = "Returns",
    },
  },
}
```

The native tokenizer must classify the caret as a comment or annotation.
`lines` lists literal leaders after indentation. Each entry in `blocks`
has a literal opener, a literal closer and an optional Lua pattern for
stripping the line decoration. Markers normally start the trimmed body.
Set `inline = true` for references within prose, such as C# XML elements.
A single entry keyed by `""` takes an argument immediately after the
marker, as in Dart's `[text]`.

SLP reads the adjacent declaration from the current buffer. A blank line
breaks the association. The search covers up to 64 comment lines on
either side of the caret, and up to 17 source lines or 8192 bytes.
`skip` lists Lua patterns for leading lines such as decorators that
belong to the same declaration. The scanner still receives those lines.
For declarations that need enclosing scope, `heads` can list anchored
patterns capturing a name and a balanced parameter list. The `argument`
pattern then captures the name from each argument. See the
[JavaScript configuration](../languages/javascript/comments.lua).

| Tag option | Meaning |
| --- | --- |
| `target` | Use `"parameter"` for the declared arguments in source order, `"name"` for the declaration itself or `"result"` for its type. Omit it for tags with no argument suggestions. |
| `prefixes` | Ordered Lua patterns without captures, matched at the start of the text after the tag. The first match is preserved. The default is `%s+`. Use `{ "%s+%b{}%s+", "%s+" }` for an optional braced type. |
| `param_pattern` | When reading an argument without an explicit braced type, match the text after the prefix and capture the parameter name and description. Use this when the type comes from the declaration. Braced types go through the typed reader. |
| `summary` | Add the tag's text to the Markdown summary under this bold label. For example, Doxygen's `@return` describes the result in prose. Omitting this option keeps the ordinary type and tag handling. |
| `word` | Pattern for the entire argument to replace, including the suffix after the caret. Defaults to the package's `doc_comments.word` or `[%w_]+`. |
| `sigil` | Prefix the parameter name with a literal symbol such as `$` in PHP. The user can type the prefix or omit it. |
| `repeatable` | Allow a reference to a name already documented elsewhere in the same comment. By default, tags sharing a target skip those names. |
| `fallback` | With no matches, let the package's `completion_site` try its other rules. By default an argument slot with no matches stays empty. |

If the comment format uses different delimiters, define
`doc_comments.normalize(text, state)` in the package's rules. It receives
each line after comment leader removal and returns the text to parse.
The state table starts empty for each declaration. For example,
[Swift](../languages/swift/rules.lua) tracks a group of parameter bullets
while [C#](../languages/csharp/rules.lua) reads XML elements. Without this
callback the shared reader uses the original line. Tag completion still
uses the spelling in the source.

Set `doc_comments.vararg` to a literal such as `...` to suggest it when
present in a signature. For richer targets, define
`target(tag, add, tags, source)` in the package's `rules.lua`. It receives
the first declaration, an `add(name, kind, typeref)` callback, the scanned
tags and the bounded source lines. Positions are relative to this slice.
Call `add` once per candidate. The engine handles prefix filtering,
duplicate exclusion and insertion. The return value is ignored. See
[Lua table fields](../languages/lua/rules.lua),
[Java exceptions](../languages/java/rules.lua) and
[Kotlin constructor properties](../languages/kotlin/rules.lua).

Without `doc_comments`, existing completion behavior is unchanged. Outside
a recognized slot the package can still offer types through
`completion_site`. Use [the documentation tests](../tests/doccomments.lua)
to check each enabled package, including its examples. The
[LuaCATS](https://luals.github.io/wiki/annotations/),
[PHPDoc](https://docs.phpdoc.org/guide/references/phpdoc/tags/param.html),
[JSDoc](https://jsdoc.app/tags-param) and
[Doxygen](https://www.doxygen.nl/manual/commands.html) references illustrate
different parameter formats.

## Typed annotations and expressions

Use `tag.type_name` for the public type spelling and `tag.typeref` for the
declared value or return type. A type that exists only in documentation
can use the name token in the comment as its jump target. Keep compound
expressions intact until lookup. Extra annotation data must be serializable
in `tag.extra.annotation`. See the [database guide](database.md).

These optional hooks leave ordinary lookup unchanged when absent.

| Option | Contract |
| --- | --- |
| `assignment(text, tag, rhs)` | Return the expression to follow, an optional one-based return position and an optional operation. Return the incoming `rhs` for an ordinary assignment. |
| `subscripts` | Set true to capture balanced square-bracket suffixes in `part.indexes` in source order. |
| `receiver_annotation(prefix, query, stop)` | Return an asserted type for the whole receiver, or nil. The prefix ends just before the member operator at byte offset `stop`. Check the token before interpreting a comment. |
| `resolve_annotation(index, query, tag, part, parent, lookup)` | Return a receiver name or nil for ordinary type lookup. The expression part can carry `call`, `position`, `indexes` and `operation`. The previous receiver's annotation state is passed as `parent`. |
| `project_type(index, query, part, lookup)` | Apply subscripts or operations after inference, including the result of an assignment. Return a replacement name or nil to retain the current name. |
| `argument_type(text)` | Return a type for a single argument during [overload resolution](#call-results), or nil to use shared expression inference. |
| `overloads(tag)` | Return additional signature tags for call help or nil. Keep a single project declaration for source navigation. |
| `accessors[operator].present(tag, query)` | Return the tag or a lookup-specific copy before adapting receiver arguments. Keep generic substitutions off the indexed symbol. |
| `file_access` | Set of access labels visible only inside their declaring file. |
| `module_paths(index, spec, paths)` | Return a set of indexed module paths. Keep `paths` for the ordinary filename matches. |
| `source_location(tag)` | Return a local path, line and column for an explicit definition jump. Missing targets or targets outside open projects fall back to the declaration. |
| `completion_site(rules, index, doc, line, col, library, blocked)` | Return a contextual completion site with `partial` to replace a custom prefix. Optional `stop` is the exclusive end byte column of the word to replace, including any suffix after the caret. Optional `keys(file, query, partial)` supplies candidates. Omit it to use the index. Return nil to keep the default. Runs when interpolation has no active expression. If `blocked` is true, verify the token and grammar before allowing suggestions. |

For a line-oriented grammar, `scanners.records.word_site(character, contexts, minimum)`
creates a `completion_site` callback. Supply a Lua pattern for one character,
an array of patterns for the text preceding the word, and a minimum prefix
length in bytes. Both assembly packages allow a mnemonic at the start of
a line or after a label. This keeps periods inside a mnemonic during
replacement and allows two-letter commands. In a blocked token or outside
those positions the callback returns nil and normal context rules apply.

The `lookup(index, query, text, source)` callback resolves a named type
using imports, scopes and the library index. It returns the short name
and sets `query.qualified` and `query.target`. Keep separate lookup state
for each union alternative. Store any state needed by the next expression
part in `query.annotation`. Put temporary field tags in `query.members`
and set `query.structural` when those are the only available members.
Use `index:annotation_names(prefix, offer)` to enumerate public type names
with `offer(name, tag)` from the live overlay and bounded SQLite queries.

## Typed declaration prefixes

For a typed brace grammar, `extra_patterns` places tokenizer patterns before
the usual string, comment and identifier rules. Use it for additional
documentation delimiters or syntax that could be mistaken for one.
For an inline pragma, assign the `attribute` token role to its introducer.
The scanner skips the immediately following balanced parentheses and
keeps the rest of the line available for a declaration. See the
[D](../languages/d/rules.lua) and [Dart](../languages/dart/rules.lua) rules.

`declaration_heads[keyword](scanner, token)` runs outside functions after
the declaration keyword. Look ahead without consuming incomplete input.
On success consume through the name, leaving the opening parenthesis for
the shared signature reader. Return the name token, optional qualified
receiver and result type. An optional fourth return value supplies the
kind of a non-callable declaration. Return nil to skip an incomplete head.
Omitting the table keeps the standard brace parser. See the
[C3 rules](../languages/c3/rules.lua) for receiver and constant examples.

`grouped_declarator(scanner, token, previous, in_class)` handles names
inside a group before the parameter list. The brace scanner calls it
outside function bodies when an identifier or type suffix precedes `(`.
`token` is that identifier or suffix, `previous` is the preceding token
if available and `in_class` indicates a member declaration.

Look ahead before consuming any tokens. Return `nil` without advancing
to keep the ordinary parser, which is also the default without a callback.
For a function, consume through the group's closing delimiter and return
the name token. Leave the actual parameter list for `scanner:signature`.
For a non-callable declaration, consume its suffix as well and return the
name token and kind. The [C rules](../languages/c/rules.lua) distinguish
`void (create)(int n);` from `void (*callback)(int n);` this way.

## Test a rule change

Restart Pragtical to reload trusted rules. **Reload Language Definitions**
refreshes the data catalog. **Rebuild Index** forces a new scan.
Add a representative declaration test, a negative case in a string or comment,
and a cross-file [editor test](testing.md).
Check both the completion entry and its navigation target.
