# SLP documentation

Start with [installation](../README.md#install), then open the
[user guide](usage.md) or try the [language examples](examples.md).

## Using SLP

| I want to… | Guide |
| --- | --- |
| Look up commands and shortcuts or change settings | [Shortcuts](usage.md#shortcuts) and [settings](usage.md#settings) |
| Find uses of a declaration and preview a rename | [Reference search](usage.md#find-references-and-rename) and [identifier rules](rules.md#identifier-references) |
| Trace callers and callees | [Call hierarchy](usage.md#call-hierarchy) and [database lookups](database.md#call-hierarchy) |
| Switch between declarations, implementations and paired files | [Commands](usage.md#switch-between-declarations-and-implementations) and [pairing rules](rules.md#declaration-and-file-pairing) |
| Filter and sort the Symbols panel | [Symbols panel](usage.md#symbols-panel) |
| Understand suggestions and argument hints | [Completion and signature help](usage.md#completion-and-signature-help) |
| Keep Markdown help open in a tab | [Symbol documentation](usage.md#symbol-documentation) |
| Find a language's scanner, built-ins or signature coverage | [Language catalog](languages.md) |
| Add personal libraries or download tags | [Libraries and tags](usage.md#libraries-and-tags) |
| Complete command options and subcommands or import help from a trusted program | [Command help](libraries.md#command-help) and [command rules](rules.md#command-invocations) |
| Find installed headers, packages and modules or configure a tool | [Installed library guide](imports.md) and [import search rules](rules.md#installed-library-search) |
| Complete and navigate LuaLS types, fields and return values | [Lua annotations](lua.md) |
| Complete local files in imports or ignore patterns | [Local imports](examples.md#local-imports) and [ignore files](examples.md#ignore-files) |
| Complete sections, properties and values in `.editorconfig` | [EditorConfig](examples.md#editorconfig) |
| Complete local Markdown links and images | [Markdown links](examples.md#markdown-links) |
| Understand project indexing, cache reuse and the SQLite schema | [Project symbol database](database.md) |
| Clear one project or all generated indexes | [Delete symbol databases](database.md#delete-symbol-databases) |

## Extending SLP

| I want to… | Guide |
| --- | --- |
| Follow an edit from the scanner to the editor or find the module to change | [Source structure](source.md) |
| Understand how language definitions, symbols and stubs fit together | [Scriptable Language Protocol](protocol.md) |
| Configure file associations, operators and vocabulary | [Language definitions](definitions.md) |
| Offer files and folders in a language package | [Import operands](rules.md#import-operands) and [relative path completion](rules.md#relative-path-completion) |
| Write library stubs with overloads, import hints, Markdown help and value choices | [Library interfaces](libraries.md) |
| Regenerate compiler and manual interfaces | [Library sources](library-sources.md) |
| Offer documentation tags, examples and names from the next declaration | [Documentation completion](rules.md#documentation-completion) |
| Teach the scanner about declarations, scopes, imports or completion contexts | [Language rules](rules.md) |
| Recognize loop variables and restrict suggestions after a variable prefix | [Iteration variables](rules.md#iteration-variables) and [sigil completion](rules.md#variable-completion-after-a-sigil) |
| Filter static and instance members or adjust implicit receiver arguments | [Member operators and signatures](rules.md#member-operators-and-call-signatures) |
| Switch rules inside mixed-language files and define markers | [Embedded languages](embedding.md) |
| Control completion in strings, templates and variable substitutions | [String interpolation](interpolation.md) |
| Check the sources for bundled APIs or refresh generated definitions | [Offline catalogs](catalogs.md) |
| Run the test suite or check behavior in Pragtical | [Testing SLP](testing.md) |

## Where to make a change

For a missing built-in, start with [a personal library](libraries.md#install-a-personal-library)
and try **Reload Language Definitions**. For a missing declaration in project
source, find the language in the [catalog](languages.md) and inspect its
`rules.lua`. Restart Pragtical after editing rule code and use **Rebuild Index**
to refresh stored declarations.
