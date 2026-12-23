// Package bufio implements buffered I/O. It wraps an io.Reader or io.Writer object, creating another object (Reader or Writer) that also implements the interface but provides buffering and some help for textual I/O.
package bufio // import "bufio"

// Returned by `UnreadByte` when no successful read immediately precedes it.
var ErrInvalidUnreadByte

// Returned by `UnreadRune` unless the last successful read was `ReadRune`.
var ErrInvalidUnreadRune

// The reader filled its buffer before finding the delimiter or satisfying the requested peek length.
var ErrBufferFull

// Indicates an invalid request to process a negative byte count.
var ErrNegativeCount

// Reader implements buffering for an io.Reader object. A new Reader is created by calling [NewReader] or [NewReaderSize]; alternatively the zero value of a Reader may be used after calling [Reader.Reset] on it.
type Reader struct{}

  // Size returns the size of the underlying buffer in bytes.
  func (v Reader) Size() int

  // Reset discards any buffered data, resets all state, and switches the buffered reader to read from r. Calling Reset on the zero value of [Reader] initializes the internal buffer to the default size. Calling b.Reset(b) (that is, resetting a [Reader] to itself) does nothing.
  func (v Reader) Reset(r io.Reader)

  // Peek returns the next n bytes without advancing the reader. The bytes stop being valid at the next read call. If necessary, Peek will read more bytes into the buffer in order to make n bytes available. If Peek returns fewer than n bytes, it also returns an error explaining why the read is short. The error is [ErrBufferFull] if n is larger than b's buffer size.
  func (v Reader) Peek(n int) ([]byte, error)

  // Discard skips the next n bytes, returning the number of bytes discarded.
  func (v Reader) Discard(n int) (discarded int, err error)

  // Read reads data into p. It returns the number of bytes read into p. The bytes are taken from at most one Read on the underlying [Reader], hence n may be less than len(p). To read exactly len(p) bytes, use io.ReadFull(b, p). If the underlying [Reader] can return a non-zero count with io.EOF, then this Read method can do so as well; see the [io.Reader] docs.
  func (v Reader) Read(p []byte) (n int, err error)

  // ReadByte reads and returns a single byte. If no byte is available, returns an error.
  func (v Reader) ReadByte() (byte, error)

  // UnreadByte unreads the last byte. Only the most recently read byte can be unread.
  func (v Reader) UnreadByte() error

  // ReadRune reads a single UTF-8 encoded Unicode character and returns the rune and its size in bytes. If the encoded rune is invalid, it consumes one byte and returns unicode.ReplacementChar (U+FFFD) with a size of 1.
  func (v Reader) ReadRune() (r rune, size int, err error)

  // UnreadRune unreads the last rune. If the most recent method called on the [Reader] was not a [Reader.ReadRune], [Reader.UnreadRune] returns an error. (In this regard it is stricter than [Reader.UnreadByte], which will unread the last byte from any read operation.)
  func (v Reader) UnreadRune() error

  // Buffered returns the number of bytes that can be read from the current buffer.
  func (v Reader) Buffered() int

  // ReadSlice reads until the first occurrence of delim in the input, returning a slice pointing at the bytes in the buffer. The bytes stop being valid at the next read. If ReadSlice encounters an error before finding a delimiter, it returns all the data in the buffer and the error itself (often io.EOF). ReadSlice fails with error [ErrBufferFull] if the buffer fills without a delim. Because the data returned from ReadSlice will be overwritten by the next I/O operation, most clients should use [Reader.ReadBytes] or ReadString instead. ReadSlice returns err != nil if and only if line does not end in delim.
  func (v Reader) ReadSlice(delim byte) (line []byte, err error)

  // ReadLine is a low-level line-reading primitive. Most callers should use [Reader.ReadBytes]('\n') or [Reader.ReadString]('\n') instead or use a [Scanner].
  func (v Reader) ReadLine() (line []byte, isPrefix bool, err error)

  // ReadBytes reads until the first occurrence of delim in the input, returning a slice containing the data up to and including the delimiter. If ReadBytes encounters an error before finding a delimiter, it returns the data read before the error and the error itself (often io.EOF). ReadBytes returns err != nil if and only if the returned data does not end in delim. For simple uses, a Scanner may be more convenient.
  func (v Reader) ReadBytes(delim byte) ([]byte, error)

  // ReadString reads until the first occurrence of delim in the input, returning a string containing the data up to and including the delimiter. If ReadString encounters an error before finding a delimiter, it returns the data read before the error and the error itself (often io.EOF). ReadString returns err != nil if and only if the returned data does not end in delim. For simple uses, a Scanner may be more convenient.
  func (v Reader) ReadString(delim byte) (string, error)

  // WriteTo implements io.WriterTo. This may make multiple calls to the [Reader.Read] method of the underlying [Reader]. If the underlying reader supports the [Reader.WriteTo] method, this calls the underlying [Reader.WriteTo] without buffering.
  func (v Reader) WriteTo(w io.Writer) (n int64, err error)

// NewReaderSize returns a new [Reader] whose buffer has at least the specified size. If the argument io.Reader is already a [Reader] with large enough size, it returns the underlying [Reader].
func NewReaderSize(rd io.Reader, size int) *Reader

// NewReader returns a new [Reader] whose buffer has the default size.
func NewReader(rd io.Reader) *Reader

// Writer implements buffering for an [io.Writer] object. If an error occurs writing to a [Writer], no more data will be accepted and all subsequent writes, and [Writer.Flush], will return the error. After all data has been written, the client should call the [Writer.Flush] method to guarantee all data has been forwarded to the underlying [io.Writer].
type Writer struct{}

  // Size returns the size of the underlying buffer in bytes.
  func (v Writer) Size() int

  // Reset discards any unflushed buffered data, clears any error, and resets b to write its output to w. Calling Reset on the zero value of [Writer] initializes the internal buffer to the default size. Calling w.Reset(w) (that is, resetting a [Writer] to itself) does nothing.
  func (v Writer) Reset(w io.Writer)

  // Flush writes any buffered data to the underlying [io.Writer].
  func (v Writer) Flush() error

  // Available returns how many bytes are unused in the buffer.
  func (v Writer) Available() int

  // AvailableBuffer returns an empty buffer with b.Available() capacity. This buffer is intended to be appended to and passed to an immediately succeeding [Writer.Write] call. The buffer is only valid until the next write operation on b.
  func (v Writer) AvailableBuffer() []byte

  // Buffered returns the number of bytes that have been written into the current buffer.
  func (v Writer) Buffered() int

  // Write writes the contents of p into the buffer. It returns the number of bytes written. If nn < len(p), it also returns an error explaining why the write is short.
  func (v Writer) Write(p []byte) (nn int, err error)

  // WriteByte writes a single byte.
  func (v Writer) WriteByte(c byte) error

  // WriteRune writes a single Unicode code point, returning the number of bytes written and any error.
  func (v Writer) WriteRune(r rune) (size int, err error)

  // WriteString writes a string. It returns the number of bytes written. If the count is less than len(s), it also returns an error explaining why the write is short.
  func (v Writer) WriteString(s string) (int, error)

  // ReadFrom implements [io.ReaderFrom]. If the underlying writer supports the ReadFrom method, this calls the underlying ReadFrom. If there is buffered data and an underlying ReadFrom, this fills the buffer and writes it before calling ReadFrom.
  func (v Writer) ReadFrom(r io.Reader) (n int64, err error)

// NewWriterSize returns a new [Writer] whose buffer has at least the specified size. If the argument io.Writer is already a [Writer] with large enough size, it returns the underlying [Writer].
func NewWriterSize(w io.Writer, size int) *Writer

// NewWriter returns a new [Writer] whose buffer has the default size. If the argument io.Writer is already a [Writer] with large enough buffer size, it returns the underlying [Writer].
func NewWriter(w io.Writer) *Writer

// ReadWriter stores pointers to a [Reader] and a [Writer]. It implements [io.ReadWriter].
type ReadWriter struct{}

  // Embedded field `*Reader`. Access it with `v.Reader` to select this component explicitly.
  Reader *Reader

  // Embedded field `*Writer`. Access it with `v.Writer` to select this component explicitly.
  Writer *Writer

// NewReadWriter allocates a new [ReadWriter] that dispatches to r and w.
func NewReadWriter(r *Reader, w *Writer) *ReadWriter

// Scanner provides a convenient interface for reading data such as a file of newline-delimited lines of text. Successive calls to the [Scanner.Scan] method will step through the 'tokens' of a file, skipping the bytes between the tokens. The specification of a token is defined by a split function of type [SplitFunc]; the default split function breaks the input into lines with line termination stripped. [Scanner.Split] functions are defined in this package for scanning a file into lines, bytes, UTF-8-encoded runes, and space-delimited words. The client may instead provide a custom split function.
type Scanner struct{}

  // Err returns the first non-EOF error that was encountered by the [Scanner].
  func (v Scanner) Err() error

  // Bytes returns the most recent token generated by a call to [Scanner.Scan]. The underlying array may point to data that will be overwritten by a subsequent call to Scan. It does no allocation.
  func (v Scanner) Bytes() []byte

  // Text returns the most recent token generated by a call to [Scanner.Scan] as a newly allocated string holding its bytes.
  func (v Scanner) Text() string

  // Scan advances the [Scanner] to the next token, which will then be available through the [Scanner.Bytes] or [Scanner.Text] method. It returns false when there are no more tokens, either by reaching the end of the input or an error. After Scan returns false, the [Scanner.Err] method will return any error that occurred during scanning, except that if it was [io.EOF], [Scanner.Err] will return nil. Scan panics if the split function returns too many empty tokens without advancing the input. This is a common error mode for scanners.
  func (v Scanner) Scan() bool

  // Buffer controls memory allocation by the Scanner. It sets the initial buffer to use when scanning and the maximum size of buffer that may be allocated during scanning. The contents of the buffer are ignored.
  func (v Scanner) Buffer(buf []byte, max int)

  // Split sets the split function for the [Scanner]. The default split function is [ScanLines].
  func (v Scanner) Split(split SplitFunc)

// SplitFunc is the signature of the split function used to tokenize the input. The arguments are an initial substring of the remaining unprocessed data and a flag, atEOF, that reports whether the [Reader] has no more data to give. The return values are the number of bytes to advance the input and the next token to return to the user, if any, plus an error, if any.
type SplitFunc struct{}

// Errors returned by Scanner.
var ErrTooLong

// Errors returned by Scanner.
var ErrNegativeAdvance

// Errors returned by Scanner.
var ErrAdvanceTooFar

// Errors returned by Scanner.
var ErrBadReadCount

// MaxScanTokenSize is the maximum size used to buffer a token unless the user provides an explicit buffer with [Scanner.Buffer]. The actual maximum token size may be smaller as the buffer may need to include, for instance, a newline.
const MaxScanTokenSize

// NewScanner returns a new [Scanner] to read from r. The split function defaults to [ScanLines].
func NewScanner(r io.Reader) *Scanner

// ErrFinalToken is a special sentinel error value. It is intended to be returned by a Split function to indicate that the scanning should stop with no error. If the token being delivered with this error is not nil, the token is the last token.
var ErrFinalToken

// ScanBytes is a split function for a [Scanner] that returns each byte as a token.
func ScanBytes(data []byte, atEOF bool) (advance int, token []byte, err error)

// ScanRunes is a split function for a [Scanner] that returns each UTF-8-encoded rune as a token. The sequence of runes returned is equivalent to that from a range loop over the input as a string, which means that erroneous UTF-8 encodings translate to U+FFFD = "\xef\xbf\xbd". Because of the Scan interface, this makes it impossible for the client to distinguish correctly encoded replacement runes from encoding errors.
func ScanRunes(data []byte, atEOF bool) (advance int, token []byte, err error)

// ScanLines is a split function for a [Scanner] that returns each line of text, stripped of any trailing end-of-line marker. The returned line may be empty. The end-of-line marker is one optional carriage return followed by one mandatory newline. In regular expression notation, it is `\r?\n`. The last non-empty line of input will be returned even if it has no newline.
func ScanLines(data []byte, atEOF bool) (advance int, token []byte, err error)

// ScanWords is a split function for a [Scanner] that returns each space-separated word of text, with surrounding spaces deleted. It will never return an empty string. The definition of space is set by unicode.IsSpace.
func ScanWords(data []byte, atEOF bool) (advance int, token []byte, err error)
