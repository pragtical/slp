# Source structure

Pragtical loads [init.lua](../init.lua). It connects the workspace,
library catalog and editor views, then registers commands, shortcuts,
menus and settings. For a command, search for its `slp:` identifier
there and follow the handler into the module that implements it.

## Follow an edit

1. [Workspace:documents](../index/workspace.lua) tracks each open document's
   path, language and change ID. `Workspace:buffer` schedules a scan and
   checks that the result still belongs to the current document version
   before publishing it.
2. [Language selection](../protocol/languages.lua) chooses a package using
   its definitions. For mixed documents, [embedding](../scanners/embedding.lua)
   gives each language a view of the source with the original byte positions.
3. [Incremental scanning](../scanners/incremental.lua) tries to reuse the
   previous scan. When the edit requires a full pass, [the scanner](../scanners/scanner.lua)
   tokenizes the document and calls the package's extraction rules. Grammar
   families in [scanners/](../scanners/) share this work across languages.
4. [Documentation parsing](../protocol/documentation.lua) attaches summaries
   and parameter help. [Semantic analysis](../analysis/semantics.lua)
   interprets rules for exports, factories and return values.
5. [Index:replace](../index/symbols.lua) updates the file's entries.
   An open buffer takes precedence over its saved copy. Closing it restores
   the saved entries. The [outline](../ui/outline.lua) builds the Symbols
   tree from the document records and keeps its own filter and sort state.

The scanner uses one-based lines and byte columns. Keep the declaration's
name position separate from its enclosing range so navigation can select
the name while the outline follows the caret through the body.

## Follow a saved file

`Workspace:start` launches the indexing worker in a separate Lua state.
[Project.scan](../index/project.lua) checks the project files and calls
the scanner for changed sources. The [database writer](../index/database.lua)
commits the results before the worker reports them. `Workspace:receive`
processes batches of file records. The [reader](../index/reader.lua)
fetches matching rows when a query needs them. See the [database guide](database.md)
for cache reuse, transactions and the distinction between saved and live data.

The [library catalog](../libraries/catalog.lua) keeps library declarations
separate from project edits. The [interface reader](../libraries/interfaces.lua)
parses stubs in language packages and personal libraries.
[Import search](../libraries/importsearch.lua) and the
[external source resolver](../libraries/external.lua) locate installed
dependencies. See [library interfaces](libraries.md) and
[installed libraries](imports.md) for the supported layouts.

## Follow a lookup

[Workspace:context](../index/workspace.lua) returns the document view and
index for the language at the caret. [Context.at](../analysis/context.lua)
builds a query using [visible locals and assignments](../analysis/locals.lua)
and [imports](../analysis/imports.lua). The [access](../analysis/access.lua)
and [construction](../analysis/construction.lua) policies determine which
members and constructors are valid.

- [Editor hints](../ui/hints.lua) use `Index:complete` for symbol suggestions.
  The [completion providers](../completion/) handle special contexts such as
  doc tags, interpolations, command options and file paths.
  [Hint layout](../ui/hintlayout.lua) wraps signatures, descriptions and
  locations to the available width while preserving token colors and the
  active parameter across line breaks.
- [Navigation](../ui/navigation.lua) handles jumps and history.
  [Counterpart matching](../navigation/counterpart.lua) pairs declarations
  with implementations and headers with sources.
- The [reference search](../navigation/references.lua) supplies matches for
  [call hierarchy](../navigation/calls.lua) and [rename](../navigation/rename.lua).
  The [hierarchy](../ui/hierarchy.lua) and [reference results](../ui/referenceview.lua)
  views handle user interaction.

## Where to start debugging

| Symptom | Start with | Check with |
| --- | --- | --- |
| A declaration is missing from the outline | The package's `rules.lua` and its scanner | [Declaration tests](../tests/declarations.lua) and [outline tests](../tests/outline.lua) |
| A suggestion appears for the wrong receiver | The query's visible bindings and access policy | [Index tests](../tests/index.lua) |
| Only the saved version fails | Writer bindings, reader decoding and file replacement | [Database tests](../tests/database.lua) |
| Editing changes the result of a full scan | The incremental restart state and changed range | [Incremental tests](../tests/incremental.lua) |
| The correct result appears but accepting it edits the wrong text | The completion provider and editor hooks | [Editor tests](../tests/editor.lua) |

Use the [isolated test profile](testing.md) to exercise editor commands
and worker scans without touching your usual project indexes.
