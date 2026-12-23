// Package textproto implements generic support for text-based request/response protocols in the style of HTTP, NNTP, and SMTP.
package textproto // import "net/textproto"

// A MIMEHeader represents a MIME-style header mapping keys to sets of values.
type MIMEHeader struct{}

  // Add adds the key, value pair to the header. It appends to any existing values associated with key.
  func (v MIMEHeader) Add(key, value string)

  // Set sets the header entries associated with key to the single element value. It replaces any existing values associated with key.
  func (v MIMEHeader) Set(key, value string)

  // Get gets the first value associated with the given key. It is case insensitive; [CanonicalMIMEHeaderKey] is used to canonicalize the provided key. If there are no values associated with the key, Get returns "". To use non-canonical keys, access the map directly.
  func (v MIMEHeader) Get(key string) string

  // Values returns all values associated with the given key. It is case insensitive; [CanonicalMIMEHeaderKey] is used to canonicalize the provided key. To use non-canonical keys, access the map directly. The returned slice is not a copy.
  func (v MIMEHeader) Values(key string) []string

  // Del deletes the values associated with key.
  func (v MIMEHeader) Del(key string)

// A Pipeline manages a pipelined in-order request/response sequence.
type Pipeline struct{}

  // Next returns the next id for a request/response pair.
  func (v Pipeline) Next() uint

  // StartRequest blocks until it is time to send (or, if this is a server, receive) the request with the given id.
  func (v Pipeline) StartRequest(id uint)

  // EndRequest notifies p that the request with the given id has been sent (or, if this is a server, received).
  func (v Pipeline) EndRequest(id uint)

  // StartResponse blocks until it is time to receive (or, if this is a server, send) the request with the given id.
  func (v Pipeline) StartResponse(id uint)

  // EndResponse notifies p that the response with the given id has been received (or, if this is a server, sent).
  func (v Pipeline) EndResponse(id uint)

// A Reader implements convenience methods for reading requests or responses from a text protocol network connection.
type Reader struct{}

  // R recorded by `Reader`. Can be nil when the corresponding information is absent.
  R *bufio.Reader

  // ReadLine reads a single line from r, eliding the final \n or \r\n from the returned string.
  func (v Reader) ReadLine() (string, error)

  // ReadLineBytes is like [Reader.ReadLine] but returns a []byte instead of a string.
  func (v Reader) ReadLineBytes() ([]byte, error)

  // ReadContinuedLine reads a possibly continued line from r, eliding the final trailing ASCII white space. Lines after the first are considered continuations if they begin with a space or tab character. In the returned data, continuation lines are separated from the previous line only by a single space: the newline and leading white space are removed.
  func (v Reader) ReadContinuedLine() (string, error)

  // ReadContinuedLineBytes is like [Reader.ReadContinuedLine] but returns a []byte instead of a string.
  func (v Reader) ReadContinuedLineBytes() ([]byte, error)

  // ReadCodeLine reads a response code line of the form
  func (v Reader) ReadCodeLine(expectCode int) (code int, message string, err error)

  // ReadResponse reads a multi-line response of the form:
  func (v Reader) ReadResponse(expectCode int) (code int, message string, err error)

  // DotReader returns a new [Reader] that satisfies Reads using the decoded text of a dot-encoded block read from r. The returned Reader is only valid until the next call to a method on r.
  func (v Reader) DotReader() io.Reader

  // ReadDotBytes reads a dot-encoding and returns the decoded data.
  func (v Reader) ReadDotBytes() ([]byte, error)

  // ReadDotLines reads a dot-encoding and returns a slice containing the decoded lines, with the final \r\n or \n elided from each.
  func (v Reader) ReadDotLines() ([]string, error)

  // ReadMIMEHeader reads a MIME-style header from r. The header is a sequence of possibly continued Key: Value lines ending in a blank line. The returned map m maps [CanonicalMIMEHeaderKey](key) to a sequence of values in the same order encountered in the input.
  func (v Reader) ReadMIMEHeader() (MIMEHeader, error)

// NewReader returns a new [Reader] reading from r.
func NewReader(r *bufio.Reader) *Reader

// CanonicalMIMEHeaderKey returns the canonical format of the MIME header key s. The canonicalization converts the first letter and any letter following a hyphen to upper case; the rest are converted to lowercase. For example, the canonical key for "accept-encoding" is "Accept-Encoding". MIME header keys are assumed to be ASCII only. If s contains a space or invalid header field bytes as defined by RFC 9112, it is returned without modifications.
func CanonicalMIMEHeaderKey(s string) string

// An Error represents a numeric error response from a server.
type Error struct{}

  // Code recorded by `Error`. Access this field on the textproto package’s `Error` value.
  Code int

  // Message recorded by `Error`. Access this field on the textproto package’s `Error` value.
  Msg string

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v Error) Error() string

// A ProtocolError describes a protocol violation such as an invalid response or a hung-up connection.
type ProtocolError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v ProtocolError) Error() string

// A Conn represents a textual network protocol connection. It consists of a [Reader] and [Writer] to manage I/O and a [Pipeline] to sequence concurrent requests on the connection. These embedded types carry methods with them; see the documentation of those types for details.
type Conn struct{}

  // Embedded field `Reader`. Access it with `v.Reader` to select this component explicitly.
  Reader Reader

  // Embedded field `Writer`. Access it with `v.Writer` to select this component explicitly.
  Writer Writer

  // Embedded field `Pipeline`. Access it with `v.Pipeline` to select this component explicitly.
  Pipeline Pipeline

  // Close closes the connection.
  func (v Conn) Close() error

  // Cmd is a convenience method that sends a command after waiting its turn in the pipeline. The command text is the result of formatting format with args and appending \r\n. Cmd returns the id of the command, for use with StartResponse and EndResponse.
  func (v Conn) Cmd(format string, args ...any) (id uint, err error)

// NewConn returns a new [Conn] using conn for I/O.
func NewConn(conn io.ReadWriteCloser) *Conn

// Dial connects to the given address on the given network using [net.Dial] and then returns a new [Conn] for the connection.
func Dial(network, addr string) (*Conn, error)

// TrimString returns s without leading and trailing ASCII space.
func TrimString(s string) string

// TrimBytes returns b without leading and trailing ASCII space.
func TrimBytes(b []byte) []byte

// A Writer implements convenience methods for writing requests or responses to a text protocol network connection.
type Writer struct{}

  // W recorded by `Writer`. Can be nil when the corresponding information is absent.
  W *bufio.Writer

  // PrintfLine writes the formatted output followed by \r\n.
  func (v Writer) PrintfLine(format string, args ...any) error

  // DotWriter returns a writer that can be used to write a dot-encoding to w. It takes care of inserting leading dots when necessary, translating line-ending \n into \r\n, and adding the final .\r\n line when the DotWriter is closed. The caller should close the DotWriter before the next call to a method on w.
  func (v Writer) DotWriter() io.WriteCloser

// NewWriter returns a new [Writer] writing to w.
func NewWriter(w *bufio.Writer) *Writer
