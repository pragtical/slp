// Package doc extracts source code documentation from a Go AST.
package doc // import "go/doc"

// ToHTML converts comment text to formatted HTML.
func ToHTML(w io.Writer, text string, words map[string]string)

// ToText converts comment text to formatted text.
func ToText(w io.Writer, text string, prefix, codePrefix string, width int)

// Package is the documentation for an entire package.
type Package struct{}

  // Doc recorded by `Package`. Access this field on the doc package’s `Package` value.
  Doc string

  // Name recorded by `Package`. Access this field on the doc package’s `Package` value.
  Name string

  // Import path recorded by `Package`. Access this field on the doc package’s `Package` value.
  ImportPath string

  // Imports recorded by `Package`. The slice preserves the order of the entries.
  Imports []string

  // Filenames recorded by `Package`. The slice preserves the order of the entries.
  Filenames []string

  // Notes recorded by `Package`. Access this field on the doc package’s `Package` value.
  Notes map[string][]*Note

  // Deprecated: For backward compatibility Bugs is still populated, but all new code should use Notes instead.
  Bugs []string

  // declarations
  Consts []*Value

  // Types recorded by `Package`. The slice preserves the order of the entries.
  Types []*Type

  // Vars recorded by `Package`. The slice preserves the order of the entries.
  Vars []*Value

  // Funcs recorded by `Package`. The slice preserves the order of the entries.
  Funcs []*Func

  // Examples is a sorted list of examples associated with the package. Examples are extracted from _test.go files provided to NewFromFiles.
  Examples []*Example

  // Parser returns a doc comment parser configured for parsing doc comments from package p. Each call returns a new parser, so that the caller may customize it before use.
  func (v Package) Parser() *comment.Parser

  // Printer returns a doc comment printer configured for printing doc comments from package p. Each call returns a new printer, so that the caller may customize it before use.
  func (v Package) Printer() *comment.Printer

  // HTML returns formatted HTML for the doc comment text.
  func (v Package) HTML(text string) []byte

  // Markdown returns formatted Markdown for the doc comment text.
  func (v Package) Markdown(text string) []byte

  // Text returns formatted text for the doc comment text, wrapped to 80 Unicode code points and using tabs for code block indentation.
  func (v Package) Text(text string) []byte

  // Filter eliminates documentation for names that don't pass through the filter f. TODO(gri): Recognize "Type.Method" as a name.
  func (v Package) Filter(f Filter)

  // Synopsis returns a cleaned version of the first sentence in text. That sentence ends after the first period followed by space and not preceded by exactly one uppercase letter, or at the first paragraph break. The result string has no \n, \r, or \t characters and uses only single spaces between words. If text starts with any of the [IllegalPrefixes], the result is the empty string.
  func (v Package) Synopsis(text string) string

// Value is the documentation for a (possibly grouped) var or const declaration.
type Value struct{}

  // Doc recorded by `Value`. Access this field on the doc package’s `Value` value.
  Doc string

  // var or const names in declaration order
  Names []string

  // Decl recorded by `Value`. Can be nil when the corresponding information is absent.
  Decl *ast.GenDecl

// Type is the documentation for a type declaration.
type Type struct{}

  // Doc recorded by `Type`. Access this field on the doc package’s `Type` value.
  Doc string

  // Name recorded by `Type`. Access this field on the doc package’s `Type` value.
  Name string

  // Decl recorded by `Type`. Can be nil when the corresponding information is absent.
  Decl *ast.GenDecl

  // associated declarations
  Consts []*Value

  // sorted list of variables of (mostly) this type
  Vars []*Value

  // sorted list of functions returning this type
  Funcs []*Func

  // sorted list of methods (including embedded ones) of this type
  Methods []*Func

  // Examples is a sorted list of examples associated with this type. Examples are extracted from _test.go files provided to NewFromFiles.
  Examples []*Example

// Func is the documentation for a func declaration.
type Func struct{}

  // Doc recorded by `Func`. Access this field on the doc package’s `Func` value.
  Doc string

  // Name recorded by `Func`. Access this field on the doc package’s `Func` value.
  Name string

  // Decl recorded by `Func`. Can be nil when the corresponding information is absent.
  Decl *ast.FuncDecl

  // methods (for functions, these fields have the respective zero value)
  Recv string

  // original receiver "T" or "*T"
  Orig string

  // embedding level; 0 means not embedded
  Level int

  // Examples is a sorted list of examples associated with this function or method. Examples are extracted from _test.go files provided to NewFromFiles.
  Examples []*Example

// A Note represents a marked comment starting with "MARKER(uid): note body". Any note with a marker of 2 or more upper case [A-Z] letters and a uid of at least one character is recognized. The ":" following the uid is optional. Notes are collected in the Package.Notes map indexed by the notes marker.
type Note struct{}

  // position range of the comment containing the marker
  Pos token.Pos

  // position range of the comment containing the marker
  End token.Pos

  // uid found with the marker
  UID string

  // note body text
  Body string

// Mode values control the operation of [New] and [NewFromFiles].
type Mode struct{}

// AllDecls says to extract documentation for all package-level declarations, not just exported ones.
const AllDecls Mode

// AllMethods says to show all embedded methods, not just the ones of invisible (unexported) anonymous fields.
const AllMethods Mode

// PreserveAST says to leave the AST unmodified. Originally, pieces of the AST such as function bodies were nil-ed out to save memory in godoc, but not all programs want that behavior.
const PreserveAST Mode

// New computes the package documentation for the given package AST. New takes ownership of the AST pkg and may edit or overwrite it. To have the [Examples] fields populated, use [NewFromFiles] and include the package's _test.go files.
func New(pkg *ast.Package, importPath string, mode Mode) *Package

// NewFromFiles computes documentation for a package.
func NewFromFiles(fset *token.FileSet, files []*ast.File, importPath string, opts ...any) (*Package, error)

// An Example represents an example function found in a test source file.
type Example struct{}

  // name of the item being exemplified (including optional suffix)
  Name string

  // example suffix, without leading '_' (only populated by NewFromFiles)
  Suffix string

  // example function doc string
  Doc string

  // Code recorded by `Example`. Access this field on the doc package’s `Example` value.
  Code ast.Node

  // a whole program version of the example
  Play *ast.File

  // Comments recorded by `Example`. The slice preserves the order of the entries.
  Comments []*ast.CommentGroup

  // expected output
  Output string

  // Unordered recorded by `Example`. Access this field on the doc package’s `Example` value.
  Unordered bool

  // expect empty output
  EmptyOutput bool

  // original source code order
  Order int

// Examples returns the examples found in testFiles, sorted by Name field. The Order fields record the order in which the examples were encountered. The Suffix field is not populated when Examples is called directly, it is only populated by [NewFromFiles] for examples it finds in _test.go files.
func Examples(testFiles ...*ast.File) []*Example

// Filter representation used by `go/doc`. Pass to `doc.Package.Filter()` and `ast.FilterDecl()`.
type Filter struct{}

// IsPredeclared reports whether s is a predeclared identifier.
func IsPredeclared(s string) bool

// Synopsis returns a cleaned version of the first sentence in text.
func Synopsis(text string) string

// IllegalPrefixes is a list of lower-case prefixes that identify a comment as not being a doc comment. This helps to avoid misinterpreting the common mistake of a copyright notice immediately before a package statement as being a doc comment.
var IllegalPrefixes
