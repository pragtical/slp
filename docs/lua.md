# Lua annotations

SLP reads [LuaLS LuaCATS annotations](https://luals.github.io/wiki/annotations/)
in Lua source files and [library interfaces](libraries.md). It uses the native
tokenizer to distinguish comments from strings. No Lua code from the project
or its dependencies is executed.

## Using an API with documented return types

A class can live entirely in a documentation block. The following interface
models an API that returns one record, several records, or an error.

```lua
renderer = {}
renderer.font = {}

---Information from a font file.
---@class renderer.font.metadata
---@field public family string? Family name, when available.
---Some files omit this flag.
---@field public monospace boolean

---@param font_or_path renderer.font | string
---@return renderer.font.metadata | renderer.font.metadata[] | nil
---@return string? errmsg
function renderer.font.get_metadata(font_or_path) end
```

In a file using this API, try these expressions.

```lua
local info, err = renderer.font.get_metadata(path)
if info then
  print(info.family)
end

local group = renderer.font.get_metadata(fonts) or {}
print(group[1].monospace)
```

After `info.` or `group[1].` the popup includes `family` and `monospace`.
The second result `err` has its own type. **Go to Definition** on a field
opens the `@field` line at its name. In a type annotation it follows the
qualified type to its class, even when the Lua binding has another name.

The declaration file must be in the indexed project or an installed Lua
library. For example, a separate project can use a copy of Pragtical's Lua
API interfaces under `USERDIR/slp/libraries/lua/pragtical/`. Use
**Reload Language Definitions** after changing a personal library. After
updating the scanner, restart Pragtical and run **SLP: Rebuild Index**
in the project.

## Type expressions

| Form | What completion follows |
| --- | --- |
| `T?`, `A \| B`, `(A \| B)[]` | Non-nil alternatives, including an array element after a subscript |
| `T[]`, `[A, B]` | The element type or the selected one-based tuple slot |
| `table<K, V>`, `{ [string]: V }` | The value type after a subscript |
| `{ item: T, next?: { name: string } }` | Named fields and nested records |
| `fun(key: string, flag?: boolean): T` | The signature and result of a typed function or field |
| `Box<T>`, `fun<T>(value: T): T` | Type arguments from a specialization or call |
| `"auto" \| "manual"` | Literal choices in arguments and comparisons, including inside quotes |

## Completing comparisons

With the caret between the quotes in `if type(value) == "" then`, SLP
offers the eight [standard Lua type names](https://www.lua.org/manual/5.5/manual.html#pdf-type).
Choose `nil` here to insert the string `"nil"`. The same lookup works with
`~=`, annotated variables and the first result of a call.

Declare alternatives in your own code with a literal union, an alias or
an enum. For example, typing `re` between the quotes below offers `ready`
with its description.

```lua
---@alias State
---| '"ready"' # The next job can start.
---| '"busy"' # A job is still running.

---@return State
function queue.state() end

if queue.state() == "" then
  queue.start()
end
```

A plain `table` value keeps its own fields. The functions of the global
`table` library do not become methods on every Lua table.

## Annotation reference

| Annotations | Editor behavior |
| --- | --- |
| `@class`, `@field` | Index standalone and bound classes, bases, optional fields, typed indexes, methods and field documentation. An `(exact)` declaration filters later undeclared field writes on the same binding. |
| `@private`, `@protected`, `@package` | Limit member visibility to the class, its descendants or the declaring file as appropriate. The same scopes and `public` can precede a field name. |
| `@alias`, `@enum` | Follow aliases. Suggest literal alternatives, multiline `---\|` entries with descriptions, enum values and `(key)` names in arguments and comparisons. |
| `@param`, `@vararg`, `@return` | Attach argument types and help, optional parameters and separate positional results. Prefer `@param ...` for variadic arguments. |
| `@type`, `@cast`, `@as` | Type a declaration, refine a binding as of a particular line, or assert an expression type with an inline long comment. Casts accept replacement, addition and subtraction. |
| `@generic` | Bind class, alias, method and function type variables. Explicit parameter bounds and backtick captures can identify a result type. |
| `@overload`, `@operator` | Show alternative signatures, choose results using arity, literals and known argument types, and follow declared call and simple unary or binary operator results. |
| `@meta`, `@module` | Read declaration interfaces and resolve explicit module names and annotated imports. A named project meta file can be imported independently of its filename. `@meta _` hides the project file from imports. |
| `@source`, `@see` | Follow a project source location or show a related symbol in the documentation. Source paths can be relative, absolute or local file URIs with an optional line and column. |
| `@async`, `@deprecated`, `@nodiscard`, `@version` | Display declaration notes with the documentation. |
| `@diagnostic` | Recognized as a LuaLS control directive. SLP does not run diagnostics. |

Type `---@` to see annotation names and a usage example for each one.
In the example below, typing `te` after the second `@param` offers `text`.
The first tag already documents `width`.

```lua
---@param width integer
---@param te
local function split_lines(text, width) end
```

Accept `text` and type a space to switch to type suggestions. Inside a type
expression the popup includes public class and alias names. A variadic
function also offers `...` as a parameter. Before a table literal, `@class`
and `@enum` suggest its binding and `@field` suggests its direct fields.
Ordinary comment text stays outside symbol lookup. Literal argument
suggestions require a matching declaration.

## Inference limits

SLP combines declared types and nearby source expressions. It
does not check programs for type errors, infer arbitrary control flow,
evaluate metamethods, or enforce Lua runtime versions. A union return
may depend on a runtime argument. For example, use `info.` to inspect a
single font and `info[1].` to inspect a group. An explicit `@type` or
`@cast` can narrow an ambiguous result.

Recursive aliases, expression depth, type expansions and database lookups
are bounded for interactive use. Nested generic constraints, overloaded
operators and computed table keys can remain ambiguous. Source redirects
are limited to files in open projects. LuaLS diagnostic actions and
provider-specific UI such as clickable Markdown links are outside the
scope of the plugin.

The [Lua package](../languages/lua/rules.lua) wires the scanner to the
[type grammar](../languages/lua/types.lua), [annotation handling](../languages/lua/annotations.lua)
and [type resolution](../languages/lua/resolve.lua). The shared hooks are
documented in [language rules](rules.md#typed-annotations-and-expressions).
