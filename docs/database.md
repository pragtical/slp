# Project symbol database

Each project root has one SQLite database in
`USERDIR/storage/slp/symbols/`. All languages in that root share
the file. On Linux the default directory is
`~/.config/pragtical/storage/slp/symbols/`. Portable installations
and other profiles use Pragtical's own `USERDIR`. Indexing works with
read-only source directories.

A filename such as `demo-<hash>.db` combines a sanitized folder name with
the first 32 hexadecimal digits of SHA-256 over the normalized absolute
project path. Two checkouts named `demo` have different databases. The
`project` table stores the complete path for verification. Moving a
checkout gives it a new database. **Index Status** shows the current path
and database filename.

SLP uses Pragtical's native `db` module in both the editor and
the scanner thread. SQLite manages the `-wal` and `-shm` files alongside
the database.

## Indexing and edits

Opening the first document in a language starts its worker scan. The worker
checks the project directory against the saved list of files for that
language. It compares each file's size, modification time and scanner
revision. **Loading index** means that this check is in progress. **Parsing
files** means that the worker has source to scan.

Library declarations arrive in batches. If a member lookup has no
matches while the first batches are arriving, SLP waits up to two
seconds and retries once when the library scan finishes. Moving the
caret, editing the document or switching tabs cancels that request.
Project indexing can continue while you use the library results.

The worker honors Pragtical's ignore rules and file size limit. It skips
symlinks and `.pragtical` directories. To exclude a top-level directory
of generated files, add a pattern such as `^/output/$` to Pragtical's
`config.ignore_files` and run **Rebuild Index**. This also hides the
directory from other editor features.

**Rebuild Index** clears in-memory sessions and forces a fresh parse of the
active language across open project roots, including its library interfaces.
It reuses the SQLite tables and leaves other languages' rows in place until
those languages are requested again. The status bar shows the requested
language and phase. During parsing, the counter shows files processed out
of those queued for the current library or project root. The completion
message reports totals across project roots. If a large file has just
opened, SLP first resolves the language at the requested position in
short passes. Switching tabs keeps the request. Editing or closing that
document while detection is pending cancels it. If a rebuild fails, the log
includes the error and **Index Status** displays it again.

The worker writes changes in transactions and sends the editor the paths,
IDs and symbol counts of committed files. It removes stale files from the
scanned language. Saving a document updates its project record and refreshes
the set of reachable [installed files](#installed-library-records). A failed
or cancelled transaction rolls back. Previously committed batches remain
usable.

For [embedded languages](embedding.md), each project-visible language
can have a row for the same relative path. The worker stores names
[contributed by the host](embedding.md#share-names-with-another-language)
in the target language with `extra.contributed` set. A file with neither
a region nor contributed names for that language gets a cached stamp
with an `absent:` prefix. The editor excludes that entry from lookups.
A later save or rebuild checks the file again.

The editor opens read-only connections and uses the verified paths from
the worker. When applying a batch, it checks elapsed time every 16 files
and yields after roughly two milliseconds. A save updates the counts and
visibility for changed paths without walking the entire project again.

Completion, navigation and search query SQLite as needed. The worker
creates indexes for spelling, owner, kind and namespace. The reader narrows
queries to the range of published file IDs, then checks visibility for
each file. Different languages can have overlapping ID ranges. Namespace
completion needs one visible declaration per qualified name, while a
definition lookup can still find every declaration.

Automatic completion samples up to 144 rows per general prefix query.
Explicit completion requests up to 512. For languages with
[separate variable names](rules.md#sigiled-receivers), a bare prefix
excludes variable declarations before the row limit. If the first page fills,
SLP queries imported files separately. Languages that search the current
namespace also check its members using the owner and name index. This keeps repeated
names elsewhere from hiding a child namespace. For large automatic lists,
the popup loads parameter help for the highlighted suggestion on demand.

Open buffers take precedence over their saved rows. Closing a buffer
restores the disk entry. Unsaved edits never enter the database. Lua still
holds file metadata, live buffers, a bounded lookup cache and current query
results. The scanner needs enough memory to parse an individual file.

The project worker and live buffer scan can finish at different times.
The Symbols panel can show a small saved outline immediately. If the
declarations exceed the reader's cache limit, the panel waits for the
live scan, which also includes private names and embedded code. It builds
the tree across editor updates and formats tooltips on hover. For buffers
over 16,384 lines the scanner retains the lexer state at each line so it
can recognize multiline comments and strings without keeping every token
in memory.

If **Save project index** is off, SLP uses temporary SQLite files
under Pragtical's user directory. If a database cannot be opened for writing,
the worker reports a warning and tries temporary storage.

## Incremental buffer updates

For documents over 1,024 lines, the live scanner can keep a snapshot of
line references and safe restart positions. It compares the current text
with the last published snapshot, so a burst of typing, undo or multiple
selections can be handled in one pass. Completion can reuse the embedded
language map before the edit, leaving room for the scanner's 128-line
lookahead. Nearby lookups share a set of possible local bindings and still
check each binding at the exact caret position.

The shared brace scanner records boundaries between top-level declarations
and after complete, standalone preprocessor directives. A new declaration
in a blank gap can end at its own boundary, even if the next declaration
is inside a different conditional or follows a long list of imports.
SLP rescans the affected region using the original line numbers. It checks
that the new end agrees with the saved lexer state, scope and conditional
arm. Once the scan succeeds, SLP replaces the affected declarations,
references and locals and moves later positions by the line count change.
When only the body changed, the existing outline rows keep their selection,
filter and expansion. In unfiltered document order, the Symbols panel can
insert, rename or remove a single top-level row in place. It rebuilds
the tree when the edit could change grouping or affect duplicate names.

SLP uses the full buffer scan for unsupported grammars, edits involving
imports or embedded code, large regions and changes without a matching
boundary. An unterminated comment is one example. The live update runs
after the configured **Update delay**. Saving still sends the file to the
project worker for indexing.

## Installed library records

The [import resolver](rules.md#installed-library-search) queries distinct
import spellings from the current language in each project database. It
also considers completed imports in dirty buffers. A live import can cause
a library file to be cached. The worker never saves the edited buffer or
adds its unsaved import to the project's `imports` rows.

Installed files use the same database under a separate language key,
such as `C++/imports`. The path key is the normalized absolute filename
with forward slashes. For [source archives](imports.md#source-archives)
the key includes `!/` and the original member name. The stamp includes
the archive modification time, uncompressed size and member CRC. Only the
current worker supplies the offsets used to open an archive member.
On every pass the worker locates the source again
under the current search directories before consulting its stamp. A
cached path alone never authorizes a read. On a hit the worker follows
the stored import spellings without reparsing that file. It removes rows
that are no longer reachable after a successful traversal.

A separate reader publishes these files to the language's library index.
The worker records each reachable path once. It groups package members by
import spelling and republishes any additional aliases discovered during
traversal. These mappings are rebuilt on each search, including cache hits.
When a package manifest points to an indexed project file, the worker
returns its import spelling and path in `external.modules`. The project
index uses this mapping as `package_modules` without duplicating the file
under the installed library key. Ordinary project operations still apply
to the original file.

Files indexed exclusively as libraries support jumps and completion.
They contribute no project
references, local bindings, call sites or rename targets. **Rebuild Index**
forces a fresh scan for the current language, including reachable libraries.

## Identifier occurrences

The project scanner records one `occurrences` row per spelling and file.
The primary key `(name, file_id)` supports exact, case-sensitive retrieval.
The `positions` text stores comma-separated `line:column` pairs in source
order. Both coordinates start at one and columns count bytes. Deleting or
replacing a file cascades to its occurrences. Library stubs never supply
rename candidates.

The reader pages through 32 file IDs at a time and releases the query
before yielding. It only exposes paths published by the worker. Open
buffers mask their saved rows and supply current tokens directly. SLP
checks the source stamp of each closed candidate and resolves its tokens
in the context of that file. This lets unsaved changes to an import or a
declaration affect resolution without rewriting uses in other files.
A local binding only needs the current buffer.

The preview skips changed, unavailable or undecodable files on disk.
For other encodings, SLP uses Pragtical's encoding API to obtain UTF-8
byte columns. Before writing, it verifies that the original text converts
back to exactly the bytes it read and the replacement can be encoded.
Applying a rename checks the document identity and change ID or the disk
stamp and matching lines. SLP saves the selected closed files in one
temporary stream, then checks each file against its saved bytes just before
writing. Temporary space scales with the total size of those files. SLP
applies open-buffer edits last, each in its own undo group.

If an operation fails, SLP walks the edits in reverse, including the
failing edit. Before restoring a file it checks for the expected output
or a partial write. A conflict leaves the external edit intact and SLP
tries to [save a recovery copy](usage.md#find-references-and-rename).
The preview updates only on success. SLP queues incremental indexing for
the final state of each file it touched, since restoring the original
bytes can still change the file's timestamp.

## Call hierarchy

Incoming searches page through the spelling index, checking `refs` for
calls and `imports` for possible aliases before reading a candidate file.
Outgoing searches start with the selected implementation or the bodies
paired with its prototype. SLP uses the innermost callable range containing
each site and resolves the callee in that file's context. Open buffers
supply live references. On disk SLP checks the saved file stamp before
reading source.

The hierarchy computes each level on demand. The database stores the
scanner's evidence, so changes to an import or receiver do not require
rewriting a project-wide graph. Groups retain individual line and column
positions, including repeated calls on a single line. Conditional labels in
`symbols.extra` describe the source without choosing a build target.

## Delete symbol databases

Use the command palette or **Tools → Scriptable Language Protocol**.
Confirm the operation in Pragtical's dialog or press Escape to cancel.

- **Delete Current Project Symbol Database** removes all languages for
  the project reported by Pragtical for the active document. The dialog
  shows its full path. Other project databases and both library indexes
  remain available.
- **Delete All Symbol Databases** removes project databases across the
  current profile, including closed projects, and both generated
  [library indexes](#library-indexes). This also clears indexes left by
  projects that have moved.

Both commands preserve source files, personal definitions, library
interfaces and downloaded tags. SLP cancels the current scan,
closes its readers and waits for the writer to finish before removing
the databases on a worker. It checks each file's SQLite identity and
each project's path. It skips unsafe paths and reports busy databases.
Close other editors using the same index before retrying.

Indexing of the affected projects pauses to keep their databases from
being recreated immediately. Open buffers still have live symbols.
Reopen the project or use **Rebuild Index** to start indexing again.

## Grouped names

When a host groups its contributed names, the symbol's `extra.occurrences`
array stores a tuple for each group that uses it. Each tuple contains the
group number, parent number, final descendant number, line and byte column.
Numbers start at one in opening order within a file. A zero parent marks a
root. A zero end marks a group still open at the end of the file.
A host can append a detail string, its line and its byte column to the
tuple. For instance, two inputs with different types share one hidden
`attribute` record named `type`. Each occurrence can hold its own value.
These details stay in the local project database for saved files and in
the live overlay for unsaved edits.

The reader looks up the first name by spelling and kind, then restricts
later steps to the matching file IDs. Each row can contain many occurrences.
Automatic completion reads up to 32 exact rows or 144 prefix rows per query.
Explicit requests can read up to 128 exact rows or 2,048 prefix rows. Very
common selectors can therefore produce a partial list. Type a more specific
prefix or request completion manually to see more candidates. The live
index uses the same relationships and keeps unsaved edits out of SQLite.

## Library indexes

The worker maintains separate databases at
`USERDIR/storage/slp/interfaces/bundled/symbols.db` and
`USERDIR/storage/slp/interfaces/user/symbols.db`. Each stores file
records per language. The editor queries matching entries lazily.
The nullable `symbols.extra` column stores JSON declaration metadata
such as import hints, required providers, key descriptions and examples.
For SDKs listing explicit constructors, `extra.constructible` records
whether a public initializer exists on a library class. A missing flag
leaves this decision to the language rules. Constructor completion queries
types and distinct child namespaces separately so repeated namespace
declarations cannot crowd the type list.
Project and interface declarations can also use `extra.annotation` for
language-specific data such as additional return types and overloads.
The type expression stays in `typeref`. Readers decode metadata only for
the rows they fetch. Type trees and inferred bindings stay local to a lookup.
The library files themselves are read as text and never executed.

Use **Reload Language Definitions** after changing personal libraries or
**Rebuild Index** after changing scanner output. The latter also refreshes
project symbols.

## Schema

[database.lua](../index/database.lua) defines the schema. SQLite's
`application_id` is `0x534c5044` and `user_version` is 1.

| Table | Contents |
| --- | --- |
| `project` | Normalized absolute root in a saved project database |
| `files` | Unique language and path, file stamp (size and modification time), scanner revision and symbol count |
| `symbols` | Declarations, locations, scopes, types, signatures, comments, exports and outline structure |
| `parameters` | Parameter names, types and help ordered by position within a symbol |
| `inheritance` | Base names for derived-type lookup, including imported aliases |
| `refs` | Recorded uses such as calls, with receivers and positions |
| `command_examples` | Observed command names, subcommands, switch spellings and line numbers by file. Up to 128 matching rows per reader supply fallback suggestions |
| `occurrences` | Project identifier locations grouped by spelling and file for reference queries |
| `imports` | Module paths, imported names, aliases, forwarding and visibility ranges |
| `locals` | Local bindings, types and scope ranges |

The same header may have separate C and C++ records. Project source paths
use forward slashes relative to the project root. IDs are internal to one
database and can change when a file is replaced. Foreign keys remove dependent
rows when the worker deletes a file. Line and column numbers start at 1.

## Inspection

Use a read-only connection to inspect the saved snapshot. In Pragtical,
the following query reports counts for each indexed language.

```lua
local Database = require "plugins.slp.index.database"
local conn = assert(Database.connect(require("core").projects[1].path))
for row in assert(conn:query([[
  SELECT language, count(*) AS files, sum(count) AS symbols
  FROM files GROUP BY language ORDER BY language
]])) do
  print(row.language, row.files, row.symbols)
end
assert(conn:close())
```

To locate a declaration, bind the language and symbol name as parameters.

```sql
SELECT f.path, s.line, s.col, s.kind, s.scope, s.signature, s.typeref
FROM symbols AS s JOIN files AS f ON f.id = s.file_id
WHERE f.language = ? AND s.name = ? COLLATE NOCASE
ORDER BY f.path, s.line, s.col
```
