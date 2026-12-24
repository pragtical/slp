# Library interfaces

SLP reads library declarations on the indexing worker. The files are
never executed. The editor looks up matching names in SQLite and can jump to
their source. When the project also declares a library symbol, the popup
shows the library's signature and documentation first. Scroll down to see
the project declaration and its location. **Go to Definition** prefers the
project source. A local binding or a symbol in a different namespace keeps
its own documentation.
The [catalog](languages.md) links to each bundled collection.

## Install a personal library

Choose the folder identifier from the catalog link, such as `cpp`, `csharp`,
`php` or `lua`. Create a directory for each library. Nested directories inside
it are fine.

```text
USERDIR/slp/libraries/
  lua/
    editor/
      db.lua
      system.lua
    socket/
      http.lua
  php/
    phpstorm/
      standard/
        standard_1.php
```

On Linux the default root is usually `~/.config/pragtical/slp/libraries/`.
Copy the actual files into the library directory. The walker skips symlinks
and files outside a named library. Open a matching project document and run
**SLP → Reload Language Definitions** after adding, editing or deleting
a library. **Rebuild Index** forces another scan of existing sources.

For example, copy the Lua files from Pragtical's `docs/api/` into the
`lua/editor/` directory above. Type `db.open(` for its signature, or
`local connection = db.open("data.db")` and then `connection:` for methods.
PHP packages can use PHPDoc and normal declarations such as the ones in
[PhpStorm stubs](https://github.com/JetBrains/phpstorm-stubs). Copy only
the extensions and versions used by the project to avoid conflicting
overloads. Keep each upstream license with the files it covers.

## Write an interface

Use the language's own source extension, declarations and documentation
conventions. Names, parameters, inheritance and return types come from the
scanner. A comment before a declaration can supply Markdown prose. Include
what the operation does, when to use it, one useful example or edge case
and what to check on failure. Keep code samples short enough for a popup.

For example, save this as `lua/network/client.lua` beneath the personal
library root.

```lua
---@meta client

---Open a connection. Use `client.open("localhost", 9000)` for a local service.
---A connection failure returns `nil` and an error message.
---@param host string DNS name or address.
---@param port integer TCP port.
---@return Client?
---@return string? error
function client.open(host, port) end

---Flush pending writes and release the connection.
function Client:close() end
```

`---@meta client` declares the module for `require "client"`. A bare
`---@meta` leaves globals directly accessible. Use `---@param name? Type`
for optional arguments, `---@overload fun(...): Type` for alternate calls
and `---@version JIT` for LuaJIT built-ins. See [string buffers](../languages/lua/libraries/luajit/string/buffer.lua)
and [standard strings](../languages/lua/libraries/stdlib/string.lua).

### jQuery completion

For a project that loads jQuery as a global, save the following example as
`USERDIR/slp/libraries/javascript/jquery/jquery.js`. TypeScript also reads
personal JavaScript libraries. SLP reads the declarations without loading
jQuery or running the file.

```js
/**
 * Select elements using a CSS selector. An empty selection is valid.
 * @param {string} selector - For example, ".menu a".
 * @returns {JQuery} The matching elements.
 */
function $(selector) {}

/** A collection of matched elements. */
class JQuery {
  /**
   * Add a CSS class to each matched element.
   * @param {string} name - One or more space-separated class names.
   * @returns {JQuery} The same collection.
   */
  addClass(name) {}

  /**
   * Search the descendants of each matched element.
   * @param {string} selector - A CSS selector relative to the collection.
   * @returns {JQuery} The matching descendants.
   */
  find(selector) {}
}
```

Run **SLP → Reload Language Definitions**. Type `$("select").` to see
`addClass` and `find`, or try `$(".menu").find("a").ad`. Both
[`$()`](https://api.jquery.com/jQuery/) and
[`find()`](https://api.jquery.com/find/) return a jQuery collection.
The `@returns` annotations connect each call to its methods.
This example covers two collection methods. Extend the class with the
overloads you use, following the [jQuery API](https://api.jquery.com/).

To provide methods on `$` itself, add assignments at the top level of
the same personal file. In this example, `$.getJSON("/items").` offers
`done` and `.done(render).` keeps the request as the receiver.

```js
/**
 * Request JSON and return a request that can register callbacks.
 * @param {string} url - The resource to fetch.
 * @returns {JQueryXHR} The pending request.
 */
$.getJSON = function(url) {};

/** A request returned by jQuery Ajax helpers. */
class JQueryXHR {
  /**
   * Call the handler with the parsed data when the request succeeds.
   * @param {Function} handler - Receives the data, status and request.
   * @returns {JQueryXHR} The same request.
   */
  done(handler) {}
}
```

## Maintain bundled sources

Ship the standard library under `languages/<package>/libraries/stdlib/`.
The worker scans library subdirectories recursively. For example, Shell
loads `stdlib/manual/commands.api` and `stdlib/manual/variables.api` alongside
`stdlib/builtins.api`. The parser treats `manual/` like any other subdirectory.

By convention, `stdlib/manual/` contains stubs generated from upstream
reference manuals archived by DevDocs, along with their license and
attribution. To change these stubs, edit the generator and
[regenerate the package](library-sources.md#offline-reference-manuals).
Keep hand-written additions outside `manual/` so they survive a refresh.

Use the natural module or type as the file name. Nested modules can use
directories like [jit/profile.lua](../languages/lua/libraries/luajit/jit/profile.lua).
Keep optional third-party libraries in the personal tree. For third-party
sources put the license and attribution inside the affected collection.
Original Pragtical work uses the repository license.

Some SDKs expose declarations without bodies. The [interface rules](rules.md#library-scanning)
read a restricted source grammar for these bundled files. Examples include
[Java declarations with Javadoc](../languages/java/libraries/stdlib/String.java),
[Go package comments](../languages/go/libraries/stdlib/bytes.go) and
[Python stubs with docstrings](../languages/python/libraries/stdlib/json.pyi).
These files are input to the indexer. They can omit implementations, imports
and supporting types required by a compiler. Personal source files use the
normal language scanner. See [catalog maintenance](catalogs.md) for the
regeneration commands and SDK versions.

## Formats without declarations

Use a plain `.api` file for vocabulary or built-ins that have no suitable
declaration syntax. It is a sequence of LuaDoc-style blocks separated by
blank lines. A `---` line preserves a paragraph break within Markdown. The
first annotation specifies the kind and name. All following annotations
belong to that one symbol.

```text
--- Read a file at configure time. Changes trigger reconfiguration.
---@method read(path: str)
---@scope fs
---@requires fs fs = import('fs')
---@return str

--- Set spacing outside an element.
---@property margin
---@example margin: 0 auto;
---@example margin: 1px 2px 3px 4px;
---@value auto
---@value 0
```

Use one block per overload. Write `@type` for a value, `@return` for a
call result, `@extends` for bases, `@static` for a static member and
`@container` for a qualified name that owns members. `@requires` takes
the module identifier followed by its import statement. Add an
`@alternative` for each equivalent import. Repeat `@param name: Type`
instead of an inline signature to describe positional arguments, and
`@kwarg name: Type = default` for named options. Use `...` for an omitted
default. `@provider` gives a runtime label. Each `@value` supplies one
candidate and each `@example` supplies one source line for help.
Use `@syntax` for the complete declaration shown in a Markdown code block
when a name and a parenthesized parameter list cannot express the grammar.
The short name remains the text inserted by completion.

For a single-token value, append ` # ` and a Markdown description to
explain that choice. The popup inserts only the spelling before the
separator. A plain `@value` still supplies the entire line as a candidate.
For example, [EditorConfig](../languages/editorconfig/libraries/stdlib/indentation.api)
documents the meaning of `tab` separately for each property.

```text
--- Choose how to indent each new line.
---@property indent_style
---@syntax indent_style = space
---@value space # Indent with spaces.
---@value tab # Fill indentation with tabs and use spaces for the remainder.
---@value unset # Clear any earlier `indent_style` preference.
```

```lua
--- Copy a general-purpose register.
---@instruction mv
---@syntax mv xd, xs1
---@provider RISC-V · assembler pseudo-instruction
---@example mv a0, a1
```

See [Meson dependencies](../languages/meson/libraries/stdlib/dep.api)
and [CSS properties](../languages/css/libraries/stdlib/properties.api).

## Command help

A [command-aware package](rules.md#command-invocations) can show syntax,
complete a subcommand and suggest options. A personal file such as
`USERDIR/slp/libraries/sh/build/meson.api` can contain this example.

```text
--- Configure and build a Meson project.
---@function meson
---@syntax meson [options] command [arguments]
---@option --help Show the available commands.
---@subcommand setup Configure a build directory.
---@option --prefix Set the installation prefix.
---@option --wipe Reconfigure the build directory from scratch.
---@subcommand compile Build one or more targets.
---@option --verbose Show full compiler commands.
```

Put global options before the first `@subcommand`. Each later `@option`
belongs to the preceding subcommand. Each spelling needs its own Markdown
description. Type `meson s` to complete `setup`, then `--` for its flags.
`--verbose` belongs to `compile`. Accepting a flag replaces the current
word and preserves an existing `=value`. **Ctrl+Shift+Space** displays usage.

### Installed commands

In shell scripts, PKGBUILDs, batch files, PowerShell and Tcl, try typing
`m` in command position. Functions and variables stay available. Executable
suggestions show the resolved path. Earlier entries on Pragtical's `PATH`
win when names repeat. Windows uses `PATHEXT`. Unix builds with LuaJIT
check execute permission. Other Lua builds can only check file type,
so they may also show non-executable files. The scan runs in the background
and refreshes after a minute of use or **Rebuild Index**. An editor started
from a desktop launcher can inherit a different environment from a terminal.

After a command name, SLP checks for completion data on a worker. For
example, a Zsh installation can describe `git checkout -b` and
`git commit --amend` separately. The same readers apply to every program.
They recognize literal Bash word lists, multiline switch declarations,
verb and option arrays, and simple dispatch cases. For Zsh they read
command lists, `_arguments` switches and named arrays shared by handlers.
For Fish they read literal `complete` records including common subcommand
conditions. They never evaluate shell code.

The search includes the user's XDG data and Fish configuration directories,
the installation's `share` directory and XDG system data directories.
It checks common locations such as `bash-completion/completions/<name>`,
`zsh/site-functions/_<name>`, Zsh's bundled completion directories and
`fish/completions/<name>.fish`. SLP reads up to 1 MiB per command and
caches up to 64 lookups for a minute. Options computed by running the
command, sourcing other scripts or inspecting a repository may be absent.

A project function shadows installed commands. Personal definitions take
priority over bundled entries. Installed files can supply extra options
for standard utilities. Without metadata, shell, batch and PowerShell
can suggest literal first arguments and switches seen elsewhere in the
project. Those suggestions include a source location. An ordinary argument
can look like a subcommand. The parser handles the current line and one
level of subcommands. It does not expand aliases, check every option
combination or generate argument values such as Git branch names.

### Import command help

Use [the importer](../tools/import_help.lua) from the plugin directory
to build a personal library from saved plain text. Pass the language
package, the command name, `file=` followed by the main help page and optionally
one or more `subcommand=filename` arguments. This works without installing
the tool that produced the help text.

```sh
pragtical run tools/import_help.lua sh meson file=meson.txt setup=setup.txt
```

Alternatively, explicitly choose a **trusted executable** by absolute path
and specify the help form it documents. The following invocation runs
`/usr/bin/meson --help` and `/usr/bin/meson setup --help` once.

```sh
pragtical run tools/import_help.lua sh meson exec=/usr/bin/meson form=--help setup
```

Replace `sh` with `batch` or `powershell` to target those packages.
For example, in PowerShell, use the installed program's actual path.

```powershell
pragtical run tools/import_help.lua powershell meson 'exec=C:\Tools\meson.exe' form=--help setup
```

Use `form=--help`, `form=-h`, `form=/?` or `form=help`. The last form
places `help` before the subcommand. No universal help switch exists.
Check the program's documentation first. The importer never guesses
a switch or executes subcommands discovered in help text on its own.
Each explicit process has a five-second read limit and a 1 MiB output limit.

The importer recognizes aligned option columns, wrapped usage lines and
English headings containing the word `commands`. A program's main help page
may describe only the most common subcommands. Check the generated
descriptions and available flags. Rerunning the tool replaces its generated
file at `USERDIR/slp/libraries/<package>/command-help/<command>.api`.
Keep hand-written additions in a separate file. An unsuccessful import
leaves the previous file intact. Run **SLP → Reload Language Definitions**
after importing.
