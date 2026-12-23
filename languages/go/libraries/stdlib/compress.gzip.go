// Package gzip implements reading and writing of gzip format compressed files, as specified in RFC 1952.
package gzip // import "compress/gzip"

// ErrChecksum is returned when reading GZIP data that has an invalid checksum.
var ErrChecksum

// ErrHeader is returned when reading GZIP data that has an invalid header.
var ErrHeader

// The gzip file stores a header giving metadata about the compressed file. That header is exposed as the fields of the [Writer] and [Reader] structs.
type Header struct{}

  // comment
  Comment string

  // "extra data"
  Extra []byte

  // modification time
  ModTime time.Time

  // file name
  Name string

  // operating system type
  OS byte

// A Reader is an [io.Reader] that can be read to retrieve uncompressed data from a gzip-format compressed file.
type Reader struct{}

  // valid after NewReader or Reader.Reset
  Header Header

  // Reset discards the [Reader] z's state and makes it equivalent to the result of its original state from [NewReader], but reading from r instead. This permits reusing a [Reader] rather than allocating a new one.
  func (v Reader) Reset(r io.Reader) error

  // Multistream controls whether the reader supports multistream files.
  func (v Reader) Multistream(ok bool)

  // Read implements [io.Reader], reading uncompressed bytes from its underlying reader.
  func (v Reader) Read(p []byte) (n int, err error)

  // Close closes the [Reader]. It does not close the underlying reader. In order for the GZIP checksum to be verified, the reader must be fully consumed until the [io.EOF].
  func (v Reader) Close() error

// NewReader creates a new [Reader] reading the given reader. If r does not also implement [io.ByteReader], the decompressor may read more data than necessary from r.
func NewReader(r io.Reader) (*Reader, error)

// These constants are copied from the [flate] package, so that code that imports [compress/gzip] does not also have to import [compress/flate].
const NoCompression

// These constants are copied from the [flate] package, so that code that imports [compress/gzip] does not also have to import [compress/flate].
const BestSpeed

// These constants are copied from the [flate] package, so that code that imports [compress/gzip] does not also have to import [compress/flate].
const BestCompression

// These constants are copied from the [flate] package, so that code that imports [compress/gzip] does not also have to import [compress/flate].
const DefaultCompression

// These constants are copied from the [flate] package, so that code that imports [compress/gzip] does not also have to import [compress/flate].
const HuffmanOnly

// A Writer is an [io.WriteCloser]. Writes to a Writer are compressed and written to w.
type Writer struct{}

  // written at first call to Write, Flush, or Close
  Header Header

  // Reset discards the [Writer] z's state and makes it equivalent to the result of its original state from [NewWriter] or [NewWriterLevel], but writing to w instead. This permits reusing a [Writer] rather than allocating a new one.
  func (v Writer) Reset(w io.Writer)

  // Write writes a compressed form of p to the underlying [io.Writer]. The compressed bytes are not necessarily flushed until the [Writer] is closed.
  func (v Writer) Write(p []byte) (int, error)

  // Flush flushes any pending compressed data to the underlying writer.
  func (v Writer) Flush() error

  // Close closes the [Writer] by flushing any unwritten data to the underlying [io.Writer] and writing the GZIP footer. It does not close the underlying [io.Writer].
  func (v Writer) Close() error

// NewWriter returns a new [Writer]. Writes to the returned writer are compressed and written to w.
func NewWriter(w io.Writer) *Writer

// NewWriterLevel is like [NewWriter] but specifies the compression level instead of assuming [DefaultCompression].
func NewWriterLevel(w io.Writer, level int) (*Writer, error)
