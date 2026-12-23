// Package importer provides access to export data importers.
package importer // import "go/importer"

// A Lookup function returns a reader to access package data for a given import path, or an error if no matching package is found.
type Lookup struct{}

// ForCompiler returns an Importer for importing from installed packages for the compilers "gc" and "gccgo", or for importing directly from the source if the compiler argument is "source". In this latter case, importing may fail under circumstances where the exported API is not entirely defined in pure Go source code (if the package API depends on cgo-defined entities, the type checker won't have access to those).
func ForCompiler(fset *token.FileSet, compiler string, lookup Lookup) types.Importer

// For calls [ForCompiler] with a new FileSet.
func For(compiler string, lookup Lookup) types.Importer

// Default returns an Importer for the compiler that built the running binary. If available, the result implements [types.ImporterFrom].
func Default() types.Importer
