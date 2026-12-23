// Package constraint implements parsing and evaluation of build constraint lines.
package constraint // import "go/build/constraint"

// An Expr is a build tag constraint expression. The underlying concrete type is *[AndExpr], *[OrExpr], *[NotExpr], or *[TagExpr].
type Expr struct{}

  // String returns the string form of the expression, using the boolean syntax used in //go:build lines.
  func (v Expr) String() string

  // Eval reports whether the expression evaluates to true. It calls ok(tag) as needed to find out whether a given build tag is satisfied by the current build configuration.
  func (v Expr) Eval(ok func(tag string) bool) bool

// A TagExpr is an [Expr] for the single tag Tag.
type TagExpr struct{}

  // for example, “linux” or “cgo”
  Tag string

  // Returns `ok(x.Tag)`.
  func (v TagExpr) Eval(ok func(tag string) bool) bool

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v TagExpr) String() string

// A NotExpr represents the expression !X (the negation of X).
type NotExpr struct{}

  // X recorded by `NotExpr`. Access this field on the constraint package’s `NotExpr` value.
  X Expr

  // Returns `!x.X.Eval(ok)`.
  func (v NotExpr) Eval(ok func(tag string) bool) bool

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v NotExpr) String() string

// An AndExpr represents the expression X && Y.
type AndExpr struct{}

  // X recorded by `AndExpr`. Access this field on the constraint package’s `AndExpr` value.
  X Expr

  // Y recorded by `AndExpr`. Access this field on the constraint package’s `AndExpr` value.
  Y Expr

  // Eval for `AndExpr`. Returns `bool`.
  func (v AndExpr) Eval(ok func(tag string) bool) bool

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v AndExpr) String() string

// An OrExpr represents the expression X || Y.
type OrExpr struct{}

  // X recorded by `OrExpr`. Access this field on the constraint package’s `OrExpr` value.
  X Expr

  // Y recorded by `OrExpr`. Access this field on the constraint package’s `OrExpr` value.
  Y Expr

  // Eval for `OrExpr`. Returns `bool`.
  func (v OrExpr) Eval(ok func(tag string) bool) bool

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v OrExpr) String() string

// A SyntaxError reports a syntax error in a parsed build expression.
type SyntaxError struct{}

  // byte offset in input where error was detected
  Offset int

  // description of error
  Err string

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v SyntaxError) Error() string

// Parse parses a single build constraint line of the form “//go:build ...” or “// +build ...” and returns the corresponding boolean expression.
func Parse(line string) (Expr, error)

// IsGoBuild reports whether the line of text is a “//go:build” constraint. It only checks the prefix of the text, not that the expression itself parses.
func IsGoBuild(line string) bool

// IsPlusBuild reports whether the line of text is a “// +build” constraint. It only checks the prefix of the text, not that the expression itself parses.
func IsPlusBuild(line string) bool

// PlusBuildLines returns a sequence of “// +build” lines that evaluate to the build expression x. If the expression is too complex to convert directly to “// +build” lines, PlusBuildLines returns an error.
func PlusBuildLines(x Expr) ([]string, error)

// GoVersion returns the minimum Go version implied by a given build expression. If the expression can be satisfied without any Go version tags, GoVersion returns an empty string.
func GoVersion(x Expr) string
