# Testing SLP

Use a Pragtical build with the native `db` module. On Unix, run the tests in
an isolated profile from the plugin root.

```sh
(
  set -e
  for file in *.lua scanners/*.lua languages/*/*.lua tests/*.lua tools/*.lua
  do
    luac -p "$file"
  done
  scratch=$(mktemp -d)
  export PRAGTICAL_USERDIR="$scratch/profile"
  mkdir -p "$PRAGTICAL_USERDIR/plugins" "$scratch/tests"
  ln -s "$PWD" "$PRAGTICAL_USERDIR/plugins/slp"
  cp tests/*.lua "$scratch/tests/"
  cd "$scratch"
  SDL_VIDEO_DRIVER=dummy PRAGTICAL_RENDERER=surface pragtical test tests
)
```

The generator tests use known SHA-256 digests and a Python stub fixture.
They run offline without installing language SDKs. To check a full refresh,
use the [catalog commands](catalogs.md) in a disposable checkout and compare
the generated files with the bundled versions using matching SDKs.

The integration suite opens documents and drives Pragtical commands,
completion and navigation. Library tests mock HTTP. The UI, icon outlines,
library importers and lookup code are adapted from Pragtical's MIT-licensed
Ctags plugin and run independently of it.

[`tests/references.lua`](../tests/references.lua) drives reference lookup,
call filtering and the rename preview in isolated projects. It checks
shadowing, sigils, member receivers, imports, source positions, live edits
and warm reads. For a macro with conditional definitions, start a rename
from a `defined(...)` check and from a definition. Verify that both list the
same alternatives, including nested branches in an indexed header. Check
that an unrelated file's macro stays separate. Verify individual checkboxes,
cancellation, stale files, undo in an open document and byte preservation
in closed UTF-8 and UTF-16 files.

The rename tests inject failures during temporary file creation, reopening,
writing, truncation, closing and buffer editing. They check the original
bytes, pending edits, cursor, undo and redo history, and retrying the
checked selection. A competing write during rollback must survive. Verify
that the warning names the affected file, its recovery copy contains the
original bytes and rollback continues for the other files. The SQLite
tests check occurrence retrieval and cascade deletion.

## Relative path completion

[Path tests](../tests/paths.lua) check each package's syntax, spelling
and exclusions. Add a sample for each new `file_paths` rule. Test indexed
module names with a second file outside the script's directory, a duplicate
target and an explicit relative path. [Editor tests](../tests/editor.lua)
exercise the same [directory lookup](rules.md#relative-path-completion)
through typed input. For a manual check, create `src/main.lua`,
`docs/Quick start.md`, `.editorconfig` and `README.md` in a disposable
project.

- In PHP complete `include 'src/ma` and `require_once(__DIR__ . '/src/ma')`.
  Check that the closer occurs once and surrounding text survives.
  A quoted example in a comment should stay quiet.
- Add `data/core/init.lua` and `data/core/view.lua` and complete
  `require "cor` in `src/main.lua`. Accept `core.view` and check that
  **Alt+D** opens the right file. A `dofile` with the same prefix should
  only list paths relative to the script.
- In `.gitignore` complete `!/src/ma`. Include a file with brackets in
  its name and check that accepting it escapes the brackets. Switch to
  Markdown in the same directory and confirm ignored entries stay hidden.
- Type `[sr` in `.editorconfig` and accept `src/`. The caret should stay
  inside the brackets. Accept `src/*.lua` and check for a single closing
  bracket. Try again with the closing bracket already present. Verify that
  another section's glob is available and the current partial header does
  not displace the directory.
- Type `[Guide](docs/Qu` in `README.md`. Accept the file and check for
  `[Guide](docs/Quick%20start.md)`. In the guide, complete `../src/` in a
  link. Moving up again from the project root should produce no files.
  Check that a link title, an external URL and inline code never trigger
  directory suggestions.
- Include an empty directory, an ignored directory and a symlink to
  another folder. Only the empty directory should appear. For a larger
  check, add more than 2,048 files and type a prefix specific to the last
  filename. Move the caret while the worker is reading the folder and
  verify that the popup stays closed at the new position.

## Installed imports

[Resolver tests](../tests/external.lua) exercise platform path lists, tool
output, unsafe spellings and literal imports without a custom search rule.
[Package layout tests](../tests/importsearch.lua) scan a real import for each
participating language and resolve it against a temporary directory. They
also cover project precedence, manifest size and path checks, package members,
relative imports, aliases and platform path lists. Add a fixture when you
add an import parser and update the [installed library guide](imports.md).
The [editor tests](../tests/editor.lua) create an SDK outside a temporary
project and cover project precedence, circular and unused headers, member
completion, type and include jumps, unsaved edits, cache refreshes and
pruning. Lua, Python, JavaScript and TypeScript fixtures check package entry
points and aliases. Go checks a multi-file package and a warm rebuild. Java
checks navigation from two different imports of a single class.

The package tests build local checkouts, lockfiles, trusted cache trees
and package manifests under temporary directories. They require no package
managers. For new layouts, check the import spelling through the scanner,
then resolve with no configured directories. Include rejected paths and
conflicting installed versions. The archive fixtures exercise a compressed
Maven source JAR, a modular JDK source archive, invalid input and a CRC
mismatch. The editor test checks that opening a member produces a clean
buffer, with no filename that could overwrite the archive.

The editor checks that an ignored `node_modules` tree
contributes only imported files and that indexed Composer and Cargo files
keep their project identity. Tests for bundled documentation disable
installed search so that local SDK versions cannot affect their assertions.

To check SDK precedence, put a `runtime.vh` under a temporary V search root
with `module runtime` and `pub fn nr_jobs(installed string) int`. In a
separate project, import `runtime` and complete `runtime.nr_`. Check for
the installed signature and the bundled `nr_cpus`. Reopen the project to
check cache reuse, then remove the temporary interface and rebuild. The
original `nr_jobs()` should reappear if no other V SDK supplies it.

To exercise a real SDK, open a disposable C++ project containing
`#include <wx/app.h>` and `void check(wxAppBase *app) { app-> }`.
Wait for indexing. Check **Alt+D** on the include and on `wxAppBase`.
Complete after `->` and look for `OnInit` and `OnExit`. Reopen the project
to check the installed library cache count. Repeat with a trusted compiler
configured and with an unavailable path. The latter should warn once and
keep the directory fallback working. See [search settings](imports.md#choosing-a-directory).
With wxWidgets and the C++ headers installed, also include both
`<wx/vector.h>` and `<vector>` in the same file. Check that **Alt+D**
opens the named header in each case. With libstdc++, verify that the
standard header wins over an internal `debug/vector` with the same basename.

## Navigation and documentation tabs

For a two-file check, open `engine.h` and `engine.c` in the same project.
Run it once with a new profile and again with the saved database.

```c
// engine.h
/// Converts seconds to milliseconds.
/// @param seconds Duration in seconds.
/// @return The duration in milliseconds.
int convert(int seconds);
```

```c
// engine.c
#include "engine.h"
static int factor(void) { return 1000; }
int convert(int amount) { return amount * factor(); }
int total(void) { return convert(1) + convert(2); }
```

1. On the prototype, press **Alt+Shift+A**. Verify the fenced declaration,
   the full parameter description and the return information. Go back to
   the prototype and repeat the command. It should reuse the same tab.
2. Press **Ctrl+Alt+D** on the prototype. The caret should land on the
   definition of `convert` even though the parameter has a different name.
   Toggle back. Check **Ctrl+Alt+H** away from any identifier.
3. Press **Alt+Shift+C** on `convert`. Expect one caller, `total`, and
   one callee, `factor`. Expand `total` and select each site. Their lines
   match and their columns differ. Try a recursive call and verify that
   the tree stops expanding that path.
4. Press **Alt+S** and type `fac` directly into the focused filter. Press
   **Down** and check that the editor highlights `factor` while the filter
   keeps focus. **Escape** should restore the original selections and scroll
   position. Repeat and press **Enter** to keep the jump. **Go Back** should
   return directly to the original position. Click the status bar's tag icon
   to reopen the tree. Choose **Function** in the kind dropdown, then press
   **Escape** to dismiss it. Switch to the header and back. Only the source file
   should retain those filters. Enable **Show Symbols in Right Panel** and
   check that the icon disappears and **Alt+S** focuses the docked filter.
   Test name order, fuzzy order, collapse, scrolling and hiding the panel.
5. Add a second body behind a different conditional directive. Save,
   wait for indexing and toggle from the header. Check that the picker
   distinguishes both locations. Move the caret during a cold lookup
   to check cancellation.

For C++, declare two private overloads of `draw`, a constructor and a
destructor in a header. Add a derived class and define each member in
a source file. On each qualified name, press **Alt+D** to check the exact
header location, then **Alt+Shift+D** to return to the same body. Repeat
after editing an unsaved signature. For a nonstatic overload, verify that
`Panel::draw(1)` in an unrelated free function stays unresolved.

For C#, give two interfaces the same method signature and implement both
explicitly in one class. Check navigation in both directions for each
interface and verify that only interface receivers offer the method.

The automated cases in [editor.lua](../tests/editor.lua) also exercise
qualified overloads and differently named headers and sources.
[references.lua](../tests/references.lua) checks call ownership, aliases,
live edits and shadowing against SQLite.

## Language and library coverage

`tests/packages.lua` discovers bundled packages, validates their metadata,
indexes the bundled interfaces in SQLite and looks up a representative completion.
It runs each private tokenizer and tests representative declarations
from the shared scanner families. `tests/declarations.lua` checks the source
position, completion and definition of a declaration in each bundled package.
It runs each case with the declaration in an open buffer and again in SQLite.
It uses a second source fragment to test receiver-specific member lists where
applicable. Add a case keyed by folder name for each new package.

For a grammar using `fold`, add a declaration to the `folded` table in
`tests/packages.lua`. Use `@` for the identifier. The test changes the
keyword capitalization and verifies the identifier, kind and column.
Case-sensitive brace grammars also check that `Class` remains an identifier.

[Embedding tests](../tests/embedding.lua) compare editor and worker
projections at language boundaries and check package labels. The editor
suite exercises mixed outlines, guest signature help, acceptance,
navigation, saved and unsaved region removal and warm project lookups.
They also compare SQL assistance inside a PHP string with the document
outline. Only an explicit SQL block should contribute SQL declarations.
For inline CSS, the tests open HTML and PHP templates, accept hyphenated
names and values, and verify the surrounding quotes and attributes.
Try `style="text-al"` next to another element with `style="margin:0"`
to check that completion stays within the current attribute.
With a fresh profile, press **Ctrl+Space** immediately after `display:`
in a style attribute. Check that CSS values appear when the library loads.
Repeat with a fresh profile and move the caret outside the attribute
before loading finishes. The pending popup should stay closed.

The receiver tests in `tests/namespaces.lua` use the same spelling for
a class, import and variable to check that a sigil selects the right
binding, including before assignment and through aliases.
In a PHP static method, type `$` and then request completion manually.
Check that both lists include parameters, earlier locals, explicit global
imports and superglobals. Exclude later writes, unrelated files, methods
and `$this`. Repeat in an instance method to check `$this`. Try `Form::$`
for static properties and accept a variable in the middle of a word to
check the prefix and suffix. The editor tests also cover Perl's three
sigils and variable completion in PowerShell, Sass, shell scripts and Tcl.
Declare `$date` in another PHP file and as a parameter in the current file.
Check that typing `da` through `date` keeps the function's parameter help.
Try **Alt+D** on both `date()` and `$date` to verify distinct destinations.
Add a function named `date` in another namespace. Check that it becomes
available through a qualified name, an explicit import and an import alias.

`tests/loops.lua` exercises [iteration targets](rules.md#iteration-variables),
including key/value pairs, destructuring, explicit element types and the
end of a local's scope. In the editor, type `$fie` in a PHP
`foreach ($fieldsets as $fieldset)` loop. Check both spellings, accept
`$fieldset` and use **Alt+D** to select the target in the loop header.
Repeat for each name in `$index => &$value`. The rename tests in
`tests/references.lua` cover repeated PHP writes and a Lua variable
shadowing the collection it iterates over.

`tests/doccomments.lua` checks parameter completion in each package that
declares `doc_comments`, and checks the example in every tag description.
The editor tests type a Lua tag, parameter and type in succession and
replace a PHPDoc variable in the middle of a line. For a manual check,
rename a function argument without saving, then type `---@param ` on the
line above a Lua function. Check that the new spelling appears and that
documenting it removes it from the next parameter list.

Open this file and expand **Testing SLP** in the Symbols panel. The
**Shell script** row should contain `scratch`, `PRAGTICAL_USERDIR` and
`SDL_VIDEO_DRIVER`. The **YAML** and **JSON** rows should contain the
structured examples below. Click each parent to jump to the opening fence
and each child to jump to its declaration. The inline `<style>` example
should leave the following prose in Markdown.

The namespace tests in `tests/declarations.lua` cover the configured
namespace separators and package declarations. Each runs against a live
file and a SQLite reader. Add a source example to `packages` when a
grammar can declare its own container. Packages that only consume
qualified symbols use a common set of namespace, class and method
records. The tests check both complete and filtered lists, exclusion of
members from the enclosing scope, and the definition target.

Add a `bare_namespaces` or `imported_packages` fixture when configuring
unqualified namespace completion. Check empty, partial and exact names
both in the editor buffer and on disk. Include an unrelated parent with
the same short name. In PHP, type `Sit` inside `namespace Site;` and
check that SLP only offers the root namespace after a leading `\` or
in an import. A real `Site\Site` child, `Site` class or `Site` alias
must remain available under its own name.

The operator tests in the same file enumerate both operator lists in
every package, including overlapping spellings. They exercise a common
fixture with a namespace, type, typed local and unrelated global in both
storage modes. When adding an operator with a restricted receiver, add its
expected behavior to the corresponding test table. Add source cases to
`tests/namespaces.lua` for aliases, conflicting names and language-specific
exceptions. Use `tests/editor.lua` to check the actual completion popup.

`tests/rules.lua` exercises signatures, comments, locals and token positions.
`tests/interpolation.lua` checks literal and interpolated examples for every
participating package, including escaped markers and binding visibility.
`tests/namespaces.lua` checks duplicate
class names, imports, receiver shadowing, inheritance and overrides against
the same queries used by navigation. `tests/editor.lua` tests actual typed
input, completion acceptance, navigation and persistence. Network tests
use fixtures and leave the editor profile untouched outside the scratch
directory. Use `pragtical.com test tests` with a disposable profile on Windows.

`tests/database.lua` uses Pragtical's native SQLite connections. It checks
readers during a write, rollback, cascading deletes, language isolation,
prefix escaping and lazy lookup in a file with 17,000 symbols. The editor
tests check reuse, saves, unsaved changes and temporary indexing. To inspect
committed data, see [the database queries](database.md#inspection).

Use an isolated `PRAGTICAL_USERDIR` when checking the deletion commands.
Open two project roots with the same folder name in different directories.
Run **Index Status** in each and verify that the two filenames differ under
`USERDIR/storage/slp/symbols/`. Check both project directories for
unexpected files. Cancel each confirmation with Escape. Delete the active
project's database during a rebuild, confirm that the other root still
resolves symbols, then reopen the project. Delete all databases and check
that downloaded tags, personal definitions and unrelated files survive.

The **Get Tags** tests supply DevDocs and Geany responses through the
editor's HTTP callbacks. Check that the picker lists sources for the active
language, a failed catalog still allows choices from another source, and
cancelling downloads no tag data. Updating must retain the chosen version.

To check typing performance, make a disposable copy of a large project,
including hidden files, dependencies and editor indexes. Verify the copy
before opening it with the isolated profile. Use `core.root_view:on_text_input`
once per character and time each call with `system.get_time()`. Yield between
characters. Compare the median, 95th percentile and maximum elapsed time
during a cached startup, during **Rebuild Index** and once the index is ready.
Record the language, file count and cache hits. Include common prefixes,
empty member lists after an operator, constructor calls and a name declared
in many files. Check the active language and the actual popup suggestions
as you type. These timings measure synchronous input handling. Measure
frame times separately when investigating rendering.

For a large single file, open a disposable copy of the SQLite amalgamation
with **Show Symbols in Right Panel** enabled. Compare a cold start and a
second open in the same profile. Record when the worker publishes the
file, when its live scan finishes and when the tree appears. With the
dummy display, call
`slp.outline:refresh()` at regular intervals while yielding to the editor.
Time the refreshes separately from opening the document. Check that the
panel stays responsive while the saved symbols are available and the live
scan is still running. Type `sqlite3_open` on a blank line and verify
completion both during that interval and once the tree is ready. Switch
documents during tree construction and check that only the active
document's symbols appear.

For [incremental updates](database.md#incremental-buffer-updates), use a
blank line inside a function far down the file. Type `sqlite3_open` one
character at a time and check that the popup includes it as soon as the
minimum prefix is reached. Time the last keystroke through the next live
file change ID and outline refresh. Record the configured update delay.
Insert and remove a local declaration, check the next function's jump
target and tooltip, then rename the current function. Start an unterminated
block comment and confirm later declarations disappear. Undo the edit.
Close the scratch buffer without saving before timing a warm reopen.
The [incremental tests](../tests/incremental.lua) compare the resulting
records and token rows with a fresh scan across several brace grammars.

Also try inserting `int testing_function(int args);` between a closed
macro guard and the next conditional block. In document order, check that
the new prototype appears at the correct position, then rename and remove
it. Confirm the following row still jumps to the right line. Use separate
timed and profiled runs. With LuaJIT, start `require("jit.p").start("F5rm0i1", output)`
before the edit and call `require("jit.p").stop()` after the live change ID
and the tree both catch up. Compare the scanner and outline stacks. Use
one profiling interval per editor process. If the isolated profile cannot
find `jit.p`, add the module directory for the matching LuaJIT installation
to `package.path` in the profiling script only.

For manual checks, open a small directory with two files in the same
language and a second module declaring a duplicate name. Compare an empty
cache with reopening the project. Use **Index Status** to see cache hits
and **Rebuild Index** to force parsing. Verify that a local shadow changes
both completion and the jump target. Check signature help after typing a
comma, then try undo, save, close and a project switch. Inspect the popup
with and without Autocomplete's information column.

To check duplicate declarations, put a global `str_replace` declaration
in a project `.phpstub` file. In another file, type `str_`, `str_repl`
and the exact name. Check for a single completion row with the built-in
signature followed by the project stub. Compare argument help, symbol
information and the Markdown tab. **Alt+D** should still open the stub.
Repeat with a namespaced function and a local binding to check shadowing.

Check a PHP method such as `Demo\UI\View::addStyle` in symbol information,
its documentation tab and project search. Search before and after opening
the declaring file to compare SQLite results with live results. Call a
two-argument instance method through `?->` and confirm that the underline
starts at the second parameter after the comma. For C++, check that both
`object.draw()` and `pointer->draw()` identify the same `ui::View::draw`.

For PHP, declare `Class LogBook` under `namespace Example;` with a public
static method and a constant. In another file, type `Example\` and check
that the class appears alongside any namespace-level functions. Its method
and constant should appear only after `Example\LogBook::`. Repeat after
reopening the project. Use **Rebuild Index** once when testing against
symbols saved before a scanner fix.

For each package with a construction policy, add a declaration and an
incomplete call to the table in `tests/declarations.lua`. Compare live
and persisted results with an empty, partial and exact spelling.
In PHP, put `Payment` in both `Example\Module\Orders` and
`Example\Module\Billing`. Inside `Example`, try `new Modu`,
`new \Example\Modu` and `new Payment`. Verify that the first two offer
the namespace and that the last lets you pick either qualified class.
Accept the name, type `(` and check the parameter description, then
type a comma. Repeat with an imported alias and a duplicate name in
another namespace. Check a direct C++ initialization and an overloaded
standard library constructor.

For a Meson test, declare a feature option in `meson.options`. Complete
its name in `get_option('…')` from `meson.build`, jump to the declaration
and check `enabled()` on the result. Type `executable('demo', 'main.c', `
and verify that `dependencies: ` is offered. Supply `install: true, `
and verify that the same keyword disappears. Repeat on a warm cache.

Assign a multiline `dependency(...)` to `lib` and type `lib.` to check that
`found`, `version` and `get_variable` appear automatically. Assign a compiler
to `lib` in an alternate branch. Check for `has_header` only in the compiler
branch and for both sets of methods after `endif`. Change the assignment
again and test immediately, before the next workspace update. Repeat in
an indentation-based language and check that an alias retains the type
visible at its assignment.

For C and C++, put `typedef struct { int count; } State;` in a project
header. Include it through a second header and complete `app->` inside
`void tick(State *app)`. Check that `count` appears, that a different
record's fields stay hidden, and that Go to Definition selects the field.
Test `State value;` with `value.` as well. Repeat with a second, unrelated
header defining a different `State`. Check the relative path inserted in
an unfinished include and run the same checks after restarting the editor.

With `src/main.c` and `deps/include/Kit/item.h`, type `#include <Kit/`.
Check that only header paths appear. Accept `Kit/item.h`, verify that the
closing `>` appears once, then press **Alt+D**. Repeat inside quotes with
an existing delimiter and a trailing comment. Try an unknown directory
and check that keywords stay hidden. Remove the header, rebuild, and verify
that the suggestion disappears. Also try a personal interface such as
`USERDIR/slp/libraries/c/example/Kit/item.h` with the project header absent.

Put `typedef struct Node Node;` in a shared header, then put
`struct Node { int id; };` in a second header. Press **Alt+D** on each
`Node` in the typedef. Both jumps should land on the name next to the body.
Use **Alt+Backspace** to verify that each jump returns to the exact column.
Move the body to a C source file and repeat with the public header open as
C++. Check the results with a fresh index and after reopening the project.

Add a prototype to a shared header and its function body to a separate C
file. Open the header as C++ and press **Alt+Shift+D** on the prototype
while indexing. Check the destination, then press **Alt+Backspace**.
Repeat with two bodies in different files and check the picker. Moving
the caret while the request is pending should cancel the jump.

`tests/outline.lua` checks parent relationships, ranges and jump columns for
data files, markup, headings, selectors and configuration blocks. The
editor tests also check navigation and SQLite reuse with JSON and YAML.

For stylesheets, place `fieldset {}`, `fieldset legend {}` and
`fieldset.closed legend, fieldset.closed > div {}` on separate lines.
Check for three rows in both floating and docked layouts.
Filter for `closed`, click the result and verify that the
caret jumps to the start of the third rule. Nest the rule under
`@media screen` and repeat. Verify that the project still finds both
occurrences of the class at their individual columns.

Use the [attribute selector example](embedding.md#complete-attribute-selectors)
in a second HTML file. Complete `#search input[ty` and then
`#search input[type="`. Add `[disabled]` before the second test and
check that only `text` remains. Accept a value in the middle of the word
and verify both closing delimiters. Use **Go to Definition** on the value
and check the source column. Move the rule into a PHP `<style>` block,
edit a matching attribute without saving and repeat. Check a fresh
stylesheet without markup for the standard `input` type choices.

Test pseudo-selectors in CSS, SCSS, indented Sass and an embedded style
block. Complete `button:hov`, then `::befo`. Accept `.card:has` and check
that the caret lands between the parentheses. Complete `input:nth-ch(odd)`
before the opening parenthesis and check that the argument survives.
Check that `text-align:` still suggests values.

For YAML, try the following in a workflow file.

```yaml
jobs:
  build:
    config:
    - { name: gcc, cc: gcc }
    - { name: clang, cc: clang }
    steps:
      - name: Test
        run: |
          echo "result: done"
```

Expand **jobs → build → config → [1]**. Clicking `cc` should select the
key on the Clang line. The script belongs to `run` and has no child keys.
Insert an unsaved list item, then undo and reopen the project. Confirm
the branch counts and cursor positions after each change.

For JSON, open the following as a single line.

```json
{"items":[{"name":"one"},{"name":"two"}],"a.b":{"name":"three"}}
```

In the Symbols tree, expand both array positions. Each should have its
own `name` child. The key `a.b` should appear as one row. Select each
child and check that the caret lands on the corresponding key. Repeat
after changing a value and after reopening the project.

## Command completion

[Command tests](../tests/commands.lua) exercise saved help text, command
presentation and literal project observations without external tools.
[Editor tests](../tests/editor.lua) check switches, subcommands, personal
libraries, signature help and acceptance. Use a scratch profile to test
the optional [help importer](libraries.md#import-command-help).

1. Open two scripts in one project. Put `sampletool setup --prefix=dir`
   and `sampletool run --verbose` in the first file. In the second file,
   type `sampletool s`. Select `setup`, then type ` --`. Check that the
   popup offers `--prefix` without the value and omits `--verbose`.
2. Open the first script and change `setup` to `configure` without saving.
   Return to the second file and check the suggestions after the live
   scan. Discard the edit and check that `setup` returns. Restart the
   editor using the same scratch profile and check the cached result.
3. Import a saved help page with descriptions for the same tool. Reload
   language definitions and check that those descriptions take precedence.
   Import an empty page and verify that the last usable file remains intact.
4. In Bash, type `cd -` and then a second dash. Check that the popup
   filters short switches. After `cd -- `, stop offering switches. Try
   `cd /` in a batch file and `Get-ChildItem -Rec` in PowerShell.
   In a Tcl file check `puts -no`. Confirm that pressing **Ctrl+Shift+Space**
   shows invocation syntax and accepting an item preserves any following text.
5. Type `m` after `true && ` in a shell script containing a function and
   a variable beginning with `m`. Check both symbols and a matching
   executable. Repeat with duplicate executable names on the test PATH.
6. With installed completion files, compare `git commit --` and `git status --`.
   Check `--amend` only appears for the former. Check that `git add`
   describes staging files even if the script also defines `git notes add`.
   Try `cmake --build build --` and `meson setup --`.
   Move the caret during a cold lookup and verify the
   popup does not reopen there. The automated fixture uses an artificial
   executable path and completion file, so the tests need no installed CLI.
7. In an empty project, verify the description of `cp`, the standard
   `cp -R` flag and the GNU label on `cp --archive`. For a catalog update
   run the [utility inventory check](library-sources.md#command-metadata).
8. With `systemctl` on the test PATH and `SYSTEM_OS=linux` in a shell
   script, type `system` between the parentheses in `for item in $() ; do`.
   Accept `systemctl` and check that the loop stays intact. Try a switch
   and **Ctrl+Shift+Space** in `echo "$(cp )"`. Check that arithmetic
   expansion and single-quoted text do not offer executable names.
