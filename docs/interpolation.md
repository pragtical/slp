# Completion inside strings

When the caret is inside a literal, SLP offers symbols only where
the language allows a substitution or an explicit completion context
applies. For instance, PHP `check("arr")` gets no SLP suggestions.
In `"Hello $arr"` a visible `$arrLocal` qualifies, while `array_map` does
not. In `"{$row['']}"` put the caret between the single quotes to see
keys of `$row`. The list closes when you leave the substitution.

This affects automatic and manual SLP completion. Pragtical's
independent word suggestions and other providers retain their own settings.
[Explicit contexts](rules.md#context-sensitive-completion) such as header
paths, Meson options and HTML attribute values take precedence.

## Add an interpolation rule

Put `interpolation` in `languages/<package>/rules.lua`. It works on a
custom scanner and in the options of `scanners.language.build`. Start with
a private tokenizer that emits `literal` for the quotes and their contents.
The shared builder also accepts `quotes` at the **top level** for extra
tokenizer delimiters, e.g. `quotes = { { '"""', '"""', '\\' } }`. Put longer
delimiters first. Keep any display highlighter independent of these rules.

A language with a double-quoted template and a short variable form could use

```lua
interpolation = {
  {
    quotes = { '"' }, escape = "\\",
    { "${", "}" },
    { "$", names = true }
  }
}
```

Here `"${user.}"` uses ordinary receiver resolution. `"$user"` offers
bindings. `"\$user"` and `'$user'` are literal. Put the longer opener first.
A different package can require a prefix, escape repeated markers and
restrict names to certain symbol kinds.

```lua
interpolation = {
  {
    quotes = { "'", '"' }, prefix = "%f[%w_]f$", escapes = { "{{" },
    { "{", "}", names = { variable = true, parameter = true } }
  }
}
```

### String and field options

| Option on a string rule | Meaning |
| --- | --- |
| `quotes` | Ordered **literal strings** at the start of the native token. Include any prefix consumed by that token, such as Meson's `f'`. |
| `prefix`, `exclude` | Lua patterns matched against the source immediately **before** the opening token. Anchor at the end with `$`. The first is required when supplied. The second vetoes a match. |
| `escape` | Literal introducer that escapes the following byte. Field openers take priority, so `\` can also begin `\(`. |
| `escapes` | Complete sequences to skip before checking openers, such as `{{` or `$$`. |
| `unquoted` | Also look for active substitutions in ordinary text on the current line. Outside a field, keep normal code completion. Used by shells, configuration formats and templates. |
| `embedded` | Include the opening token itself in the field parser. Useful when the native token is already a substitution, as in Sass. |
| `select(before, quote)` | Optional callback. Return true to use the rule, false or nil to skip it, or a replacement table of escapes and fields for this token. See [Swift](../languages/swift/rules.lua) and [C#](../languages/csharp/rules.lua). |

The numbered entries of each string rule specify fields. Entry 1 is the
nonempty literal opener. Entry 2 is the literal closer. Omit the closer
for short names such as `$user`. The parser tracks balanced parentheses,
braces and brackets, skips strings in expressions and resumes after a
closed field. Use literal delimiters here, without Lua pattern escaping.

| Option on a field | Meaning |
| --- | --- |
| No restriction | Use expression completion, including locals, project symbols, imports, built-ins and inferred members. |
| `commands` | Set to `true` on a paired field to apply the package's [command policy](rules.md#command-invocations) inside it. The opener starts a new command, even inside a quoted string. |
| `names` | `true` admits variables, locals, parameters and constants. A kind set selects an explicit subset. Same-file bindings preceding the caret and visible locals qualify. |
| `library` | With `names`, set to `true` to include matching kinds from the definition index. A single kind such as `"variable"` filters the index before the result limit. No environment variables are read from the host. |
| `identifier` | Anchored Lua pattern for a short or delimited name. The default accepts word characters, underscores, non-ASCII bytes and the empty prefix. |
| `accept(tag, query)` | An optional predicate for bindings, including library entries and implicit receivers. For example, [Perl](../languages/perl/rules.lua) checks the sigil on the declaration to distinguish arrays from scalars. |
| `strings` | Set of individual quote characters inside an expression. Defaults to both quotes and the backtick. |
| `format`, `nested` | A single-character Lua pattern that starts format text at field depth one. `nested = true` reopens expression completion in nested groups. |
| `context(body, blocked)` | Override classification. Receives text after the opener through the caret and an open inner quote, a format flag or a false value. Return a completion request below, or nil/false for literal text. |

Put longer openers first when they share a prefix. For example,
[Shell](../languages/sh/rules.lua) checks `{ "$((", "))" }` for arithmetic
before `{ "$(", ")", commands = true }` for commands. In `echo "$(cp -R)"`,
the flag belongs to `cp`. The surrounding `echo` and quotation marks stay
outside the command lookup.

### Callbacks and results

A field callback can return one of these tables. `partial` is the exact text
to replace immediately before the caret. Omit it for the editor's usual
partial symbol. Keep punctuation, sigils and quote delimiters out of it.

- `{ expression = true }` uses normal code lookup.
- `{ expression = true, commands = true, body = body }` starts command
  lookup at the first byte of the field. Include the exact text from
  just after the opener up to the caret.
- `{ names = kinds, partial = name }` restricts bindings. Optional
  `local_only = true` excludes file globals inside a callable. `receiver`
  supplies an implicit binding when the callable has a scope. Set `scope`
  to the requested container name or `container` to the enclosing symbol
  kind, as in [INI](../languages/ini/rules.lua).
- `{ members = kinds, partial = name }` filters the resolved receiver.
  An unknown receiver yields no candidates. See [Groovy](../languages/groovy/rules.lua).
- `{ keys = callback, partial = name }` delegates to
  `callback(file, query, partial)`. Return a map from insertion text to
  `{ tag = { kind = "property" }, rank = 350, desc = "..." }`. The live file
  can be absent while indexing. [PHP](../languages/php/rules.lua) uses
  `Scanner.window(rules, doc, first, line, col)` to inspect nearby tokens.
  It follows literal array initializers, nested literal keys and direct
  subscript writes. A new assignment replaces prior keys.

For delimiters the tokenizer cannot identify by itself, the package can
define `rules.string_context(doc, line, col, role, before, literal)`. It receives the live
document, one-based line and byte column and the native token role.
When available, `before` is text preceding the opening delimiter and
`literal` includes that delimiter and the text up to the caret. Return
a string rule plus the body through the caret, false to suppress completion,
or nil to continue ordinary detection. See the labelled string helper in
[scanners/strings.lua](../scanners/strings.lua) and the
[shell package](../languages/sh/rules.lua).

For an explicit key context the callback may instead return
`{ partial = prefix, keys = lookup }`. The editor calls
`lookup(file, query, partial)` for a map of completion items keyed by
insertion text. The [PHP rule](../languages/php/rules.lua) looks up literal
array keys and documented entries such as `$_SERVER['REQUEST_METHOD']`.
A later assignment supersedes the bundled keys. Test a different variable
and ordinary quoted prose to check for leaked suggestions.

For paired quote operators, `Strings.paired(spec, prefixes, delimiters, active)`
adds literal patterns to the builder before `build(spec)`. When `active` is
true, it registers the opener and its matching terminator in the first
interpolation rule's `quotes` list and `closing` map. When false, the
contents remain literal. [Ruby](../languages/ruby/rules.lua) uses this
to distinguish `%Q{…}` from `%q{…}`.

## Language references

These links describe the source languages. The examples identify the forms
recognized by the bundled packages. Expression lookup still depends on
the active package's scanner and definitions.

| Language | Recognized forms |
| --- | --- |
| [PHP](https://www.php.net/manual/en/language.types.string.php) | Double quotes, backticks and heredocs. `$name`, `$row[key]`, `$user->field`, `{$user->method()}` and `{$row['key']}`. Single quotes and nowdocs stay literal. |
| [JavaScript](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Template_literals), [TypeScript](https://www.typescriptlang.org/docs/handbook/basic-types.html), [ReScript](https://rescript-lang.org/docs/manual/tagged-templates/) | Backtick templates with `${expr}`. |
| [Python](https://docs.python.org/3/reference/lexical_analysis.html#f-strings) | `f` and `t` strings, raw combinations, triple quotes, `{expr}`, doubled braces and format fields. |
| [C#](https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/tokens/interpolated) | `$"…"`, `$@"…"`, `@$"…"` and triple-quoted raw forms. The dollar count determines the brace count in raw strings. |
| [Kotlin](https://kotlinlang.org/docs/strings.html), [Scala](https://docs.scala-lang.org/scala3/book/string-interpolation.html) | `$name` and `${expr}` in ordinary and triple quotes. Kotlin supports multiple dollar signs. Scala requires an interpolator prefix. |
| [Dart](https://dart.dev/language/built-in-types#strings) | Short names and braced expressions in non-raw strings, including triple quotes. |
| [V](https://docs.vlang.io/v-types.html) | `${user.name}` and expressions in single or double quotes. In `${age:(width)}`, `width` is code. Static format flags and raw strings stay literal. |
| [Groovy](https://docs.groovy-lang.org/docs/latest/html/documentation/core-syntax.html) | GString expressions, dotted properties and short names in double, triple-double and dollar-slashy strings. |
| [Haxe](https://haxe.org/manual/lf-string-interpolation.html) | Single-quoted `$name` and `${expr}`, escaped `$$`. |
| [Blade](https://raw.githubusercontent.com/seanpm2001/Blade-lang_Blade/master/tests/string.b) | `${expr}` in single and double quotes. |
| [Julia](https://docs.julialang.org/en/v1/manual/strings/#string-interpolation) | `$name` and `$(expr)` in ordinary strings and command literals. |
| [D](https://dlang.org/spec/istring.html) | `$(expr)` in `i`-prefixed quotes and backticks. |
| [Swift](https://docs.swift.org/latest/documentation/the-swift-programming-language/stringsandcharacters/), [CUE](https://cuelang.org/docs/reference/spec/#interpolation) | `\(expr)` and matching hash delimiters. |
| [Gravity](https://github.com/marcobambini/gravity/blob/master/ARCHITECTURE.md), [Wren](https://wren.io/values.html) | Gravity `\(expr)` and Wren `%(expr)` in double quotes. |
| [Buzz](https://buzz-lang.dev/0.6.0/guide/types.html) | Brace expressions in double-quoted strings and multiline backtick strings. Pattern literals `$"..."` and quoted identifiers `@"..."` do not interpolate. |
| [Lobster](https://aardappel.github.io/lobster/language_spec.html), [Tau](https://pkg.go.dev/github.com/NicoNex/tau) | Brace expressions in double-quoted strings. |
| [Nim](https://nim-lang.org/docs/strformat.html), [Rust](https://doc.rust-lang.org/std/fmt/) | Nim `fmt` and `&` expression strings. Rust captured identifiers in standard formatting macros. |
| [Ruby](https://docs.ruby-lang.org/en/master/syntax/literals_rdoc.html), [Elixir](https://hexdocs.pm/elixir/sigils.html), [MoonScript](https://moonscript.org/reference/) | `#{expr}`. Ruby includes interpolating heredocs and percent strings. Elixir distinguishes lowercase and uppercase sigils. MoonScript requires double quotes. |
| [Ring](https://ring-lang.github.io/doc1.28/stdlib.html), [Sass](https://sass-lang.com/documentation/interpolation/) | `#{expr}` in Ring formatting calls and Sass strings or selectors. |
| [Nix](https://nix.dev/manual/nix/latest/language/string-interpolation) | `${expr}` in double-quoted and indented strings. |
| [Meson](https://mesonbuild.com/Syntax.html#format-strings) | `f'@name@'` and the multiline variant. Only a binding name is allowed. |
| [Shell](https://www.gnu.org/software/bash/manual/html_node/Double-Quotes.html), [PKGBUILD](https://wiki.archlinux.org/title/PKGBUILD), [PowerShell](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_quoting_rules) | `$name`, `${name}` and `$(…)`. Each shell supplies its own escape syntax. |
| [Perl](https://perldoc.perl.org/perlop#Quote-and-Quote-like-Operators), [Tcl](https://www.tcl-lang.org/man/tcl8.6/TclCmd/Tcl.htm) | Perl scalar and array substitutions in double quotes, backticks, interpolating heredocs, `qq` and `qx`. Tcl variable and bracketed command substitutions. |
| [Batch](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/setlocal), [AutoHotkey v1](https://documentation.help/AutoHotkey-en/Variables.htm) | Percent-delimited variables. Batch also recognizes `!name!`. AutoHotkey limits quoted substitutions to legacy command arguments. |
| [Make](https://www.gnu.org/software/make/manual/html_node/Reference.html), [CMake](https://cmake.org/cmake/help/latest/manual/cmake-language.7.html#variable-references) | Make `$(name)` and `${name}`. CMake `${name}`, `$ENV{name}` and `$CACHE{name}`. |
| [dotenv](https://docs.docker.com/compose/how-tos/environment-variables/variable-interpolation/), [Nginx](https://nginx.org/en/docs/http/ngx_http_rewrite_module.html) | Dollar names and braced names. |
| [INI](https://docs.python.org/3/library/configparser.html#interpolation-of-values), [Apache](https://httpd.apache.org/docs/2.4/configuring.html), [SSH config](https://man.openbsd.org/ssh_config), [Caddyfile](https://caddyserver.com/docs/caddyfile/concepts#environment-variables) | ConfigParser-style `%(key)s` or `${key}`, Apache and SSH `${name}`, Caddy `{$name}`. Runtime availability depends on the application. |
| [Inno Setup](https://jrsoftware.org/ishelp/topic_directives.htm), [psql](https://www.postgresql.org/docs/current/app-psql.html#APP-PSQL-INTERPOLATION) | Inno `{#expr}` and psql `:'name'` or `:"name"`. |
| [EEx](https://hexdocs.pm/eex/EEx.html), [EJS](https://ejs.co/), [ERB](https://docs.ruby-lang.org/en/master/ERB.html), [HEEx](https://hexdocs.pm/phoenix_live_view/Phoenix.Component.html), [Liquid](https://shopify.github.io/liquid/basics/introduction/) | Percent tags, HEEx unquoted brace expressions and Liquid output or tag delimiters. These use the template package's own symbol index. |

## Limits and verification

The plugin examines up to 32 previous lines for the opening quote and up to
96 for labelled strings and PHP key assignments. Very long strings, custom
formatting macros and deeply nested templates can exceed what these lexical
rules recognize. The plugin does not execute
code, read process secrets, evaluate dynamic keys or load a second language
server for embedded expressions. Ordinary formatting calls that receive
their values as separate arguments do not enable expression lookup in a
string. For example, a [GDScript format string](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_format_string.html)
does not turn a field name into a local variable.

Add a positive and a literal case to
[tests/interpolation.lua](../tests/interpolation.lua) for each participating
package. Test escapes, a closed field followed by text, an empty prefix and
an unfinished expression. Add a [real editor test](../tests/editor.lua) when
changing selection, ranking or completion sources. Follow the
[isolated testing instructions](testing.md).
