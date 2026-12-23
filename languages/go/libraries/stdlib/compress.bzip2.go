// Package bzip2 implements bzip2 decompression.
package bzip2 // import "compress/bzip2"

// A StructuralError is returned when the bzip2 data is found to be syntactically invalid.
type StructuralError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v StructuralError) Error() string

// NewReader returns an [io.Reader] which decompresses bzip2 data from r. If r does not also implement [io.ByteReader], the decompressor may read more data than necessary from r.
func NewReader(r io.Reader) io.Reader
