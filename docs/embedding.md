# Embedded languages

A file can use several languages. In the example below, SLP offers
`center` at `cen`, `render` at `ren` and `$title` at `$ti`. An HTML attribute elsewhere in the file still gets HTML suggestions.

```html
<?php $title = "Welcome"; ?>
<style>.title { text-align: cen }</style>
<script>
  function render(title) { return title.trim() }
  ren
</script>
<h1><?= $ti ?></h1>
```

Save this example as `page.php`. A PHP page starts in HTML. The PHP
[opening tags](https://www.php.net/manual/en/language.basic-syntax.phptags.php)
`<?php` and `<?=` switch to PHP until `?>` or the end of the file. Without
an opening tag, the whole page follows HTML rules. The source-only extensions
`.phps` and `.phpstub` keep PHP rules throughout. Configuration-dependent
short tags such as `<? echo` are disabled.

Completion, signature help, symbol information, definitions and indexed
calls use the language at the requested position. Hover uses the pointer
position. The Symbols panel and document picker combine the results. Jumps
and edits use the original file and columns. Syntax highlighting belongs to
Pragtical's syntax plugins and is independent of SLP.

## Bundled rules

| Host | Recognized regions |
| --- | --- |
| [HTML](../languages/html/rules.lua), Liquid and SVG | `<script>`, `<style>`, inline styles and event attributes. The [script type](https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements/script/type) selects JavaScript, module code or JSON. Authoring labels can select TypeScript and Sass. |
| [PHP](../languages/php/rules.lua) | PHP tags override the HTML underneath, including within scripts and attributes. Quoted queries use PostgreSQL rules for completion. Backtick commands use shell rules. |
| EJS, ERB, EEx and [HEEx](../languages/heex/rules.lua) | HTML with JavaScript, Ruby or Elixir template expressions. HEEx also recognizes curly expressions. Elixir `~H` sigils enter HEEx. |
| [JavaScript](../languages/javascript/rules.lua) and TypeScript | JSX, TSX, Astro front matter and `html`, `css`, `sql`, `gql` and `graphql` tagged templates. Expression holes return to the surrounding language. |
| [Markdown](../languages/md/rules.lua), Typst and Gemtext | Labelled fences. Markdown also recognizes YAML, TOML and JSON front matter, TeX math and HTML script and style regions. |
| [TeX](../languages/tex/rules.lua) | `minted`, `lstlisting` with a language option, and `luacode` environments. |
| [Inno Setup](../languages/iss/rules.lua) | [Pascal Script](https://jrsoftware.org/inno-setup/documentation/topic_scriptintro.htm) from `[Code]` to the next section, with Inno Setup functions such as `MsgBox`. |
| Lua and Teal | C declarations passed to [`ffi.cdef`](https://luajit.org/ext_ffi_api.html), including long bracket strings. |
| Nelua | Lua preprocessor lines, blocks and inline expressions. |
| Julia | `cxx`, `icxx`, `py`, `js` and `md` triple-quoted string macros. |
| Makefiles | Shell recipes and `shell` calls. |
| Shell scripts, PKGBUILD, Ruby, Perl and PHP | Heredocs whose labels resolve to a language, for example `SQL` or `JSON`. |
| Go | C preambles immediately before `import "C"`. |
| PostgreSQL | Dollar-quoted bodies with a supported `LANGUAGE` clause for Python, Perl, Tcl, JavaScript or Lua. |
| C, C++, Objective-C, C3, D, Nim, Odin, Pascal, Rust, V and Zig | Common inline assembly forms. An explicit V architecture or RISC-V path can select RISC-V. Unmarked targets default to x86. |

These are lexical rules. They cannot infer arbitrary string contents, a
template engine's runtime output or a compiler's build target. SLP
indexes one view per language per file. Blocks of the same language can share
declarations. Separate script module environments and independent example
scopes within a file are not modeled.

## Inline styles

Inside an HTML `style` attribute, SLP treats the text as a
[CSS declaration list](https://www.w3.org/TR/css-style-attr/#syntax).
Type a property name or press **Ctrl+Space** between the quotes. After
the colon, suggestions follow the current property. A semicolon starts
another declaration.

```html
<div style="margin: 0"></div>
<p style="text-align: ce">Example</p>
```

Accept `center` on the second line. The missing final semicolon on the
first line has no effect on the second attribute. Single quotes, multiline
values and HTML in templates use the same rules. In PHP, `<?= $color ?>`
still receives PHP suggestions inside a style value. Use a `<style>`
block to write selectors.

On first use, SLP waits up to two seconds for the CSS library to become
available. Moving the caret or switching documents cancels that request.
If indexing takes longer, type another character or press **Ctrl+Space**
to request suggestions again.

## Query strings

In PHP, a quoted statement such as `"CREATE TABLE events (id int)"` can
use SQL completion. The table is absent from the document outline,
symbol search and project index. The rule checks statement prefixes so
that ordinary labels such as `"Create Page"` stay in PHP. Detection is
heuristic. Use an explicitly labelled heredoc such as `<<<SQL` for a
block whose declarations should appear in the outline.

For other languages, set `lookup_only = true` on a marker pair, or
call `emit(first, stop, language, "lookup")` from a custom embedding
scanner. The editor preserves byte positions in the caret's language
view. Live and worker scans mask the range, including nested languages
and contributed names. The setting applies to the individual region,
so an explicit block of the same language can still declare symbols
elsewhere in the file.

## Fenced examples

In Markdown, Typst and Gemtext, each fenced example has its own row in
the Symbols panel under the enclosing heading. Select the row to jump to
the opening fence or expand it to browse declarations. A block labelled
`sh` appears as **Shell script**. Unknown labels keep their spelling and
unlabelled blocks appear as **Code block**. An unfinished example extends
to the end of the file.

The tree groups each example separately, even if two examples use the same
names. Symbols from nested languages keep their parents, so a function in
an HTML example can appear under its `script` element. Block rows belong
only to the outline. They do not add declarations to completion, document
search or the project index.

To reuse the [fence scanner](../scanners/fences.lua), set `embeddings.scan`
to its `scan` function and enable `labels`. Each pattern in `embeddings.fences`
captures the opening marker and the language label. Configure `aliases`
for alternative labels. Set `exact = true` to require a closing marker of
the same length. By default, longer closing markers also work.

Two optional callbacks run on lines outside a block. `accept(text, mark)`
can reject a candidate opener by returning false. `mask(text)` returns
the line to check for inline and fallback embeddings. Preserve the byte
length and newline when hiding literal examples. Without these callbacks
the scanner accepts matching openers and passes through the original text.
[Markdown](../languages/md/rules.lua) uses them to distinguish
[fences](https://spec.commonmark.org/0.31.2/#fenced-code-blocks) from
inline code and to shield same-line [code spans](https://spec.commonmark.org/0.31.2/#code-spans)
such as `<style>` from HTML and math detection.

## Declare markers

Set `embeddings` on a package's rules table or pass it to
`scanners.language.build`. A template with HTML around its code can use
the following rule.

```lua
embeddings = {
  base = "HTML",
  { open = "<%%#", close = "%%>" },
  { open = "<%%=?", close = "%%>", language = "Ruby" },
}
```

- `open` and `close` are nonempty Lua patterns matched within each line.
  A region can span many lines and remains active at end of file if the
  closer is missing. The earliest opener wins. List the more specific
  rule first when markers can start at the same position.
- `language` is the exact package language name from `definitions.lua`.
  Omit it to shield a host string, comment or escape from other markers.
  Set `escape = "\\"` to skip a closer after an odd number of backslashes.
- The delimiters stay in the surrounding language. A caret immediately
  after an opener or just before a closer belongs to the guest, including
  an empty region.
- `base` defaults to the file language. An alternate base processes the
  text left after the outer markers have been masked. This is how a PHP
  expression inside JavaScript can interrupt the script and then return
  to it.
- `nested = { HTML = true }` also applies HTML's own embedding rules inside
  a region assigned to HTML. Recursion stops after four levels.
- `enabled(path)` can restrict the whole rule to selected paths. Handle a
  missing path for untitled buffers. See [SVG](../languages/xml/rules.lua).
- `host_library = { Pascal = true }` makes the host's source interface
  functions available alongside a guest's built-ins. It applies only in
  that host.

### Dynamic markers

An entry can provide `resolve(capture, text, first, last, line, path)`.
The first capture of the opening pattern can select a language or determine
the closer. Return the language and optionally a new closing pattern.
Returning a nil language shields the region. For instance, this pair accepts
long brackets with matching numbers of equals signs.

```lua
{
  open = "##%[(=*)%[",
  resolve = function(equals)
    return "Lua", "%]" .. equals .. "%]"
  end,
}
```

`Languages.resolve(label)` accepts a package folder name, language name,
registered syntax or extension without the dot. Set `labels = true` on the
`embeddings` table when using this lookup so the worker receives the label
map. Project text can select only registered packages. Never pass a label
to `require` or execute a source file.

## Decide which symbols belong in the project

The default guest index is private to the open document. This keeps sample
code in documentation out of workspace searches. To expose guest symbols
to other files, list their names in the host package's `definitions.lua`.
Include the alternate base and each guest that should be searchable.

```lua
["embeds"] = { "HTML", "Ruby", "JavaScript", "CSS" },
```

The project worker can now find embedded declarations in unopened files
when scanning those languages. Each language has its own records for the
same path in [the shared database](database.md). Saving updates existing
sessions. Changes to unsaved text remain in the editor. `include` separately
controls which library definitions a package imports.

Restart the editor after editing rule code. Use **Rebuild Index** with the
caret in each affected language to refresh existing project entries.

## Share names with another language

Given this markup in a project file, type `.card-` in a stylesheet to
complete `.card-title` or `#sid` to complete `#sidebar`.

```html
<section id="sidebar" class="card">
  <header class="card-title"><button id="dismiss" class="close"></button></header>
  <nav class="links"></nav>
</section>
<form><input class="search"></form>
```

CSS and Sass (including SCSS) can use names from HTML and templates
that follow its element rules, even if the page has no stylesheet of
its own. This also works in an embedded stylesheet. An unsaved edit
takes precedence over the saved attributes. The caret inside the
attribute still uses the host language.

SLP splits [HTML class lists](https://html.spec.whatwg.org/multipage/dom.html#classes)
on whitespace and treats each ID as a single name. It preserves spelling
and offers static names that can be used as [CSS identifiers](https://www.w3.org/TR/css-syntax-3/#would-start-an-identifier)
without escapes. It skips names that depend on evaluating a template.
For a simple class or ID, a stylesheet declaration takes priority over
a markup attribute. The Symbols panel keeps one entry per HTML element.

### Complete a selector inside a parent

SLP uses the [selector combinators](https://www.w3.org/TR/selectors-4/#combinators)
to narrow the choices. In the example above, try these prefixes.

| Before the caret | Suggestions |
| --- | --- |
| `#sidebar` followed by a space | `button`, `header`, `nav` |
| `#sidebar .` | `card-title`, `close`, `links` |
| `#sidebar > .` | `card-title`, `links` |
| `#sidebar #` | `dismiss` |
| `#sidebar header > button.` | `close` |
| `#sidebar .card-title + .` | `links` |

The first selector uses the current document when it matches there.
Otherwise SLP combines matching templates from the project.
Each following step must match within the same file. A known parent
with no matching children produces no SLP suggestions. For
these scoped selectors **Go to Definition** targets the matching
markup, even when another element uses the same class earlier.

The hierarchy follows explicit source tags. It cannot see generated
elements or decide which branch of a template will render. If the first
selector is unknown, class and ID completion can fall back to project
names. The matcher skips pseudo-selectors while following a known parent.
For example, `#panel:not(.hidden) > .` uses the children of `#panel` and
does not try to evaluate the visibility condition.
Large cross-file lookups use [bounded queries](database.md#grouped-names).

### Complete pseudo-selectors

CSS, SCSS, indented Sass and embedded styles share the CSS library.
Type `:` to see [pseudo-classes](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Selectors/Pseudo-classes)
or a second colon for [pseudo-elements](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Selectors/Pseudo-elements).
The list uses the double-colon spelling for elements such as `::before`.
Try `button:focus-v`, `li:nth-ch` or `.card:hover::af`. The description
shows the selector syntax. Accepting a functional selector inserts
parentheses and puts the caret inside. Existing arguments are preserved.
Simple forms such as `:host` also show an example of the functional form.

Suggestions include vendor extensions. Type a prefix such as `::-webkit-`
to narrow the list. This is a spelling lookup, so an entry can appear
even if it cannot match a particular element or browser.
In a declaration, `color:` continues to offer property values.

### Complete attribute selectors

In CSS, Sass and SCSS, type `[` to see attributes of matching elements.
Use a space after a name to choose a comparison operator. After the
operator, start a quoted value or type an identifier. With this markup,

```html
<form id="search">
  <input class="box wide" type="text" aria-label="Find items" disabled>
  <input class="action" type="submit" data-action="search">
</form>
```

the following completions are available in a stylesheet or a `<style>`
block.

| Before the caret | Suggestions |
| --- | --- |
| `#search input[da` | `data-action` |
| `#search input[type="` | `text`, `submit` |
| `#search input[disabled][type=` | `text` |
| `#search input[class~="` | `action`, `box`, `wide` |
| `#search input[type="submit"].` | `action` |
| `#search input[aria-label=Fi` | `"Find items"` with quotes added on acceptance |

[Attribute comparisons](https://www.w3.org/TR/selectors-4/#attribute-selectors)
include exact matches (`=`), words (`~=`), hyphen-separated prefixes
(`|=`), prefixes (`^=`), suffixes (`$=`) and substrings (`*=`).
Try `a[href$=".p` for a link ending in `.pdf`. After a value and a space,
choose `i` for ASCII case-insensitive matching or `s` for case-sensitive
matching. Without a flag the rules use the
[HTML case defaults](https://html.spec.whatwg.org/multipage/semantics-other.html#case-sensitivity-of-selectors).
Accepting a value preserves existing quotes and escapes the delimiter
when needed. **Go to Definition** on a matched name or value locates
the corresponding attribute in the template.

When the selector has no known starting element and no project suggestions
match, SLP can use the HTML catalog for standard attributes and
enumerated values. A known parent keeps results limited to its markup.
Names include Boolean attributes, `data-*` and `aria-*`. Value suggestions
use static, single-line literals up to 256 bytes. They exclude embedded
expressions, inline code and multiline values. The lookup uses source
text and does not evaluate templates or decode HTML entities.

To contribute names from a new host, call the [`offer` callback](rules.md#embedded-languages)
from its embedding scanner. List project-visible targets in `embeds`.
Use **Rebuild Index** with the caret in the target language to include
attributes in files indexed before this feature was installed.

## Test a new package

Add a positive and negative case to [tests/embedding.lua](../tests/embedding.lua).
The `¦` marker identifies the caret. Check both sides of each delimiter,
escaped or commented examples, adjacent regions, a truncated last region
and non-ASCII text before a symbol. The test compares streaming worker
output with the live document view. Test real acceptance and jumps in
[tests/editor.lua](../tests/editor.lua). Follow the [isolated test setup](testing.md).
