// Package parser implements a parser for Go source files.
package parser // import "go/parser"

// A Mode value is a set of flags (or 0). They control the amount of source code parsed and other optional parser functionality.
type Mode struct{}

// stop parsing after package clause
const PackageClauseOnly Mode

// stop parsing after import declarations
const ImportsOnly Mode

// parse comments and add them to AST
const ParseComments Mode

// print a trace of parsed productions
const Trace Mode

// report declaration errors
const DeclarationErrors Mode

// same as AllErrors, for backward-compatibility
const SpuriousErrors Mode

// skip deprecated identifier resolution; see ParseFile
const SkipObjectResolution Mode

// report all errors (not just the first 10 on different lines)
const AllErrors

// ParseFile parses the source code of a single Go source file and returns the corresponding [ast.File] node. The source code may be provided via the filename of the source file, or via the src parameter.
func ParseFile(fset *token.FileSet, filename string, src any, mode Mode) (f *ast.File, err error)

// ParseDir calls [ParseFile] for all files with names ending in ".go" in the directory specified by path and returns a map of package name -> package AST with all the packages found.
func ParseDir(fset *token.FileSet, path string, filter func(fs.FileInfo) bool, mode Mode) (pkgs map[string]*ast.Package, first error)

// ParseExprFrom is a convenience function for parsing an expression. The arguments have the same meaning as for [ParseFile], but the source must be a valid Go (type or value) expression. Specifically, fset must not be nil.
func ParseExprFrom(fset *token.FileSet, filename string, src any, mode Mode) (expr ast.Expr, err error)

// ParseExpr is a convenience function for obtaining the AST of an expression x. The position information recorded in the AST is undefined. The filename used in error messages is the empty string.
func ParseExpr(x string) (ast.Expr, error)
