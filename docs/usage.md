# Using SLP in Pragtical

[Install SLP](../README.md#install), then open a project and a source file.
Try **Ctrl+Space** after a member operator to see completions. Put the
caret on a name and press **Alt+D** to jump to its definition, then
**Alt+Backspace** to return. See [language examples](examples.md) for
completion and navigation in specific languages.

## Link a Linux checkout

For the default Linux profile, run these commands from the plugin root
if you don't already have an `slp` plugin directory or link.

```sh
plugins="${XDG_CONFIG_HOME:-$HOME/.config}/pragtical/plugins"
mkdir -p "$plugins"
ln -s "$PWD" "$plugins/slp"
```

Restart Pragtical after changing plugin code. For changes to personal
definitions or library stubs, run **Reload Language Definitions**.

## Shortcuts

Open **Tools → Scriptable Language Protocol** or use the command palette
for the full command list.
Keep Pragtical's Autocomplete plugin enabled for **Complete**.

| Action | Default shortcut |
| --- | --- |
| Complete, including after a member operator | Ctrl+Space |
| Go to Definition | Alt+D or Alt+Shift+Left Click |
| Go to Implementation or Derived Type | Alt+Shift+D |
| Toggle Declaration / Implementation | Ctrl+Alt+D |
| Switch Header / Source | Ctrl+Alt+H |
| Go Back | Alt+Backspace |
| Symbol Information | Alt+A |
| Symbol Information in Tab | Alt+Shift+A |
| Signature Help | Ctrl+Shift+Space |
| Document Symbols | Alt+S |
| Find Workspace Symbol | Alt+Shift+S |
| Toggle Symbols Tree | Alt+Shift+Backslash |
| Focus Symbols Tree | Ctrl+Alt+Shift+Backslash |
| Find References | Alt+F |
| Call Hierarchy | Alt+Shift+C |
| Preview Rename | Alt+R |

The menu also offers **Go to Type Definition**, **Document Calls** and
**Find Calls**. Use **Select Language for Document** to override detection
for an untitled file or an ambiguous extension. A header can participate
in both C and C++ project scans.

## Symbols panel

Press **Alt+S** or click the tag icon in the status bar to open the
current document's floating Symbols tree. The first time you open it,
the tree starts at the top regardless of the caret position. Hover over
the icon to see the current shortcut for **Document Symbols**.

The text filter at the bottom has focus when the tree opens. Type to
search, then use **Up** and **Down** to cycle through matches without
leaving the filter. Each step scrolls the editor to the symbol and
highlights its name. The arrow keys also preview symbols when the tree
rows have focus. Press **Enter** or click a symbol to keep the jump.
**Go Back** returns to where you started, skipping the previews. Use
**All kinds** to limit results to one kind. Parents stay visible for
context, and the arrow keys skip them unless they also match.
**Tab** and **Shift+Tab** cycle through the tree and filters. Press
**Escape** or click outside to dismiss the floating view. Canceling
a preview restores your selections and scroll position.

To keep the tree on the right, enable **Show Symbols in Right Panel**
under **Settings → Plugins → Scriptable Language Protocol**. This hides
the status icon. The panel follows the caret as you edit.
**Alt+S** opens the panel if needed and focuses its
filter. Jumping to a symbol or pressing **Escape** leaves the panel open.

Each open document remembers its filters and collapsed branches.
Reopening the same layout also restores the selection and scroll
position. **Symbol Order** applies to both layouts. Choose
**Document** for source order, **Name** for alphabetical order or **Fuzzy**
to rank branches by their best match while filtering.

The tree includes file-level locals such as Lua imports. Locals inside
functions and blocks remain available for completion in their scope.

## Completion and signature help

To resolve `factory.make().display()`, SLP can follow a module alias, the
return type of `make`, imports in the factory file and an inherited method.
Completion, hover, signature help and jumps all use the scope at the caret,
receiver types, access modifiers, imports and proximity to rank candidates.

[Constructor completion](rules.md#constructor-completion-and-signature-help)
starts after `new ` in languages such as PHP, JavaScript and C++. Choose
a type or continue through a namespace. For example, inside PHP namespace
`Example`, type `new Module\` to see its children. When a short name is
ambiguous, the popup can offer the fully qualified paths. Opening the
argument list shows the available constructor signatures and highlights
the current parameter. Languages with other conventions can use the same
hints for calls such as Python's `Widget(...)` or Ruby's `Widget.new(...)`.

For variables with multiple recorded assignments, SLP uses the
value visible at the caret. In Meson, Python, Starlark and GDScript, it
also tracks conditional assignments. After an `if` with several possible
outcomes, completion combines the methods of the known result types.
**Go to Definition** lets you choose among the possible assignments.
An unconditional reassignment replaces those choices.

## Symbol documentation

Hover over a name or press **Alt+A** to inspect its signature, return type
and description. The popup lists documented parameters in declaration
order, followed by the return description. While typing a call, signature
help focuses on the current argument.

SLP uses the editor's syntax colors for code in the popup when available.
For example, inspecting Lua's `type` shows the same names offered in
[comparisons](lua.md#completing-comparisons).

Popups wrap long signatures and descriptions when the window is narrow.
Use the mouse wheel over a tall popup to scroll its contents. Parameter
help scrolls to the active argument as you type.

Use **Alt+Shift+A** to keep the full Markdown help in a tab. The tab includes available
overloads, parameter help, examples, imports and source locations.
Invoking the command again on the same declaration refreshes its tab.
These tabs last until closed or until Pragtical exits.

Autocomplete displays declarations and imports in Markdown code blocks
with syntax highlighting when the editor has a matching syntax. Source
comments supply descriptions and parameter help. See
[language rules](rules.md#documentation) for details.

Hover ignores comment prose. Packages can opt into type lookups inside
[documentation annotations](rules.md#symbols-in-comments).

When a project stub also declares a library symbol, completion shows one
entry with the library documentation first and the project declaration
below it. For example, `str_replace` keeps its PHP parameter help when a
dependency ships its own stub. Signature help and symbol information also
show the library first. **Alt+D** still takes you to the project source.

Hover, signature help, documentation tabs and symbol search use the
language's [qualified names](rules.md#qualified-symbol-labels).
For example, search for `Demo\UI\View::addStyle` in PHP or
`ui::View::draw` in C++.

When documenting a declaration, type a tag marker such as `---@` in Lua
to see tags with usage examples. Above `local function split_lines(text)`,
typing `---@param te` suggests `text`. SLP reads the current buffer and
skips parameters already documented in the same comment. Other packages
use their own [documentation syntax](rules.md#documentation-completion),
including PHPDoc, JSDoc, Doxygen and C# XML comments.

## Switch between declarations and implementations

Press **Ctrl+Alt+D** on a prototype to open its implementation, or on
the implementation to return to the prototype. On a use, SLP prefers a
matching declaration when available. The toggle waits for compatible
indexes and offers a picker for multiple matches, including alternative
platform implementations. Paths, lines and available conditional directives
help distinguish the choices. SLP does not evaluate the build configuration.

In C++, press **Alt+D** on `draw` in a definition such as
`void ui::Panel::draw(int x) { … }` to open its declaration in the header.
Press **Alt+Shift+D** there to return to the implementation. SLP checks
the owning class and parameter types to distinguish overloads, including
private methods. `Panel()` and `~Panel()` have separate jump targets.

In C, C++ and Objective-C, SLP pairs a prototype such as
`void (create)(int n);` with `void create(int count) { … }`. The names of
the parameters can differ. A file-local `static` function in a separate
source file stays out of the list of implementations.

Press **Ctrl+Alt+H** anywhere in a paired file to switch between a header
and source. SLP looks for matching filenames and declarations, and uses
includes to rank candidates. It keeps the caret position in an already
open destination. **Ctrl+Alt+D** also tries file switching away from
recognized symbols. Packages opt in through their [pairing rules](rules.md#declaration-and-file-pairing).

Press **Alt+D** on either name in `typedef struct Node Node;` to open
the struct body. SLP also checks C and C++ sources for a definition
when the header is shared. If the type is opaque and no body is available,
the jump goes to its declaration.

To follow a prototype such as `int myfun();` to its body, put the caret
on the name and press **Alt+Shift+D**. This also works from a call.
While indexing, SLP checks the declaration's directory first.
Slower jumps show **Finding implementation…** until the lookup finishes
or you move the caret.
When several bodies match, choose one from the list. **Alt+Backspace**
returns to the original position.

## Find references and rename

Place the caret on an identifier in code. **Alt+F** shows its declarations
and resolved uses. Select a result to open that source location.
**Find Calls** limits results to recorded calls to the selected symbol.
**Find Workspace Symbol** searches declarations by name across the active
index.

**Alt+R** asks for a new identifier. Keep any sigil outside the name, for
example enter `value` to rename a PHP parameter to `$value`. Check the
preview, deselect individual occurrences or entire files, then choose
**Apply Rename** and confirm. SLP checks the selected sources and backs up
closed files in temporary storage before writing to disk. Open documents
stay unsaved. Use **Undo** once in each open document to undo its rename.

If an edit fails, SLP rolls back the changes in reverse order. The preview
keeps your selections. You can retry after fixing a temporary error. If a
source has changed since the preview, start a new preview.

If you see **Rename rollback incomplete**, open Pragtical's log. It lists
the files that need attention and the paths of any recovery copies under
`USERDIR/storage/slp/`. Compare each copy with the current file before
restoring it, especially if another program edited the file. Delete the
copies when you finish. A crash or power loss can still interrupt a rename.

SLP follows the selected binding through its lexical scope, including
captured variables. It checks [indexed occurrences](database.md#identifier-occurrences)
against imports, namespaces and member receivers. A shadowing parameter
or an unrelated method of the same name has its own binding. A differently
named import alias can be renamed independently. Use Project Search for
plain text, comments, strings or a symbol SLP cannot resolve.

In C, C++, Objective-C, GLSL and HLSL, **Find References** and **Preview
Rename** include alternative definitions of a macro across a single
`#if` chain. SLP keeps all build configurations visible. A macro in another
file needs a matching direct or transitive include.

SLP uses exact identifier spelling and skips uncertain matches.
Check the preview for missed uses and naming conflicts. Reference search
and rename also work with Pragtical's Project Search plugin disabled.

## Call hierarchy

Place the caret on a project function, method or resolved call and press
**Alt+Shift+C**. The **Calls** tab shows who calls it and what it calls.
Each row gives the location and number of calls. Expand the row to see
each call site with its line, byte column and source text. Select the
function to open its declaration or select a call site to jump to that use.

Expand the next **Incoming calls** or **Outgoing calls** branch to trace
another level. SLP stops at recursive edges. Calls outside a recognized
function appear under **Top level**. Open a new hierarchy after editing
to refresh the results.

SLP checks [indexed call sites](database.md#call-hierarchy) against
the caller's scope, imports and receiver. Results depend on which calls
and body ranges the language scanner records. Ambiguous targets, indirect
calls and library-only declarations can be absent.

## Indexing

SLP reads project files and library stubs as text and never executes them.
It scans the active buffer first. A worker indexes matching files in
each project root as you open languages. Open documents reflect unsaved
edits. Saving updates the affected file. For large files, the shared
brace scanner can [reparse individual declarations](database.md#incremental-buffer-updates).

SLP keeps one [SQLite database per project root](database.md) under
`USERDIR/storage/slp/symbols/` and reuses unchanged files. Turn off
**Save project index** to use temporary databases for the session.

- **Index Status** shows the project path, database location and cache hits.
- **Rebuild Index** rescans the active language across open roots. Use it
  after changing SDKs, ignore patterns or scanner rules. After an update
  that changes indexed records, rebuild each previously indexed language.
- [Delete symbol databases](database.md#delete-symbol-databases) explains
  how to clear one project or all saved indexes. Both commands ask for
  confirmation. Reopen the project or run **Rebuild Index** to resume.

## Settings

Use **Settings → Plugins → Scriptable Language Protocol** or set options
in your user configuration. These are the defaults. The update delay is
in seconds.

```lua
local config = require "core.config"
config.plugins.slp.project_index = true
config.plugins.slp.external_imports = true
config.plugins.slp.show_symbols = false -- true docks the tree on the right
config.plugins.slp.symbols_order = "document" -- "document", "name" or "fuzzy"
config.plugins.slp.update_delay = 0.12
config.plugins.slp.autocomplete = true
config.plugins.slp.signature_help = true
config.plugins.slp.mouse_hover = true
```

## Libraries and tags

The indexing worker reads bundled [library interfaces](libraries.md) on
first use and reuses them across projects. To add your own stubs, put
them in `USERDIR/slp/libraries/<package>/<library>/` and run **Reload
Language Definitions**. To change keywords or file associations, use
[Edit Language Definitions](definitions.md#edit-personal-definitions).

SLP also follows imports into [installed libraries](imports.md), including
[local dependencies](imports.md#project-dependencies) and
[source archives](imports.md#source-archives). You can configure
[search directories](imports.md#choosing-a-directory) or
[optional tools](imports.md#optional-tools).

Bundled libraries work offline. To add extra names and signatures, open a
source file and run **SLP: Get Tags** from the command palette or
choose **Tools → Scriptable Language Protocol → Get Tags**. The picker
lists matching DevDocs versions, Geany tag files and any sources configured
for the active language.
The command fetches catalog metadata. Choose a source to download it, or
cancel to leave your installations unchanged.

**Update Language Tags** refreshes only the sources you installed for the
active language, keeping the versions you selected. **Remove Library**
removes a downloaded tag file. Downloads live under
`USERDIR/storage/slp/<language>/` and supply no project jump targets.
The status bar shows progress only during a request.

You can also specify local files or add HTTPS tag sources to the picker.

```lua
local config = require "core.config"
config.plugins.slp.libraries = { Lua = { "/path/to/api.tags" } }
config.plugins.slp.registry = {
  Lua = {
    { id = "example", name = "Example API", url = "https://example.org/api.lua.tags" }
  }
}
```

## Limits

SLP approximates language semantics. Dynamic dispatch, overloads, generics,
macro expansion, embedded languages and incomplete source can produce
missing or ambiguous results. Value suggestions cover known keywords and
common functions. SLP does not validate arbitrary expressions, provide
compiler diagnostics, check types or format code.
