// Package flate implements the DEFLATE compressed data format, described in RFC 1951.
package flate // import "compress/flate"

// No compression identifier in `compress/flate`. Refer to it as `flate.NoCompression` in comparisons.
const NoCompression

// Best speed identifier in `compress/flate`. Refer to it as `flate.BestSpeed` in comparisons.
const BestSpeed

// Best compression identifier in `compress/flate`. Refer to it as `flate.BestCompression` in comparisons.
const BestCompression

// Default compression identifier in `compress/flate`. Refer to it as `flate.DefaultCompression` in comparisons.
const DefaultCompression

// HuffmanOnly disables Lempel-Ziv match searching and only performs Huffman entropy encoding. This mode is useful in compressing data that has already been compressed with an LZ style algorithm (e.g. Snappy or LZ4) that lacks an entropy encoder. Compression gains are achieved when certain bytes in the input stream occur more frequently than others.
const HuffmanOnly

// NewWriter returns a new [Writer] compressing data at the given level. Following zlib, levels range from 1 ([BestSpeed]) to 9 ([BestCompression]); higher levels typically run slower but compress more. Level 0 ([NoCompression]) does not attempt any compression; it only adds the necessary DEFLATE framing. Level -1 ([DefaultCompression]) uses the default compression level. Level -2 ([HuffmanOnly]) will use Huffman compression only, giving a very fast compression for all types of input, but sacrificing considerable compression efficiency.
func NewWriter(w io.Writer, level int) (*Writer, error)

// NewWriterDict is like [NewWriter] but initializes the new [Writer] with a preset dictionary. The returned [Writer] behaves as if the dictionary had been written to it without producing any compressed output. The compressed data written to w can only be decompressed by a reader initialized with the same dictionary (see [NewReaderDict]).
func NewWriterDict(w io.Writer, level int, dict []byte) (*Writer, error)

// A Writer takes data written to it and writes the compressed form of that data to an underlying writer (see [NewWriter]).
type Writer struct{}

  // Write writes data to w, which will eventually write the compressed form of data to its underlying writer.
  func (v Writer) Write(data []byte) (n int, err error)

  // Flush flushes any pending data to the underlying writer. It is useful mainly in compressed network protocols, to ensure that a remote reader has enough data to reconstruct a packet. Flush does not return until the data has been written. Calling Flush when there is no pending data still causes the [Writer] to emit a sync marker of at least 4 bytes. If the underlying writer returns an error, Flush returns that error.
  func (v Writer) Flush() error

  // Close flushes and closes the writer.
  func (v Writer) Close() error

  // Reset discards the writer's state and makes it equivalent to the result of NewWriter or NewWriterDict called with dst and w's level and dictionary.
  func (v Writer) Reset(dst io.Writer)

// A CorruptInputError reports the presence of corrupt input at a given offset.
type CorruptInputError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v CorruptInputError) Error() string

// An InternalError reports an error in the flate code itself.
type InternalError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v InternalError) Error() string

// A ReadError reports an error encountered while reading input.
type ReadError struct{}

  // byte offset where error occurred
  Offset int64

  // error returned by underlying Read
  Err error

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v ReadError) Error() string

// A WriteError reports an error encountered while writing output.
type WriteError struct{}

  // byte offset where error occurred
  Offset int64

  // error returned by underlying Write
  Err error

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v WriteError) Error() string

// Resetter resets a ReadCloser returned by [NewReader] or [NewReaderDict] to switch to a new underlying [Reader]. This permits reusing a ReadCloser instead of allocating a new one.
type Resetter struct{}

  // Reset discards any buffered data and resets the Resetter as if it was newly initialized with the given reader.
  func (v Resetter) Reset(r io.Reader, dict []byte) error

// The actual read interface needed by [NewReader]. If the passed in [io.Reader] does not also have ReadByte, the [NewReader] will introduce its own buffering.
type Reader struct{}

// NewReader returns a new ReadCloser that can be used to read the uncompressed version of r. If r does not also implement [io.ByteReader], the decompressor may read more data than necessary from r. The reader returns [io.EOF] after the final block in the DEFLATE stream has been encountered. Any trailing data after the final block is ignored.
func NewReader(r io.Reader) io.ReadCloser

// NewReaderDict is like [NewReader] but initializes the reader with a preset dictionary. The returned reader behaves as if the uncompressed data stream started with the given dictionary, which has already been read. NewReaderDict is typically used to read data compressed by [NewWriterDict].
func NewReaderDict(r io.Reader, dict []byte) io.ReadCloser
