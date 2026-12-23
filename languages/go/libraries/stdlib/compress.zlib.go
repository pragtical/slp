// Package zlib implements reading and writing of zlib format compressed data, as specified in RFC 1950.
package zlib // import "compress/zlib"

// ErrChecksum is returned when reading ZLIB data that has an invalid checksum.
var ErrChecksum

// ErrDictionary is returned when reading ZLIB data that has an invalid dictionary.
var ErrDictionary

// ErrHeader is returned when reading ZLIB data that has an invalid header.
var ErrHeader

// Resetter resets a ReadCloser returned by [NewReader] or [NewReaderDict] to switch to a new underlying Reader. This permits reusing a ReadCloser instead of allocating a new one.
type Resetter struct{}

  // Reset discards any buffered data and resets the Resetter as if it was newly initialized with the given reader.
  func (v Resetter) Reset(r io.Reader, dict []byte) error

// NewReader creates a new ReadCloser. Reads from the returned ReadCloser read and decompress data from r. If r does not implement [io.ByteReader], the decompressor may read more data than necessary from r. It is the caller's responsibility to call Close on the ReadCloser when done.
func NewReader(r io.Reader) (io.ReadCloser, error)

// NewReaderDict is like [NewReader] but uses a preset dictionary. NewReaderDict ignores the dictionary if the compressed data does not refer to it. If the compressed data refers to a different dictionary, NewReaderDict returns [ErrDictionary].
func NewReaderDict(r io.Reader, dict []byte) (io.ReadCloser, error)

// These constants are copied from the [flate] package, so that code that imports [compress/zlib] does not also have to import [compress/flate].
const NoCompression

// These constants are copied from the [flate] package, so that code that imports [compress/zlib] does not also have to import [compress/flate].
const BestSpeed

// These constants are copied from the [flate] package, so that code that imports [compress/zlib] does not also have to import [compress/flate].
const BestCompression

// These constants are copied from the [flate] package, so that code that imports [compress/zlib] does not also have to import [compress/flate].
const DefaultCompression

// These constants are copied from the [flate] package, so that code that imports [compress/zlib] does not also have to import [compress/flate].
const HuffmanOnly

// A Writer takes data written to it and writes the compressed form of that data to an underlying writer (see [NewWriter]).
type Writer struct{}

  // Reset clears the state of the [Writer] z such that it is equivalent to its initial state from [NewWriterLevel] or [NewWriterLevelDict], but instead writing to w.
  func (v Writer) Reset(w io.Writer)

  // Write writes a compressed form of p to the underlying [io.Writer]. The compressed bytes are not necessarily flushed until the [Writer] is closed or explicitly flushed.
  func (v Writer) Write(p []byte) (n int, err error)

  // Flush flushes the Writer to its underlying [io.Writer].
  func (v Writer) Flush() error

  // Close closes the Writer, flushing any unwritten data to the underlying [io.Writer], but does not close the underlying io.Writer.
  func (v Writer) Close() error

// NewWriter creates a new [Writer]. Writes to the returned Writer are compressed and written to w.
func NewWriter(w io.Writer) *Writer

// NewWriterLevel is like [NewWriter] but specifies the compression level instead of assuming [DefaultCompression].
func NewWriterLevel(w io.Writer, level int) (*Writer, error)

// NewWriterLevelDict is like [NewWriterLevel] but specifies a dictionary to compress with.
func NewWriterLevelDict(w io.Writer, level int, dict []byte) (*Writer, error)
