# Scriptable Language Protocol (SLP) development

SLP provides completion, signature help, symbol information, navigation
and a document outline inside Pragtical. Its runtime dependencies are the
editor's native tokenizer, threads, SQLite module (`db`) and Lua APIs.
Project analysis must work offline without external executables, language
servers or installed highlighting plugins.

Read the [plugin README](README.md) and [documentation index](docs/README.md)
first. Keep the [protocol guide](docs/protocol.md) in sync with the rules,
symbol records and library formats. Check Pragtical's API documentation
and editor source when changing integration points. In a sibling checkout,
see `../pragtical/docs/api/` and `../pragtical/data/`. Check that the test
binary provides the native APIs. The module version alone does not guarantee
that a build includes `db`.

## Source structure

`init.lua` is the Pragtical entry point. It registers settings, commands,
menus and key bindings and connects the editor to the workspace. Keep it
at the plugin root. Require other modules by their full path, for example
`require "plugins.slp.index.symbols"`. See the [source walkthrough](docs/source.md)
for the path from a buffer edit or a saved file to a symbol lookup.

| Directory | What belongs here |
| --- | --- |
| `protocol/` | Package discovery, definition validation, type conventions and documentation parsing. `definitions.lua` locates the plugin root for bundled resources. |
| `languages/<package>/` | File associations and vocabulary in `definitions.lua`, syntax and callbacks in `rules.lua`, package helpers and library interfaces in `libraries/`. |
| `scanners/` | Tokenization and scanner operations in `scanner.lua`, shared grammar families, embedded regions and incremental rescanning. |
| `analysis/` | Name and type resolution, imports, receiver and construction policies. `locals.lua` tracks scope and branch assignments. |
| `index/` | Workspace sessions, project workers, SQLite storage and queries. `symbols.lua` combines live and persisted results and defines the symbol records. |
| `libraries/` | Interface scanning, catalog indexing, installed dependency discovery and optional tag downloads. Keep the actual stubs in the language packages. |
| `completion/` | Context providers for documentation, interpolation, commands and paths. `pathindex.lua` indexes project paths for module and header suggestions. |
| `navigation/` | Reference and call queries, declaration and file pairing, rename planning and application. |
| `ui/` | Pragtical hooks, completion popups, source jumps, history, outline, hierarchy and results views. Icon assets live in `fonts/`. |
| `tests/` | Offline scanner, index and editor regression tests. See [testing](docs/testing.md) for the isolated profile. |
| `tools/` | Maintainer commands, catalog generators and SDK extractors. The database also uses the shared SHA-256 helper. |
| `docs/` | [User guides and protocol reference](docs/README.md). |

Keep helpers with the module that owns their state. Separate code when
it has a different lifetime, needs a different Lua state or provides a
shared service. Worker dependencies must be loadable without editor views.
When moving a module, check worker entry points, test fixtures, tool
scripts and paths derived from the source file as well as regular imports.

## Pre-release policy

Until the first publication on GitHub, change the current formats directly.
Do not add backward compatibility paths, migrations, legacy readers or
revision bumps. Keep existing database identity and input validation checks.
Use **Rebuild Index** after changing scanner output. Test schema changes
with a fresh disposable project. Leave the user's indexes and profile intact.
Revisit compatibility and versioning when preparing the first release.

## Code style

Use two spaces and the repository's `.stylua.toml`. Group imports and leave
a blank line between imports, helpers and the returned rules. Put each
top-level option in a long rule table on its own line. Short related
options can share a nested table. Use descriptive local names for policies
that several operators share. Run `stylua --verify .` and `stylua --check .`
after editing Lua or regenerating catalogs. StyLua is a development tool.

Use LuaLS documentation comments (`---`) for modules, named functions
and language callbacks. Describe the contract, including side effects,
fallbacks and coordinate units where relevant. Use `---@param` and
`---@return` for types and multiple results that callers need to know.
Keep implementation notes beside the code they explain.

## Git commits

Keep the subject at 50 characters or fewer. Separate it from the body
with a blank line and wrap body lines at 72 characters. Explain what
changed and why in a few sentences. For multi-line messages, check the
line lengths in a temporary file and commit with `git commit -F <file>`.

## Language support

- **Keep all shared improvements generic.** Shared scanners, indexing,
  resolution, navigation and UI code must work independently of language
  names. Do not add branches there for a language, file extension, keyword,
  operator, library name or a particular project's symbols.
- Declare syntax and semantics in the language package. Use the existing
  [rule fields](docs/rules.md) for imports, receivers, constructors, factories,
  inheritance, exports, return types and completion contexts where possible.
  Define file selection, operators, sigils and vocabulary in `definitions.lua`.
  Put API metadata in library stubs. Use `Languages.accessor` for member operators.
- Declare receiver constraints, static classification and call signatures
  in the [package's accessor policies](docs/rules.md#member-operators-and-call-signatures).
  Adapt the presentation on a per-lookup copy. Never rewrite stored
  signatures, parameter docs or the receiver to suit one completion site.
  Test positive and negative cases with the same symbol in both contexts.
- Use [call results](docs/rules.md#call-results) for overloaded functions
  and callable objects. Test the function and its return value separately.
  Reuse the shared argument matcher and declare extra expression syntax
  in the package. Check arity, optional parameters, typed arguments and
  unrelated declarations in both buffer and SQLite lookups.
- Use [qualified symbol labels](docs/rules.md#qualified-symbol-labels)
  for presentation and retain dotted scope keys for resolution. Configure
  `display` in the package for special spellings. Check the owner and final
  member separately in live and SQLite results, including the argument
  highlight when operators have different widths.
- For [variable completion after a sigil](docs/rules.md#variable-completion-after-a-sigil),
  configure `sigil_bindings` and reuse the package's interpolation filters.
  Test the bare prefix, a partial name, shadowing, implicit receivers
  and the same prefix following an accessor. Check that word suggestions
  stay out of the variable list and acceptance preserves the sigil.
  Use `sigil_variables` when variables occupy a separate namespace.
  Test a bare function and a prefixed variable sharing the same spelling
  through partial and exact completion, signature help and navigation.
  Limit other [bare declarations](docs/rules.md#bare-declarations) with
  `allow_bare` in the package. Check imported aliases, the current namespace
  and a declaration of the same name in an unrelated namespace.
- Declare [iteration targets](docs/rules.md#iteration-variables) with
  `loops`. Keep unusual target syntax in the package's `targets` callback.
  Check key/value positions, reads in the collection expression, nested
  scopes and visibility after the loop in `tests/loops.lua`. Verify
  navigation and rename when an outer name is reused.
- For [command languages](docs/rules.md#command-invocations), keep usage
  and switch descriptions in the package. Parse installed completion
  formats generically. Discover executables and read bounded static data
  on workers. Never run a typed program or source a completion script.
  Test an invented command, a shadowing function, PATH order, switch
  scope and acceptance in [the editor](docs/testing.md#command-completion).
  Mark command substitutions with `commands = true` on the relevant
  [interpolation fields](docs/interpolation.md#string-and-field-options).
  Check command ranking, quoted substitutions and preservation of the
  closing delimiter. Keep arithmetic and variable expansions separate.
- Set [bare namespace visibility](docs/rules.md#bare-namespace-completion)
  with `namespace_completion` or reuse the package's `qualify` callback.
  Test the name before and after a separator, including names inferred
  from member scopes, aliases and same-named declarations in other files.
- Use [construction policies](docs/rules.md#constructor-completion-and-signature-help)
  for type suggestions and signature help. Keep assignment inference in
  `constructors`. Test both relative and rooted paths, aliases, namespace
  segments, duplicate class names, and a class sharing its spelling with a
  namespace. Exercise the initializer's argument documentation and make
  sure ordinary member lists respect the package's accessor policy.
- **Implement language-specific logic as callbacks in the corresponding
  `languages/<package>/rules.lua`.** If existing hooks cannot express the
  behavior, add a reusable hook to the shared engine with a neutral default.
  Document its arguments, results and fallback in [docs/rules.md](docs/rules.md).
  A new hook should be usable by an unrelated language without editing the
  engine again.
- Start from a package with a similar grammar. `protocol/languages.lua` discovers
  packages and selects a language. Reuse a scanner family under `scanners/`
  when possible. Copy inherited tables before modifying them for a dialect.
  A package can define a private tokenizer syntax and `rules.extract` for a
  custom grammar. Leave editor highlighting untouched.
- Check primary language documentation for syntax, required imports and API
  behavior, especially for unfamiliar languages. Aim for useful results on
  incomplete input. Avoid guessing a precise type when evidence conflicts.

## From source to symbols

1. `scanners/scanner.lua` tokenizes lines and tracks token positions, scopes, local
   lifetimes, references and imports. Put comments, literals and multi-token
   operators before generic identifiers. Ensure each scanner loop advances
   and handles incomplete strings, delimiters and end of file. Use one-based
   line numbers and byte columns. Keep the identifier's exact position so a
   jump selects the declaration.
2. Use scanner operations to emit declarations, pair blocks and record
   references. `protocol/documentation.lua` attaches summaries and parameter help.
   `analysis/semantics.lua` interprets configured exports, factories and returns.
   Preserve explicit types and the distinction between a prototype and a
   body. Give nested symbols a stable parent and a distinct navigation
   target, including containers with no explicit declaration keyword.
3. `analysis/locals.lua`, `analysis/imports.lua` and `analysis/context.lua`
   resolve visibility at the caret. Emit variable writes in the language
   scanner and configure conditional keywords through `branches`. Keep
   branch state in live buffers.
   Test both sides of a reassignment and a join after a conditional.
   Keep alias resolution, namespace, active receiver and inferred
   types in the current query. Respect shadowing, file-local imports,
   re-exports and explicit return types. Bound recursion and cycle detection.
   Never run project code, evaluate expressions or load libraries into the
   runtime. Treat installed source as text.
4. `index/symbols.lua` combines live symbols with lazy project lookups.
   `protocol/languages.lua` supplies shared type helpers. Preserve fully
   qualified names when matching short names. Check overrides, inherited
   members, constructor results and chained expressions. Prefer project
   bindings for resolution and jumps.
   In [completion and help](docs/protocol.md), show matching library
   documentation first and retain the project declaration as an alternative.
   Keep local shadows, explicit project imports and separate scopes distinct.
   A local alias may refer to a library only when the import identifies it.

## Indexing and memory

- `index/workspace.lua` owns language sessions, worker scheduling and the overlay
  for open documents. Keep interactive work bounded. Reuse token rows,
  yield during long passes and verify document identity, change ID, language
  and path before publishing. Cancel stale work on project switches.
- `index/project.lua` walks eligible files and performs scans on a worker. Respect
  ignore and size settings, skip symlinks and exclude editor cache directories.
  Preserve warm starts, updates limited to saved paths and stale-file removal.
  A directory check on startup can finish without parsing any source.
- Define [installed import searches](docs/rules.md#installed-library-search)
  in the package. Keep path validation, caching and bounded dependency
  traversal on the worker. A tool needs an explicit trusted absolute path
  and fixed package arguments. Never send source text or project flags to it.
  Test lookup with no executable, a missing SDK, a project shadow and a
  cache hit. Keep installed sources outside project references and renames.
  Add a real import and expected filename to `tests/importsearch.lua` for
  every applicable package. Update [installed library search](docs/imports.md)
  with its search locations and the layout under a configured root.
- Use **one SQLite file per root** under `USERDIR/storage/slp/symbols/`.
  Use `Database.path` for the normalized path key and verify the stored root.
  Keep project trees free of index files. Test both NagView deletion commands
  with an isolated profile, including cancellation and a running writer.
  Languages share the file and have separate records. `index/database.lua` owns
  writes and transactions. `index/reader.lua` serves lazy, read-only queries.
  Keep each connection in its own Lua state. Publish committed file IDs,
  paths and counts in batches. Sending the whole symbol set over channels
  or collecting every project symbol in Lua can exhaust memory.
- Mask saved rows while a buffer is open and restore them on close. Never
  persist unsaved edits. Update schema, binding, decoding and annotations
  together for stored fields. Use parameterized SQL and keep indexes useful
  for prefix, member and exact lookups. Check temporary storage, failure,
  cancellation and rollback. See [docs/database.md](docs/database.md).

## Definitions and tools

- `protocol/definitions.lua` validates package settings and vocabulary.
  `libraries/catalog.lua` builds a separate library index. Keep personal
  and downloaded data out of project jump targets and rename results.
  `libraries/registry.lua` and `libraries/tagfile.lua` support optional
  downloads. **Get Tags** fetches catalogs on request and only
  downloads the selected source. Keep updates limited to installed versions.
  Preserve the last valid catalog on errors.
- Keep selection, vocabulary and operators in `definitions.lua`. Store
  standard library declarations in `languages/<package>/libraries/stdlib/`.
  Use the maintenance tools to convert SDK declarations into library stubs.
  Use native documentation comments, types and a file per module or type.
  Include usage, error conditions and concise Markdown examples. Consult
  current upstream references and keep third-party notices with their
  library. The root license covers original Pragtical work.
- Use `.api` annotation blocks only for formats without suitable declarations.
  See [library interfaces](docs/libraries.md) and [library scanning](docs/rules.md#library-scanning).
  Treat personal library inputs as untrusted data. Only the worker scans
  stubs. Test cold and cached reads, overloads, user overrides and imports.
- Follow [docs/catalogs.md](docs/catalogs.md) for data sources and generator
  commands. Change the generator for generated entries. Limit regeneration
  to the intended targets and review the diff. Keep maintainer tools runnable
  with `pragtical run` where practical. SDKs belong to catalog generation.
  Preserve the relevant upstream attribution during generation.
- Update counts in [docs/languages.md](docs/languages.md) using the rows
  printed by `pragtical run tools/catalog.lua`. Link new documentation from
  [docs/README.md](docs/README.md). Keep examples portable and free of
  personal paths.

## Standard library coverage

- Apply library work across **all language packages**. Track each package
  in [the catalog](docs/languages.md). Syntax detection or a few working
  examples do not establish complete coverage. Compare against the latest
  stable language reference and the full public module inventory. Look up
  missing details in authoritative sources. Record source versions, coverage
  limits and regeneration instructions. Distinguish languages with no
  standard library from libraries still missing declarations.
- Ship only the language standard library. Include runtime-provided APIs
  such as LuaJIT's extensions, with provider and version information. Keep
  optional packages under `USERDIR/slp/libraries/<language>/<package>`.
  Use nested files where the language has nested modules. Avoid a redundant
  `sdk/` layer and monolithic generated files. Place required upstream
  licenses directly in each library, with no redundant project notice.
- Prefer real declarations with native doc comments. Preserve module and
  namespace ownership, visibility, inheritance, interfaces, constructors,
  factory return types and the distinction between static and instance
  members. Include generic parameters, unions, nullable types, overloads,
  variadic parameters and defaults where the language supports them.
  When native declarations cannot express the data, use the documented
  LuaDoc-like annotation blocks. Never execute a stub or store host-specific
  values.
- Explain what each declaration does, its parameters, return values and
  types, required imports or headers, exceptions and useful edge cases.
  Note version and platform constraints, deprecations and recommended
  replacements. Use Markdown for inline code and short usage examples.
  Fence multiline examples with the appropriate language identifier.
- Cover vocabulary and language constructs as well as functions and types.
  Check predefined constants, globals, common keys of structured values,
  methods, fields and module contents. Support context-dependent arguments
  and property values, including valid alternatives after previous input.
  Keep that data in the package. Implement syntax-specific behavior in its
  rules, using shared mechanisms for the rest.
- Read interfaces lazily on the indexing worker. Keep the editor on bounded
  SQLite queries. Avoid shipping eager tables of standard library symbols.
  Run the generator twice with the same inputs and verify that the output
  files are byte-for-byte identical. Check symbols in the real editor with
  partial and exact spellings, argument help, acceptance, navigation, wrong
  receivers and ordinary strings. Test that personal libraries can extend
  the bundled coverage without changing the project index.
- Document every declaration separately, including each overload and the
  declaration immediately following a documented one. After regeneration
  run `pragtical run tools/catalog.lua check-docs <package>`. Inspect every
  gap against the upstream docs. Run the same command without a package to
  audit all languages. The SQLite tests in `tests/packages.lua` require
  zero missing summaries. Keep a regression example for each affected
  package and compare declaration identities before and after regeneration.
  Some overloads have identical signatures in the source interface. Check
  the descriptions and the number of occurrences of each signature.
  A coverage count does not establish that an API inventory is complete.
  Compare against independently sourced names with
  `pragtical run tools/catalog.lua check-inventory <package> <file>`.
  For assembly also run both [generator checks](docs/catalogs.md#assembly)
  against the pinned upstream trees. Assemble examples without running them
  and distinguish unsupported dialects from invalid operands.
- Report a library as complete only after verifying its upstream inventory,
  documentation and behavior in the editor. Record any remaining gaps in
  [the catalog notes](docs/catalogs.md).

## Editor behavior

- Keep the README focused on the overview, installation and first use.
  Document commands, key bindings, menus and settings from `init.lua` in
  the [user guide](docs/usage.md). Put language walkthroughs in
  [examples](docs/examples.md). Keep type annotations current. Use `PATHSEP`
  and editor path helpers for filesystem operations.
- `ui/hints.lua` integrates with Pragtical Autocomplete. Preserve existing
  hooks, normal word suggestions, kind icons and fully typed matches.
  Check ranking, deduplication, overloads, active arguments and hover text.
  Completion should respect the receiver and context even with an empty
  prefix. Test acceptance in the middle of a word and at its end.
- Declare [literal import operands](docs/rules.md#import-operands) with
  `file_paths`. Use `modules` when imports can also name indexed project
  modules. Keep explicit relative paths local and navigation independent
  of incomplete strings. Reuse `completion/paths.lua` for directory listings and
  `completion/pathindex.lua` for project lookups. Check each affected package in
  `tests/paths.lua` and exercise acceptance and jumps in `tests/editor.lua`.
- Use [relative path completion](docs/rules.md#relative-path-completion)
  for file destinations. Keep delimiters, escaping and patterns in the
  language package. Let `completion/paths.lua` handle directory reads on a worker.
  Check [directory acceptance and cancellation](docs/testing.md#relative-path-completion)
  with both Markdown links and EditorConfig sections.
- `ui/navigation.lua` handles source jumps, implementations and history.
  Check same-name symbols in different files. An asynchronous jump must
  respect cancellation and the current caret. `ui/outline.lua` owns the Symbols
  panel. Check hierarchy, filtering, scrolling, focus and the visibility
  setting. Confirm the actual cursor destination after clicking a row.
- Keep [declaration pairing](docs/rules.md#declaration-and-file-pairing)
  in `navigation/counterpart.lua` and the matching policies in each language. Test
  both directions, shared headers, overloaded declarations and multiple
  platform implementations. Offer all matching targets without assuming
  the host platform is the build target. Check qualified definitions and
  calls with the same spelling separately. Test constructors and destructors
  with identical parameter lists and a derived type in the same index.
- `navigation/calls.lua` resolves indexed calls through
  `navigation/references.lua`. Keep nested expansion in `ui/hierarchy.lua`
  lazy, with cycle detection and precise jump coordinates. Check aliases,
  nested callables and repeated sites on one line. Keep documentation tabs
  and completion descriptions consistent through `Index.description`.
  Sort outline rows without reordering source records. Check per-document
  filters and expansion across index refreshes.

## Verification

Follow [docs/testing.md](docs/testing.md) for the exact syntax checks and
isolated editor setup. Run `pragtical test tests` from a scratch directory
with a separate `PRAGTICAL_USERDIR`, the plugin linked under `plugins/slp`
and a copy of the tests. Use the dummy display and surface renderer for
headless runs. Leave Autocomplete enabled and disable Ctags and LSP in the
test profile. Keep temporary projects and databases outside the checkout.

- Add a focused regression test. Cover both expected and excluded candidates,
  comments, strings, duplicate names and a shadowing local where applicable.
  Exercise shared changes across languages, including the default path when
  a rule or callback is absent.
- Put [language embeddings](docs/embedding.md) in the host's rules.
  Use the shared marker engine or a package callback. List only project
  guests in `embeds`. Test language boundaries, byte positions and live
  and worker projections in `tests/embedding.lua`. Check mixed outlines,
  completion, acceptance, jumps and saves in `tests/editor.lua`.
- Declare [string interpolation](docs/interpolation.md) in the package's
  rules. Check the language reference for quoted forms, escapes and allowed
  expressions. Add positive and negative cases to `tests/interpolation.lua`
  and exercise typed input and acceptance in `tests/editor.lua`.
- Configure [documentation completion](docs/rules.md#documentation-completion)
  in the language package. Give each tag a usage example. Add a sample in
  `tests/doccomments.lua` and exercise acceptance in `tests/editor.lua`.
  Check that ordinary prose stays quiet, unsaved parameter edits take effect
  and other declarations do not contribute names.
- `tests/packages.lua` checks discovery and catalogs. Add a case to
  `tests/declarations.lua` for each new language. It compares live and
  SQLite-backed lookups. Include a real package or namespace example
  for grammars that declare them. Exercise mixed-case keywords when
  `fold` is enabled and keep declared names in their original case.
  Use `tests/rules.lua`, `tests/namespaces.lua`
  and `tests/index.lua` for extraction and resolution.
- Use `tests/outline.lua` for hierarchical formats. Test repeated names,
  multiple entries on one line, closing ranges and navigation columns.
  See [nested outlines](docs/rules.md#nested-outlines) for shared helpers.
- Use `tests/editor.lua` for real commands, typed input, signatures, source
  positions and project changes. Wait for the specific buffer change or
  worker completion. Use `tests/database.lua` for persistence and bounded
  queries. Keep library and generator tests reproducible and offline.
- Run the full suite after focused checks. For manual verification, use a
  two-file project and compare cold and warm starts. Restart the editor
  after changing plugin code. **Reload Language Definitions** refreshes
  data files. Report which checks ran and any untested platforms.
