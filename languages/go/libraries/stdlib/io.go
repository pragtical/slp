// Package io provides basic interfaces to I/O primitives.
package io // import "io"

// seek relative to the origin of the file
const SeekStart

// seek relative to the current offset
const SeekCurrent

// seek relative to the end
const SeekEnd

// ErrShortWrite means that a write accepted fewer bytes than requested but failed to return an explicit error.
var ErrShortWrite

// ErrShortBuffer means that a read required a longer buffer than was provided.
var ErrShortBuffer

// EOF is the error returned by Read when no more input is available. (Read must return EOF itself, not an error wrapping EOF, because callers will test for EOF using ==.) Functions should return EOF only to signal a graceful end of input. If the EOF occurs unexpectedly in a structured data stream, the appropriate error is either [ErrUnexpectedEOF] or some other error giving more detail.
var EOF

// ErrUnexpectedEOF means that EOF was encountered in the middle of reading a fixed-size block or data structure.
var ErrUnexpectedEOF

// ErrNoProgress is returned by some clients of a [Reader] when many calls to Read have failed to return any data or error, usually the sign of a broken [Reader] implementation.
var ErrNoProgress

// Reader is the interface that wraps the basic Read method.
type Reader struct{}

  // Read for `Reader`. Check the returned error before using the result.
  func (v Reader) Read(p []byte) (n int, err error)

// Writer is the interface that wraps the basic Write method.
type Writer struct{}

  // Write for `Writer`. Check the returned error before using the result.
  func (v Writer) Write(p []byte) (n int, err error)

// Closer is the interface that wraps the basic Close method.
type Closer struct{}

  // Release the file or stream held by `Closer`. Check the returned error before discarding the handle.
  func (v Closer) Close() error

// Seeker is the interface that wraps the basic Seek method.
type Seeker struct{}

  // Seek for `Seeker`. Check the returned error before using the result.
  func (v Seeker) Seek(offset int64, whence int) (int64, error)

// ReadWriter is the interface that groups the basic Read and Write methods.
type ReadWriter struct{}

// ReadCloser is the interface that groups the basic Read and Close methods.
type ReadCloser struct{}

// WriteCloser is the interface that groups the basic Write and Close methods.
type WriteCloser struct{}

// ReadWriteCloser is the interface that groups the basic Read, Write and Close methods.
type ReadWriteCloser struct{}

// ReadSeeker is the interface that groups the basic Read and Seek methods.
type ReadSeeker struct{}

// ReadSeekCloser is the interface that groups the basic Read, Seek and Close methods.
type ReadSeekCloser struct{}

// WriteSeeker is the interface that groups the basic Write and Seek methods.
type WriteSeeker struct{}

// ReadWriteSeeker is the interface that groups the basic Read, Write and Seek methods.
type ReadWriteSeeker struct{}

// ReaderFrom is the interface that wraps the ReadFrom method.
type ReaderFrom struct{}

  // Read from for `ReaderFrom`. Check the returned error before using the result.
  func (v ReaderFrom) ReadFrom(r Reader) (n int64, err error)

// WriterTo is the interface that wraps the WriteTo method.
type WriterTo struct{}

  // Write to for `WriterTo`. Check the returned error before using the result.
  func (v WriterTo) WriteTo(w Writer) (n int64, err error)

// ReaderAt is the interface that wraps the basic ReadAt method.
type ReaderAt struct{}

  // Read at for `ReaderAt`. Check the returned error before using the result.
  func (v ReaderAt) ReadAt(p []byte, off int64) (n int, err error)

// WriterAt is the interface that wraps the basic WriteAt method.
type WriterAt struct{}

  // Write at for `WriterAt`. Check the returned error before using the result.
  func (v WriterAt) WriteAt(p []byte, off int64) (n int, err error)

// ByteReader is the interface that wraps the ReadByte method.
type ByteReader struct{}

  // Read byte for `ByteReader`. Check the returned error before using the result.
  func (v ByteReader) ReadByte() (byte, error)

// ByteScanner is the interface that adds the UnreadByte method to the basic ReadByte method.
type ByteScanner struct{}

  // Unread byte for `ByteScanner`. Check the returned error before using the result.
  func (v ByteScanner) UnreadByte() error

// ByteWriter is the interface that wraps the WriteByte method.
type ByteWriter struct{}

  // Write byte for `ByteWriter`. Check the returned error before using the result.
  func (v ByteWriter) WriteByte(c byte) error

// RuneReader is the interface that wraps the ReadRune method.
type RuneReader struct{}

  // Read rune for `RuneReader`. Check the returned error before using the result.
  func (v RuneReader) ReadRune() (r rune, size int, err error)

// RuneScanner is the interface that adds the UnreadRune method to the basic ReadRune method.
type RuneScanner struct{}

  // Unread rune for `RuneScanner`. Check the returned error before using the result.
  func (v RuneScanner) UnreadRune() error

// StringWriter is the interface that wraps the WriteString method.
type StringWriter struct{}

  // Write string for `StringWriter`. Check the returned error before using the result.
  func (v StringWriter) WriteString(s string) (n int, err error)

// WriteString writes the contents of the string s to w, which accepts a slice of bytes. If w implements [StringWriter], [StringWriter.WriteString] is invoked directly. Otherwise, [Writer.Write] is called exactly once.
func WriteString(w Writer, s string) (n int, err error)

// ReadAtLeast reads from r into buf until it has read at least min bytes. It returns the number of bytes copied and an error if fewer bytes were read. The error is EOF only if no bytes were read. If an EOF happens after reading fewer than min bytes, ReadAtLeast returns [ErrUnexpectedEOF]. If min is greater than the length of buf, ReadAtLeast returns [ErrShortBuffer]. On return, n >= min if and only if err == nil. If r returns an error having read at least min bytes, the error is dropped.
func ReadAtLeast(r Reader, buf []byte, min int) (n int, err error)

// ReadFull reads exactly len(buf) bytes from r into buf. It returns the number of bytes copied and an error if fewer bytes were read. The error is EOF only if no bytes were read. If an EOF happens after reading some but not all the bytes, ReadFull returns [ErrUnexpectedEOF]. On return, n == len(buf) if and only if err == nil. If r returns an error having read at least len(buf) bytes, the error is dropped.
func ReadFull(r Reader, buf []byte) (n int, err error)

// CopyN copies n bytes (or until an error) from src to dst. It returns the number of bytes copied and the earliest error encountered while copying. On return, written == n if and only if err == nil.
func CopyN(dst Writer, src Reader, n int64) (written int64, err error)

// Copy copies from src to dst until either EOF is reached on src or an error occurs. It returns the number of bytes copied and the first error encountered while copying, if any.
func Copy(dst Writer, src Reader) (written int64, err error)

// CopyBuffer is identical to Copy except that it stages through the provided buffer (if one is required) rather than allocating a temporary one. If buf is nil, one is allocated; otherwise if it has zero length, CopyBuffer panics.
func CopyBuffer(dst Writer, src Reader, buf []byte) (written int64, err error)

// LimitReader returns a Reader that reads from r but stops with EOF after n bytes. The underlying implementation is a *LimitedReader.
func LimitReader(r Reader, n int64) Reader

// A LimitedReader reads from R but limits the amount of data returned to just N bytes. Each call to Read updates N to reflect the new amount remaining. Read returns EOF when N <= 0 or when the underlying R returns EOF.
type LimitedReader struct{}

  // underlying reader
  R Reader

  // max bytes remaining
  N int64

  // Fill the supplied byte slice. Process the returned byte count before handling an error
  // such as `io.EOF`.
  func (v LimitedReader) Read(p []byte) (n int, err error)

// NewSectionReader returns a [SectionReader] that reads from r starting at offset off and stops with EOF after n bytes.
func NewSectionReader(r ReaderAt, off int64, n int64) *SectionReader

// SectionReader implements Read, Seek, and ReadAt on a section of an underlying [ReaderAt].
type SectionReader struct{}

  // Fill the supplied byte slice. Process the returned byte count before handling an error
  // such as `io.EOF`.
  func (v SectionReader) Read(p []byte) (n int, err error)

  // Change the next byte position relative to the start, current position or end. Check the
  // returned absolute position.
  func (v SectionReader) Seek(offset int64, whence int) (int64, error)

  // Read at a byte offset without advancing the shared stream position. Short reads return a
  // non-nil error.
  func (v SectionReader) ReadAt(p []byte, off int64) (n int, err error)

  // Size returns the size of the section in bytes.
  func (v SectionReader) Size() int64

  // Outer returns the underlying [ReaderAt] and offsets for the section.
  func (v SectionReader) Outer() (r ReaderAt, off int64, n int64)

// An OffsetWriter maps writes at offset base to offset base+off in the underlying writer.
type OffsetWriter struct{}

  // Write the byte slice and check both the byte count and returned error.
  func (v OffsetWriter) Write(p []byte) (n int, err error)

  // Write at an absolute byte offset without moving the shared file position.
  func (v OffsetWriter) WriteAt(p []byte, off int64) (n int, err error)

  // Change the next byte position relative to the start, current position or end. Check the
  // returned absolute position.
  func (v OffsetWriter) Seek(offset int64, whence int) (int64, error)

// NewOffsetWriter returns an [OffsetWriter] that writes to w starting at offset off.
func NewOffsetWriter(w WriterAt, off int64) *OffsetWriter

// TeeReader returns a [Reader] that writes to w what it reads from r. All reads from r performed through it are matched with corresponding writes to w. There is no internal buffering - the write must complete before the read completes. Any error encountered while writing is reported as a read error.
func TeeReader(r Reader, w Writer) Reader

// Discard is a [Writer] on which all Write calls succeed without doing anything.
var Discard Writer

// NopCloser returns a [ReadCloser] with a no-op Close method wrapping the provided [Reader] r. If r implements [WriterTo], the returned [ReadCloser] will implement [WriterTo] by forwarding calls to r.
func NopCloser(r Reader) ReadCloser

// ReadAll reads from r until an error or EOF and returns the data it read. A successful call returns err == nil, not err == EOF. Because ReadAll is defined to read from src until EOF, it does not treat an EOF from Read as an error to be reported.
func ReadAll(r Reader) ([]byte, error)

// MultiReader returns a Reader that's the logical concatenation of the provided input readers. They're read sequentially. Once all inputs have returned EOF, Read will return EOF. If any of the readers return a non-nil, non-EOF error, Read will return that error.
func MultiReader(readers ...Reader) Reader

// MultiWriter creates a writer that duplicates its writes to all the provided writers, similar to the Unix tee(1) command.
func MultiWriter(writers ...Writer) Writer

// ErrClosedPipe is the error used for read or write operations on a closed pipe.
var ErrClosedPipe

// A PipeReader is the read half of a pipe.
type PipeReader struct{}

  // Read implements the standard Read interface: it reads data from the pipe, blocking until a writer arrives or the write end is closed. If the write end is closed with an error, that error is returned as err; otherwise err is EOF.
  func (v PipeReader) Read(data []byte) (n int, err error)

  // Close closes the reader; subsequent writes to the write half of the pipe will return the error [ErrClosedPipe].
  func (v PipeReader) Close() error

  // CloseWithError closes the reader; subsequent writes to the write half of the pipe will return the error err.
  func (v PipeReader) CloseWithError(err error) error

// A PipeWriter is the write half of a pipe.
type PipeWriter struct{}

  // Write implements the standard Write interface: it writes data to the pipe, blocking until one or more readers have consumed all the data or the read end is closed. If the read end is closed with an error, that err is returned as err; otherwise err is [ErrClosedPipe].
  func (v PipeWriter) Write(data []byte) (n int, err error)

  // Close closes the writer; subsequent reads from the read half of the pipe will return no bytes and EOF.
  func (v PipeWriter) Close() error

  // CloseWithError closes the writer; subsequent reads from the read half of the pipe will return no bytes and the error err, or EOF if err is nil.
  func (v PipeWriter) CloseWithError(err error) error

// Pipe creates a synchronous in-memory pipe. It can be used to connect code expecting an [io.Reader] with code expecting an [io.Writer].
func Pipe() (*PipeReader, *PipeWriter)
