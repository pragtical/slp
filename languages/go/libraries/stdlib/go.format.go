// Package format implements standard formatting of Go source.
package format // import "go/format"

// Node formats node in canonical gofmt style and writes the result to dst.
func Node(dst io.Writer, fset *token.FileSet, node any) error

// Source formats src in canonical gofmt style and returns the result or an (I/O or syntax) error. src is expected to be a syntactically correct Go source file, or a list of Go declarations or statements.
func Source(src []byte) ([]byte, error)
