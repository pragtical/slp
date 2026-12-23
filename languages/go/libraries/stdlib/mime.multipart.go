// Package multipart implements MIME multipart parsing, as defined in RFC 2046.
package multipart // import "mime/multipart"

// ErrMessageTooLarge is returned by ReadForm if the message form data is too large to be processed.
var ErrMessageTooLarge

// Reader is an iterator over parts in a MIME multipart body. Reader's underlying parser consumes its input as needed. Seeking isn't supported.
type Reader struct{}

  // ReadForm parses an entire multipart message whose parts have a Content-Disposition of "form-data". It stores up to maxMemory bytes + 10MB (reserved for non-file parts) in memory. File parts which can't be stored in memory will be stored on disk in temporary files. It returns [ErrMessageTooLarge] if all non-file parts can't be stored in memory.
  func (v Reader) ReadForm(maxMemory int64) (*Form, error)

  // NextPart returns the next part in the multipart or an error. When there are no more parts, the error [io.EOF] is returned.
  func (v Reader) NextPart() (*Part, error)

  // NextRawPart returns the next part in the multipart or an error. When there are no more parts, the error [io.EOF] is returned.
  func (v Reader) NextRawPart() (*Part, error)

// Form is a parsed multipart form. Its File parts are stored either in memory or on disk, and are accessible via the [*FileHeader]'s Open method. Its Value parts are stored as strings. Both are keyed by field name.
type Form struct{}

  // Value recorded by `Form`. Access this field on the multipart package’s `Form` value.
  Value map[string][]string

  // File recorded by `Form`. Access this field on the multipart package’s `Form` value.
  File map[string][]*FileHeader

  // RemoveAll removes any temporary files associated with a [Form].
  func (v Form) RemoveAll() error

// A FileHeader describes a file part of a multipart request.
type FileHeader struct{}

  // Filename recorded by `FileHeader`. Access this field on the multipart package’s `FileHeader` value.
  Filename string

  // Metadata preceding the payload. Inspect its type and length before decoding the body.
  Header textproto.MIMEHeader

  // Size recorded by `FileHeader`. Access this field on the multipart package’s `FileHeader` value.
  Size int64

  // Open opens and returns the [FileHeader]'s associated File.
  func (v FileHeader) Open() (File, error)

// File is an interface to access the file part of a multipart message. Its contents may be either stored in memory or on disk. If stored on disk, the File's underlying concrete type will be an *os.File.
type File struct{}

// A Part represents a single part in a multipart body.
type Part struct{}

  // The headers of the body, if any, with the keys canonicalized in the same fashion that the Go http.Request headers are. For example, "foo-bar" changes case to "Foo-Bar"
  Header textproto.MIMEHeader

  // FormName returns the name parameter if p has a Content-Disposition of type "form-data". Otherwise it returns the empty string.
  func (v Part) FormName() string

  // FileName returns the filename parameter of the [Part]'s Content-Disposition header. If not empty, the filename is passed through filepath.Base (which is platform dependent) before being returned.
  func (v Part) FileName() string

  // Read reads the body of a part, after its headers and before the next part (if any) begins.
  func (v Part) Read(d []byte) (n int, err error)

  // Release the file or stream held by `Part`. Check the returned error before discarding the handle.
  func (v Part) Close() error

// NewReader creates a new multipart [Reader] reading from r using the given MIME boundary.
func NewReader(r io.Reader, boundary string) *Reader

// A Writer generates multipart messages.
type Writer struct{}

  // Boundary returns the [Writer]'s boundary.
  func (v Writer) Boundary() string

  // SetBoundary overrides the [Writer]'s default randomly-generated boundary separator with an explicit value.
  func (v Writer) SetBoundary(boundary string) error

  // FormDataContentType returns the Content-Type for an HTTP multipart/form-data with this [Writer]'s Boundary.
  func (v Writer) FormDataContentType() string

  // CreatePart creates a new multipart section with the provided header. The body of the part should be written to the returned [Writer]. After calling CreatePart, any previous part may no longer be written to.
  func (v Writer) CreatePart(header textproto.MIMEHeader) (io.Writer, error)

  // CreateFormFile is a convenience wrapper around [Writer.CreatePart]. It creates a new form-data header with the provided field name and file name.
  func (v Writer) CreateFormFile(fieldname, filename string) (io.Writer, error)

  // CreateFormField calls [Writer.CreatePart] with a header using the given field name.
  func (v Writer) CreateFormField(fieldname string) (io.Writer, error)

  // WriteField calls [Writer.CreateFormField] and then writes the given value.
  func (v Writer) WriteField(fieldname, value string) error

  // Close finishes the multipart message and writes the trailing boundary end line to the output.
  func (v Writer) Close() error

// NewWriter returns a new multipart [Writer] with a random boundary, writing to w.
func NewWriter(w io.Writer) *Writer

// FileContentDisposition returns the value of a Content-Disposition header with the provided field name and file name.
func FileContentDisposition(fieldname, filename string) string
