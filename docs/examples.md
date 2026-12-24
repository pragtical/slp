# Language examples

Try these examples in a project with the relevant declarations or imports.
Use **Ctrl+Space** to request completion and **Alt+D** to follow a name.
The [language catalog](languages.md) lists all 122 packages and their
coverage. See the [user guide](usage.md) for shortcuts and settings.

## C and C++

C and C++ complete members after `.` and `->`, including fields in
`typedef struct { … } AppState;`. C++ also recognizes `::`.

Inside an include, SLP suggests indexed project headers and known
library headers.
For example, typing `#include <SDL3/` offers `SDL3/SDL.h` when the
project contains `vendor/sdl/include/SDL3/SDL.h`. Accepting the
suggestion adds a missing closing delimiter. Use `./` or `../` to
restrict completion to a path relative to the current file.
C++ also completes header units in `import <vector>;` and
`export import "api.hpp";`.

Press **Alt+D** on an include to open its project header, a documented
library interface or a matching [installed header](imports.md).
For example, `<stdlib.h>` opens the C declarations and `<vector>` opens
the C++ interface. SLP ships a target for each of the
[31 C23 headers](catalogs.md#c-standard-headers). Direct and transitive
includes help select declarations. Standard library hints show required headers.

Enum members appear under their type. The scanner indexes each branch
of a conditional directive, including alternatives that share a closing
brace. SLP does not evaluate build conditions, expand macros or read
project compiler flags. A suggested path might still require an include
directory in your build configuration.

[Header path completion](rules.md#header-paths) also works with
Objective-C `#import`, HLSL and GLSL includes, AngelScript and Inno Setup
includes, Jiyu `#load`, OpenSCAD `include` and `use`, and Fortran `INCLUDE`.

## Lua

Lua follows a dotted `require` alias to a returned table, resolves `self`
in colon methods and recognizes common `extend` and `__index` patterns.
Given `function Element:draw(x)`, typing `element.` shows `draw(self, x)`.
Typing `element:` shows `draw(x)` and filters out ordinary fields.

[LuaLS annotations](lua.md) supply types across files, including
classes declared entirely in comments, typed fields and multiple results.
The offline [LuaJIT catalog](catalogs.md#luajit) covers the FFI,
JIT controls, profilers, bit operations and string buffers. These suggestions
carry the **LuaJIT built-ins** label.

[Loop variables](rules.md#iteration-variables) participate in
completion, navigation and rename. For example, inside a Lua
`for key, value in pairs(data) do` loop, both names are local to the body.

## PHP

In PHP, type `$` for visible variables. Inside a method this includes
parameters, earlier locals, explicit global imports and
[superglobals](https://www.php.net/manual/en/language.variables.superglobals.php).
In `foreach ($rows as $index => &$value)`, both `$index` and `$value`
support completion and Go to Definition. Instance methods also offer
`$this`. Use `Form::$` for static properties. Typing `date` keeps the
`date()` function available even when a variable named `$date` exists.

PHP keeps project classes available without explicit imports. Namespaces,
aliases, grouped imports, traits and base classes narrow member lookups.
Inside `namespace Site`, type `\Si` to complete `\Site` at the root.
A bare `Si` can still offer a child namespace or an imported alias.
Use `Form::` or `\Site\Form::` for static members and `$form->` or
`$form?->` for instance members.

For `$Form::`, SLP needs a type for the variable. Its name alone
does not establish a connection to the `Form` class.
Inherited methods can return `self` or a late-bound `static`.
Quoted queries can receive [SQL completion](embedding.md#query-strings)
without adding tables or indexes to the Symbols panel.

## JavaScript, TypeScript and Python

JavaScript and TypeScript track named, default and renamed exports.
Python recognizes a literal, single-line `__all__` list. Simple return
expressions can provide a type when the author omitted an annotation.

## Meson and named arguments

Meson completes compiler, dependency, target and imported module methods.
A multiline `lib = dependency(...)` gives `lib.` methods such as
`found()`, `version()` and `get_variable()`.
In `get_option('…')`, complete an option from the project or jump to its
declaration in `meson.options` or `meson_options.txt`.

Meson offers unused keyword arguments as you type. Use **Complete** inside
a call in PHP, Python, Kotlin or Swift to request named parameters.

## HTML, CSS, SCSS and Sass

CSS offers declaration values such as `center` after `text-align:`.
In an [inline style](embedding.md#inline-styles), try
`style="text-al"` for `text-align` or `style="display: inline-b"`
for `inline-block`. Each attribute has its own completion context.

In CSS, SCSS and Sass, type `:` for [pseudo-classes](embedding.md#complete-pseudo-selectors)
such as `:hover` or `::` for pseudo-elements such as `::before`. Accepting
a function such as `:has()` places the caret inside the parentheses.

The Symbols panel shows one row per rule. Selectors
retain element names, combinators and pseudo-classes. Expand an `@media`
block to see its rules.

Type `.` for classes or `#` for IDs, including
in compound selectors such as `button.primary`. Suggestions include
[names from HTML attributes](embedding.md#share-names-with-another-language)
in the current page and other project files. Type `#sidebar ` for
descendant tags, `#sidebar .` for their classes or `#sidebar #` for their
IDs. Use `#sidebar > .` to limit classes to direct children. This also
works inside `<style>` blocks in HTML and PHP.

For [attribute selectors](embedding.md#complete-attribute-selectors),
type `input[` for names or `input[type="` for matching values. A test
such as `[disabled]` narrows the following classes and attributes.
HTML offers different choices for `<input type="` and `<button type="`.

CSS and SCSS show the current shorthand argument above the caret. Try
`margin: 1rem ` to see which sides another value will affect. After
`background: url("hero.png") center / ` the suggestions narrow to sizes.
A comma starts another layer. **Signature Help** recalls the available forms.

## Embedded languages and interpolation

[Embedded language rules](embedding.md) follow the caret across
language boundaries. HTML switches to CSS in styles and JavaScript in
scripts. PHP pages start in HTML and switch to PHP inside `<?php` and
`<?=` blocks. Inno Setup switches to Pascal under `[Code]`. The Symbols
panel combines declarations from the whole document. In Markdown, Typst
and Gemtext, expand a [fenced example](embedding.md#fenced-examples)
to browse its symbols or click its row to jump to the opening fence.
Labels can select any bundled package by its folder name.

SLP keeps general symbol suggestions out of quoted text. Each
package can specify [interpolation rules](interpolation.md) for
variables, expressions and member access. For example, PHP offers known
array keys inside `"{$row['']}"`, while Meson offers variables in `f'@name@'`.

## Shell, batch, PowerShell and Tcl

[Command completion](libraries.md#command-help) shows shell usage
such as `cd [-L | -P [-e]] [-@] [directory]`. Try `cd -` in Bash,
`cd /` in batch, `Get-ChildItem -Rec` in PowerShell or `puts -no` in Tcl.
Press **Ctrl+Shift+Space** for usage. The shell catalog includes
[POSIX utilities](../languages/sh/libraries/stdlib/posix) such as `cp`.

At the start of a command, type one letter to see executables on
Pragtical’s `PATH` alongside script functions and variables. SLP reads
[installed completion files](libraries.md#installed-commands)
on demand. Try `git ch`, `git commit --`, `cmake --build build --` or
`meson s`. The available options depend on the installed files.

Inside a command substitution such as `"$(git status --short)"`, SLP
also completes command names, subcommands and flags. It gives commands
priority over similarly named variables at the start of the substitution.
Shell, batch and PowerShell also learn from project examples.
SLP never runs the command or its completion scripts while editing.
You can [import help](libraries.md#import-command-help) for a
program that only generates its options at runtime.

## RISC-V and x86 assembly

[RISC-V and x86 assembly](catalogs.md#assembly) show instruction
syntax, operand examples and the architecture or extension. Type `lw`,
`je` or `vadd.` at the start of a line or after a label. Accepting a
suggestion inserts just the mnemonic. Use **Select Language for Document**
when a file extension could belong to either architecture.

## Markup and configuration files

YAML, JSON and JSONC group keys and list items in the Symbols tree.
Select a key or a position such as `[0]` to jump to it, even when several
items share a line. YAML distinguishes repeated keys in different steps
and skips the contents of literal and folded text blocks.

The tree also groups HTML and XML elements, Markdown headings, INI and
TOML sections and configuration blocks. Static IDs and classes help
distinguish repeated HTML elements. Nginx, Caddyfile and `.htaccess`
blocks show their arguments.

### Local imports

Save the document first so SLP knows which directory to list. With
`lib/bootstrap.php` next to your PHP script, type `require_once 'li`
and accept `lib/`. The next list includes `lib/bootstrap.php`. Press
**Ctrl+Space** to reopen the list inside an existing path. SLP keeps
the closing quote, parentheses and the rest of the statement.

```php
include 'lib/bootstrap.php';
require_once(__DIR__ . '/lib/bootstrap.php');
```

All four PHP include forms support literal paths, including paths joined
to `__DIR__` or `dirname(__FILE__)`. A plain relative path starts beside
the document for completion. [PHP's runtime search](https://www.php.net/manual/en/function.include.php)
can also use `include_path` and the working directory.

Other languages use their own spellings. In JavaScript or TypeScript,
accepting `helper.js` in `import('./hel')` produces `import('./helper.js')`.
SLP adds `./` when you accept a local name without a prefix. In Lua,
`require "lib.mo` offers `lib.module` for `lib/module.lua`, while
`dofile "lib/mo` offers `lib/module.lua`. For `require "cor`, SLP also
looks for indexed modules elsewhere in the project. With
`data/core/init.lua` and `data/core/view.lua`, the list includes `core`
and `core.view`. Meson's `subdir` offers just folders. See
[import operands](rules.md#import-operands) for the rules.

### Ignore files

In `.gitignore`, press **Ctrl+Space** on an empty line or type the start
of a filename. SLP also lists entries hidden by the editor's ignore
settings. Selecting a directory adds `/` and opens its contents.

The starting directory is the one containing the ignore file, even
inside a subdirectory. Completion preserves an initial `!`, `/` or `**/`.
For example, typing `!/build/ke` can complete to `!/build/keep.txt`.
Literal glob characters in a name are escaped. SLP lists real directory
entries without evaluating the [Git ignore patterns](https://git-scm.com/docs/gitignore#_pattern_format).
In particular, Git needs the parent directory to remain visible for a
negated pattern to re-include a file.

### Markdown links

In a saved Markdown file, type `[Guide](` or `![Logo](` to browse files
beside the document. Choose a folder to see its contents. Use `../` to
move up within the open project. Reference definitions such as
`[guide]: docs/` use the same suggestions.

For a file named `Quick start.md`, accepting the suggestion produces
`[Guide](Quick%20start.md)`. Inside angle brackets, the result is
`[Guide](<Quick start.md>)`. You can also complete the filename in an
existing link and keep its fragment, query or title. The lookup only
reads local directories and skips ignored entries and symbolic links.

### EditorConfig

Open a file named `.editorconfig`. Press **Ctrl+Space** before the first
section to see `root`, then try the same shortcut inside a section.
The Symbols tree groups each section's properties under its file pattern.

Start a section with `[` to reuse an indexed section or choose a glob,
folder or file. Paths start beside the current `.editorconfig`. Choosing
`src/` leaves the caret before `]` and shows the next choices. If
`src/main.lua` exists, try `[src/*.lua]` for Lua files directly inside
`src` or `[src/**/*.lua]` to include subdirectories. Without a slash,
`[*.lua]` applies at any depth. These follow the
[EditorConfig glob rules](https://spec.editorconfig.org/#glob-expressions).

```ini
root = true

[*.{js,ts}]
indent_style = space
indent_size = 2
charset = utf-8

[*.md]
trim_trailing_whitespace = false
```

After `indent_style = `, the popup explains `space`, `tab` and `unset`.
Type `charset = utf-` to narrow the list to Unicode encodings. For
`indent_size`, `tab_width` and `spelling_language`, suggestions are examples.
You can type other widths and language codes. SLP documents the
[standard properties](https://spec.editorconfig.org/#supported-pairs).
Your editor's EditorConfig plugin determines which settings it applies.

For a tool-specific key, add a [personal interface](libraries.md#formats-without-declarations)
under `USERDIR/slp/libraries/editorconfig/<package>/`. Use `@property`
for section keys and `@value` for each suggested setting. Run
**Reload Language Definitions** to pick up the file.
