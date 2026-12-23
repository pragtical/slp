// Package printer implements printing of AST nodes.
package printer // import "go/printer"

// A Mode value is a set of flags (or 0). They control printing.
type Mode struct{}

// do not use a tabwriter; if set, UseSpaces is ignored
const RawFormat Mode

// use tabs for indentation independent of UseSpaces
const TabIndent Mode

// use spaces instead of tabs for alignment
const UseSpaces Mode

// emit //line directives to preserve original source positions
const SourcePos Mode

// A Config node controls the output of Fprint.
type Config struct{}

  // default: 0
  Mode Mode

  // default: 8
  Tabwidth int

  // default: 0 (all code is indented at least by this much)
  Indent int

  // Fprint "pretty-prints" an AST node to output for a given configuration cfg. Position information is interpreted relative to the file set fset. The node type must be *[ast.File], *[CommentedNode], [][ast.Decl], [][ast.Stmt], or assignment-compatible to [ast.Expr], [ast.Decl], [ast.Spec], or [ast.Stmt].
  func (v Config) Fprint(output io.Writer, fset *token.FileSet, node any) error

// A CommentedNode bundles an AST node and corresponding comments. It may be provided as argument to any of the [Fprint] functions.
type CommentedNode struct{}

  // *ast.File, or ast.Expr, ast.Decl, ast.Spec, or ast.Stmt
  Node any

  // Comments recorded by `CommentedNode`. The slice preserves the order of the entries.
  Comments []*ast.CommentGroup

// Fprint "pretty-prints" an AST node to output. It calls [Config.Fprint] with default settings. Note that gofmt uses tabs for indentation but spaces for alignment; use format.Node (package go/format) for output that matches gofmt.
func Fprint(output io.Writer, fset *token.FileSet, node any) error
