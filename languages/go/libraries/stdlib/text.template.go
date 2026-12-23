// Package template implements data-driven templates for generating textual output.
package template // import "text/template"

// ExecError is the custom error type returned when Execute has an error evaluating its template. (If a write error occurs, the actual error is returned; it will not be of type ExecError.)
type ExecError struct{}

  // Name of template.
  Name string

  // Pre-formatted error.
  Err error

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v ExecError) Error() string

  // Return the underlying error so `errors.Is` and `errors.As` can traverse the error chain.
  func (v ExecError) Unwrap() error

// Template is the representation of a parsed template. The *parse.Tree field is exported only for use by [html/template] and should be treated as unexported by all other clients.
type Template struct{}

  // ExecuteTemplate applies the template associated with t that has the given name to the specified data object and writes the output to wr. If an error occurs executing the template or writing its output, execution stops, but partial results may already have been written to the output writer. A template may be executed safely in parallel, although if parallel executions share a Writer the output may be interleaved.
  func (v Template) ExecuteTemplate(wr io.Writer, name string, data any) error

  // Execute applies a parsed template to the specified data object, and writes the output to wr. If an error occurs executing the template or writing its output, execution stops, but partial results may already have been written to the output writer. A template may be executed safely in parallel, although if parallel executions share a Writer the output may be interleaved.
  func (v Template) Execute(wr io.Writer, data any) error

  // DefinedTemplates returns a string listing the defined templates, prefixed by the string "; defined templates are: ". If there are none, it returns the empty string. For generating an error message here and in [html/template].
  func (v Template) DefinedTemplates() string

  // ParseFiles parses the named files and associates the resulting templates with t. If an error occurs, parsing stops and the returned template is nil; otherwise it is t. There must be at least one file. Since the templates created by ParseFiles are named by the base (see [filepath.Base]) names of the argument files, t should usually have the name of one of the (base) names of the files. If it does not, depending on t's contents before calling ParseFiles, t.Execute may fail. In that case use t.ExecuteTemplate to execute a valid template.
  func (v Template) ParseFiles(filenames ...string) (*Template, error)

  // ParseGlob parses the template definitions in the files identified by the pattern and associates the resulting templates with t. The files are matched according to the semantics of [filepath.Match], and the pattern must match at least one file. ParseGlob is equivalent to calling [Template.ParseFiles] with the list of files matched by the pattern.
  func (v Template) ParseGlob(pattern string) (*Template, error)

  // ParseFS is like [Template.ParseFiles] or [Template.ParseGlob] but reads from the file system fsys instead of the host operating system's file system. It accepts a list of glob patterns (see [path.Match]). (Note that most file names serve as glob patterns matching only themselves.)
  func (v Template) ParseFS(fsys fs.FS, patterns ...string) (*Template, error)

  // Option sets options for the template. Options are described by strings, either a simple string or "key=value". There can be at most one equals sign in an option string. If the option string is unrecognized or otherwise invalid, Option panics.
  func (v Template) Option(opt ...string) *Template

  // Embedded field `*parse.Tree`. Access it with `v.Tree` to select this component explicitly.
  Tree *parse.Tree

  // Name returns the name of the template.
  func (v Template) Name() string

  // New allocates a new, undefined template associated with the given one and with the same delimiters. The association, which is transitive, allows one template to invoke another with a {{template}} action.
  func (v Template) New(name string) *Template

  // Clone returns a duplicate of the template, including all associated templates. The actual representation is not copied, but the name space of associated templates is, so further calls to [Template.Parse] in the copy will add templates to the copy but not to the original. Clone can be used to prepare common templates and use them with variant definitions for other templates by adding the variants after the clone is made.
  func (v Template) Clone() (*Template, error)

  // AddParseTree associates the argument parse tree with the template t, giving it the specified name. If the template has not been defined, this tree becomes its definition. If it has been defined and already has that name, the existing definition is replaced; otherwise a new template is created, defined, and returned.
  func (v Template) AddParseTree(name string, tree *parse.Tree) (*Template, error)

  // Templates returns a slice of defined templates associated with t.
  func (v Template) Templates() []*Template

  // Delims sets the action delimiters to the specified strings, to be used in subsequent calls to [Template.Parse], [Template.ParseFiles], or [Template.ParseGlob]. Nested template definitions will inherit the settings. An empty delimiter stands for the corresponding default: {{ or }}. The return value is the template, so calls can be chained.
  func (v Template) Delims(left, right string) *Template

  // Funcs adds the elements of the argument map to the template's function map. Any function used in the template must be added before the template is parsed. Funcs may be called more than once, including after parsing (for example, after [Template.Clone]), to replace a function of the same name; the replacement is used when the template is executed. It panics if a value in the map is not a function with appropriate return type or if the name cannot be used syntactically as a function in a template. The return value is the template, so calls can be chained.
  func (v Template) Funcs(funcMap FuncMap) *Template

  // Lookup returns the template with the given name that is associated with t. It returns nil if there is no such template or the template has no definition.
  func (v Template) Lookup(name string) *Template

  // Parse parses text as a template body for t. Named template definitions ({{define ...}} or {{block ...}} statements) in text define additional templates associated with t and are removed from the definition of t itself.
  func (v Template) Parse(text string) (*Template, error)

// IsTrue reports whether the value is 'true', in the sense of not the zero of its type, and whether the value has a meaningful truth value. This is the definition of truth used by if and other such actions.
func IsTrue(val any) (truth, ok bool)

// FuncMap is the type of the map defining the mapping from names to functions. Each function must have either a single return value, or two return values of which the second has type error. In that case, if the second (error) return value evaluates to non-nil during execution, execution terminates and Execute returns that error.
type FuncMap struct{}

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

// Must is a helper that wraps a call to a function returning ([*Template], error) and panics if the error is non-nil. It is intended for use in variable initializations such as
func Must(t *Template, err error) *Template

// ParseFiles creates a new [Template] and parses the template definitions from the named files. The returned template's name will have the base name and parsed contents of the first file. There must be at least one file. If an error occurs, parsing stops and the returned *Template is nil.
func ParseFiles(filenames ...string) (*Template, error)

// ParseGlob creates a new [Template] and parses the template definitions from the files identified by the pattern. The files are matched according to the semantics of [filepath.Match], and the pattern must match at least one file. The returned template will have the [filepath.Base] name and (parsed) contents of the first file matched by the pattern. ParseGlob is equivalent to calling [ParseFiles] with the list of files matched by the pattern.
func ParseGlob(pattern string) (*Template, error)

// ParseFS is like [Template.ParseFiles] or [Template.ParseGlob] but reads from the file system fsys instead of the host operating system's file system. It accepts a list of glob patterns (see [path.Match]). (Note that most file names serve as glob patterns matching only themselves.)
func ParseFS(fsys fs.FS, patterns ...string) (*Template, error)

// New allocates a new, undefined template with the given name.
func New(name string) *Template
