// Package template (html/template) implements data-driven templates for generating HTML output safe against code injection.
package template // import "html/template"

// CSS encapsulates known safe content that matches any of: 1. The CSS3 stylesheet production, such as `p { color: purple }`. 2. The CSS3 rule production, such as `a[href=~"https:"].foo#bar`. 3. CSS3 declaration productions, such as `color: red; margin: 2px`. 4. The CSS3 value production, such as `rgba(0, 0, 255, 127)`. See https://www.w3.org/TR/css3-syntax/#parsing and https://web.archive.org/web/20090211114933/http://w3.org/TR/css3-syntax#style
type CSS struct{}

// HTML encapsulates a known safe HTML document fragment. It should not be used for HTML from a third-party, or HTML with unclosed tags or comments. The outputs of a sound HTML sanitizer and a template escaped by this package are fine for use with HTML.
type HTML struct{}

// HTMLAttr encapsulates an HTML attribute from a trusted source, for example, ` dir="ltr"`.
type HTMLAttr struct{}

// JS encapsulates a known safe EcmaScript5 Expression, for example, `(x + y * z())`. Template authors are responsible for ensuring that typed expressions do not break the intended precedence and that there is no statement/expression ambiguity as when passing an expression like "{ foo: bar() }\n['foo']()", which is both a valid Expression and a valid Program with a very different meaning.
type JS struct{}

// JSStr encapsulates a sequence of characters meant to be embedded between quotes in a JavaScript expression. The string must match a series of StringCharacters: StringCharacter :: SourceCharacter but not `\` or LineTerminator | EscapeSequence Note that LineContinuations are not allowed. JSStr("foo\\nbar") is fine, but JSStr("foo\\\nbar") is not.
type JSStr struct{}

// URL encapsulates a known safe URL or URL substring (see RFC 3986). A URL like `javascript:checkThatFormNotEditedBeforeLeavingPage()` from a trusted source should go in the page, but by default dynamic `javascript:` URLs are filtered out since they are a frequently exploited injection vector.
type URL struct{}

// Srcset encapsulates a known safe srcset attribute (see https://w3c.github.io/html/semantics-embedded-content.html#element-attrdef-img-srcset).
type Srcset struct{}

// Error describes a problem encountered during template Escaping.
type Error struct{}

  // ErrorCode describes the kind of error.
  ErrorCode ErrorCode

  // Node is the node that caused the problem, if known. If not nil, it overrides Name and Line.
  Node parse.Node

  // Name is the name of the template in which the error was encountered.
  Name string

  // Line is the line number of the error in the template source or 0.
  Line int

  // Description is a human-readable description of the problem.
  Description string

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v Error) Error() string

// ErrorCode is a code for a kind of error.
type ErrorCode struct{}

// OK indicates the lack of an error.
const OK ErrorCode

// ErrAmbigContext: "... appears in an ambiguous context within a URL" Example: <a href=" {{if .C}} /path/ {{else}} /search?q= {{end}} {{.X}} "> Discussion: {{.X}} is in an ambiguous URL context since, depending on {{.C}}, it may be either a URL suffix or a query parameter. Moving {{.X}} into the condition removes the ambiguity: <a href="{{if .C}}/path/{{.X}}{{else}}/search?q={{.X}}">
const ErrAmbigContext ErrorCode

// ErrBadHTML: "expected space, attr name, or end of tag, but got ...", "... in unquoted attr", "... in attribute name" Example: <a href = /search?q=foo> <href=foo> <form na<e=...> <option selected< Discussion: This is often due to a typo in an HTML element, but some runes are banned in tag names, attribute names, and unquoted attribute values because they can tickle parser ambiguities. Quoting all attributes is the best policy.
const ErrBadHTML ErrorCode

// ErrBranchEnd: "{{if}} branches end in different contexts" Examples: {{if .C}}<a href="{{end}}{{.X}} <script {{with .T}}type="{{.}}"{{end}}> Discussion: Package html/template statically examines each path through an {{if}}, {{range}}, or {{with}} to escape any following pipelines. The first example is ambiguous since {{.X}} might be an HTML text node, or a URL prefix in an HTML attribute. The context of {{.X}} is used to figure out how to escape it, but that context depends on the run-time value of {{.C}} which is not statically known. The second example is ambiguous as the script type attribute can change the type of escaping needed for the script contents.
const ErrBranchEnd ErrorCode

// ErrEndContext: "... ends in a non-text context: ..." Examples: <div <div title="no close quote> <script>f() Discussion: Executed templates should produce a DocumentFragment of HTML. Templates that end without closing tags will trigger this error. Templates that should not be used in an HTML context or that produce incomplete Fragments should not be executed directly.
const ErrEndContext ErrorCode

// ErrNoSuchTemplate: "no such template ..." Examples: {{define "main"}}<div {{template "attrs"}}>{{end}} {{define "attrs"}}href="{{.URL}}"{{end}} Discussion: Package html/template looks through template calls to compute the context. Here the {{.URL}} in "attrs" must be treated as a URL when called from "main", but you will get this error if "attrs" is not defined when "main" is parsed.
const ErrNoSuchTemplate ErrorCode

// ErrOutputContext: "cannot compute output context for template ..." Examples: {{define "t"}}{{if .T}}{{template "t" .T}}{{end}}{{.H}}",{{end}} Discussion: A recursive template does not end in the same context in which it starts, and a reliable output context cannot be computed. Look for typos in the named template. If the template should not be called in the named start context, look for calls to that template in unexpected contexts. Maybe refactor recursive templates to not be recursive.
const ErrOutputContext ErrorCode

// ErrPartialCharset: "unfinished JS regexp charset in ..." Example: <script>var pattern = /foo[{{.Chars}}]/</script> Discussion: Package html/template does not support interpolation into regular expression literal character sets.
const ErrPartialCharset ErrorCode

// ErrPartialEscape: "unfinished escape sequence in ..." Example: <script>alert("\{{.X}}")</script> Discussion: Package html/template does not support actions following a backslash. This is usually an error and there are better solutions; for example <script>alert("{{.X}}")</script> should work, and if {{.X}} is a partial escape sequence such as "xA0", mark the whole sequence as safe content: JSStr(`\xA0`)
const ErrPartialEscape ErrorCode

// ErrRangeLoopReentry: "on range loop re-entry: ..." Example: <script>var x = [{{range .}}'{{.}},{{end}}]</script> Discussion: If an iteration through a range would cause it to end in a different context than an earlier pass, there is no single context. In the example, there is missing a quote, so it is not clear whether {{.}} is meant to be inside a JS string or in a JS value context. The second iteration would produce something like
const ErrRangeLoopReentry ErrorCode

// ErrSlashAmbig: '/' could start a division or regexp. Example: <script> {{if .C}}var x = 1{{end}} /-{{.N}}/i.test(x) ? doThis : doThat(); </script> Discussion: The example above could produce `var x = 1/-2/i.test(s)...` in which the first '/' is a mathematical division operator or it could produce `/-2/i.test(s)` in which the first '/' starts a regexp literal. Look for missing semicolons inside branches, and maybe add parentheses to make it clear which interpretation you intend.
const ErrSlashAmbig ErrorCode

// ErrPredefinedEscaper: "predefined escaper ... disallowed in template" Example: <div class={{. | html}}>Hello<div> Discussion: Package html/template already contextually escapes all pipelines to produce HTML output safe against code injection. Manually escaping pipeline output using the predefined escapers "html" or "urlquery" is unnecessary, and may affect the correctness or safety of the escaped pipeline output in Go 1.8 and earlier.
const ErrPredefinedEscaper ErrorCode

// ErrJSTemplate: "... appears in a JS template literal" Example: <script>var tmpl = `{{.Interp}}`</script> Discussion: Package html/template does not support actions inside of JS template literals.
const ErrJSTemplate ErrorCode

// HTMLEscape writes to w the escaped HTML equivalent of the plain text data b.
func HTMLEscape(w io.Writer, b []byte)

// HTMLEscapeString returns the escaped HTML equivalent of the plain text data s.
func HTMLEscapeString(s string) string

// HTMLEscaper returns the escaped HTML equivalent of the textual representation of its arguments.
func HTMLEscaper(args ...any) string

// JSEscape writes to w the escaped JavaScript equivalent of the plain text data b.
func JSEscape(w io.Writer, b []byte)

// JSEscapeString returns the escaped JavaScript equivalent of the plain text data s.
func JSEscapeString(s string) string

// JSEscaper returns the escaped JavaScript equivalent of the textual representation of its arguments.
func JSEscaper(args ...any) string

// URLQueryEscaper returns the escaped value of the textual representation of its arguments in a form suitable for embedding in a URL query.
func URLQueryEscaper(args ...any) string

// Template is a specialized Template from "text/template" that produces a safe HTML document fragment.
type Template struct{}

  // The underlying template's parse tree, updated to be HTML-safe after the first execution.
  Tree *parse.Tree

  // Templates returns a slice of the templates associated with t, including t itself.
  func (v Template) Templates() []*Template

  // Option sets options for the template. Options are described by strings, either a simple string or "key=value". There can be at most one equals sign in an option string. If the option string is unrecognized or otherwise invalid, Option panics.
  func (v Template) Option(opt ...string) *Template

  // Execute applies a parsed template to the specified data object, writing the output to wr. If an error occurs executing the template or writing its output, execution stops, but partial results may already have been written to the output writer. A template may be executed safely in parallel, although if parallel executions share a Writer the output may be interleaved.
  func (v Template) Execute(wr io.Writer, data any) error

  // ExecuteTemplate applies the template associated with t that has the given name to the specified data object and writes the output to wr. If an error occurs executing the template or writing its output, execution stops, but partial results may already have been written to the output writer. A template may be executed safely in parallel, although if parallel executions share a Writer the output may be interleaved.
  func (v Template) ExecuteTemplate(wr io.Writer, name string, data any) error

  // DefinedTemplates returns a string listing the defined templates, prefixed by the string "; defined templates are: ". If there are none, it returns the empty string. Used to generate an error message.
  func (v Template) DefinedTemplates() string

  // Parse parses text as a template body for t. Named template definitions ({{define ...}} or {{block ...}} statements) in text define additional templates associated with t and are removed from the definition of t itself.
  func (v Template) Parse(text string) (*Template, error)

  // AddParseTree creates a new template with the name and parse tree and associates it with t.
  func (v Template) AddParseTree(name string, tree *parse.Tree) (*Template, error)

  // Clone returns a duplicate of the template, including all associated templates. The actual representation is not copied, but the name space of associated templates is, so further calls to [Template.Parse] in the copy will add templates to the copy but not to the original. [Template.Clone] can be used to prepare common templates and use them with variant definitions for other templates by adding the variants after the clone is made.
  func (v Template) Clone() (*Template, error)

  // New allocates a new HTML template associated with the given one and with the same delimiters. The association, which is transitive, allows one template to invoke another with a {{template}} action.
  func (v Template) New(name string) *Template

  // Name returns the name of the template.
  func (v Template) Name() string

  // Funcs adds the elements of the argument map to the template's function map. Any function used in the template must be added before the template is parsed. Funcs may be called more than once, including after parsing (for example, after [Template.Clone]), to replace a function of the same name; the replacement is used when the template is executed. It panics if a value in the map is not a function with appropriate return type. The return value is the template, so calls can be chained.
  func (v Template) Funcs(funcMap FuncMap) *Template

  // Delims sets the action delimiters to the specified strings, to be used in subsequent calls to [Template.Parse], [ParseFiles], or [ParseGlob]. Nested template definitions will inherit the settings. An empty delimiter stands for the corresponding default: {{ or }}. The return value is the template, so calls can be chained.
  func (v Template) Delims(left, right string) *Template

  // Lookup returns the template with the given name that is associated with t, or nil if there is no such template.
  func (v Template) Lookup(name string) *Template

  // ParseFiles parses the named files and associates the resulting templates with t. If an error occurs, parsing stops and the returned template is nil; otherwise it is t. There must be at least one file.
  func (v Template) ParseFiles(filenames ...string) (*Template, error)

  // ParseGlob parses the template definitions in the files identified by the pattern and associates the resulting templates with t. The files are matched according to the semantics of filepath.Match, and the pattern must match at least one file. ParseGlob is equivalent to calling t.ParseFiles with the list of files matched by the pattern.
  func (v Template) ParseGlob(pattern string) (*Template, error)

  // ParseFS is like [Template.ParseFiles] or [Template.ParseGlob] but reads from the file system fs instead of the host operating system's file system. It accepts a list of glob patterns. (Note that most file names serve as glob patterns matching only themselves.)
  func (v Template) ParseFS(fs fs.FS, patterns ...string) (*Template, error)

// New allocates a new HTML template with the given name.
func New(name string) *Template

// Func map representation used by `html/template`. Pass to `template.Template.Funcs()`.
type FuncMap struct{}

// Must is a helper that wraps a call to a function returning ([*Template], error) and panics if the error is non-nil. It is intended for use in variable initializations such as
func Must(t *Template, err error) *Template

// ParseFiles creates a new [Template] and parses the template definitions from the named files. The returned template's name will have the (base) name and (parsed) contents of the first file. There must be at least one file. If an error occurs, parsing stops and the returned [*Template] is nil.
func ParseFiles(filenames ...string) (*Template, error)

// ParseGlob creates a new [Template] and parses the template definitions from the files identified by the pattern. The files are matched according to the semantics of filepath.Match, and the pattern must match at least one file. The returned template will have the (base) name and (parsed) contents of the first file matched by the pattern. ParseGlob is equivalent to calling [ParseFiles] with the list of files matched by the pattern.
func ParseGlob(pattern string) (*Template, error)

// IsTrue reports whether the value is 'true', in the sense of not the zero of its type, and whether the value has a meaningful truth value. This is the definition of truth used by if and other such actions.
func IsTrue(val any) (truth, ok bool)

// ParseFS is like [ParseFiles] or [ParseGlob] but reads from the file system fs instead of the host operating system's file system. It accepts a list of glob patterns. (Note that most file names serve as glob patterns matching only themselves.)
func ParseFS(fs fs.FS, patterns ...string) (*Template, error)
