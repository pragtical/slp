// Package tar implements access to tar archives.
package tar // import "archive/tar"

// The input is not a valid tar header. Check the error returned by `Reader.Next` before reading file contents.
var ErrHeader

// A write exceeds the size declared for the current tar entry. Set the correct header size before writing data.
var ErrWriteTooLong

// A value cannot fit in the corresponding tar header field under the selected archive format.
var ErrFieldTooLong

// A write was attempted after the tar writer was closed.
var ErrWriteAfterClose

// An archive member uses a nonlocal path. Inspect the returned name before joining it to a destination directory.
var ErrInsecurePath

// Type '0' indicates a regular file.
const TypeReg

// Deprecated: Use TypeReg instead.
const TypeRegA

// Type '1' to '6' are header-only flags and may not have a data body.
const TypeLink

// Symbolic link
const TypeSymlink

// Character device node
const TypeChar

// Block device node
const TypeBlock

// Directory
const TypeDir

// FIFO node
const TypeFifo

// Type '7' is reserved.
const TypeCont

// Type 'x' is used by the PAX format to store key-value records that are only relevant to the next file. This package transparently handles these types.
const TypeXHeader

// Type 'g' is used by the PAX format to store key-value records that are relevant to all subsequent files. This package only supports parsing and composing such headers, but does not currently support persisting the global state across files.
const TypeXGlobalHeader

// Type 'S' indicates a sparse file in the GNU format.
const TypeGNUSparse

// Types 'L' and 'K' are used by the GNU format for a meta file used to store the path or link name for the next file. This package transparently handles these types.
const TypeGNULongName

// Type flags for Header.Typeflag.
const TypeGNULongLink

// A Header represents a single header in a tar archive. Some fields may not be populated.
type Header struct{}

  // Typeflag is the type of header entry. The zero value is automatically promoted to either TypeReg or TypeDir depending on the presence of a trailing slash in Name.
  Typeflag byte

  // Name of file entry
  Name string

  // Target name of link (valid for TypeLink or TypeSymlink)
  Linkname string

  // Logical file size in bytes
  Size int64

  // Permission and mode bits
  Mode int64

  // User ID of owner
  Uid int

  // Group ID of owner
  Gid int

  // User name of owner
  Uname string

  // Group name of owner
  Gname string

  // If the Format is unspecified, then Writer.WriteHeader rounds ModTime to the nearest second and ignores the AccessTime and ChangeTime fields.
  ModTime time.Time

  // Access time (requires either PAX or GNU support)
  AccessTime time.Time

  // Change time (requires either PAX or GNU support)
  ChangeTime time.Time

  // Major device number (valid for TypeChar or TypeBlock)
  Devmajor int64

  // Minor device number (valid for TypeChar or TypeBlock)
  Devminor int64

  // Xattrs stores extended attributes as PAX records under the "SCHILY.xattr." namespace.
  Xattrs map[string]string

  // PAXRecords is a map of PAX extended header records.
  PAXRecords map[string]string

  // Format specifies the format of the tar header.
  Format Format

  // FileInfo returns an fs.FileInfo for the Header.
  func (v Header) FileInfo() fs.FileInfo

// FileInfoHeader creates a partially-populated [Header] from fi. If fi describes a symlink, FileInfoHeader records link as the link target. If fi describes a directory, a slash is appended to the name.
func FileInfoHeader(fi fs.FileInfo, link string) (*Header, error)

// FileInfoNames extends [fs.FileInfo]. Passing an instance of this to [FileInfoHeader] permits the caller to avoid a system-dependent name lookup by specifying the Uname and Gname directly.
type FileInfoNames struct{}

  // Uname should give a user name.
  func (v FileInfoNames) Uname() (string, error)

  // Gname should give a group name.
  func (v FileInfoNames) Gname() (string, error)

// Format represents the tar archive format.
type Format struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Format) String() string

// FormatUnknown indicates that the format is unknown.
const FormatUnknown Format

// FormatUSTAR represents the USTAR header format defined in POSIX.1-1988.
const FormatUSTAR Format

// FormatPAX represents the PAX header format defined in POSIX.1-2001.
const FormatPAX Format

// FormatGNU represents the GNU header format.
const FormatGNU Format

// Reader provides sequential access to the contents of a tar archive. Reader.Next advances to the next file in the archive (including the first), and then Reader can be treated as an io.Reader to access the file's data.
type Reader struct{}

  // Next advances to the next entry in the tar archive. The Header.Size determines how many bytes can be read for the next file. Any remaining data in the current file is automatically discarded. At the end of the archive, Next returns the error io.EOF.
  func (v Reader) Next() (*Header, error)

  // Read reads from the current file in the tar archive. It returns (0, io.EOF) when it reaches the end of that file, until [Next] is called to advance to the next file.
  func (v Reader) Read(b []byte) (int, error)

// NewReader creates a new [Reader] reading from r.
func NewReader(r io.Reader) *Reader

// Writer provides sequential writing of a tar archive. [Writer.WriteHeader] begins a new file with the provided [Header], and then Writer can be treated as an io.Writer to supply that file's data.
type Writer struct{}

  // Flush finishes writing the current file's block padding. The current file must be fully written before Flush can be called.
  func (v Writer) Flush() error

  // WriteHeader writes hdr and prepares to accept the file's contents. The Header.Size determines how many bytes can be written for the next file. If the current file is not fully written, then this returns an error. This implicitly flushes any padding necessary before writing the header.
  func (v Writer) WriteHeader(hdr *Header) error

  // AddFS adds the files from fs.FS to the archive. It walks the directory tree starting at the root of the filesystem adding each file to the tar archive while maintaining the directory structure.
  func (v Writer) AddFS(fsys fs.FS) error

  // Write writes to the current file in the tar archive. Write returns the error [ErrWriteTooLong] if more than Header.Size bytes are written after [Writer.WriteHeader].
  func (v Writer) Write(b []byte) (int, error)

  // Close closes the tar archive by flushing the padding, and writing the footer. If the current file (from a prior call to [Writer.WriteHeader]) is not fully written, then this returns an error.
  func (v Writer) Close() error

// NewWriter creates a new Writer writing to w.
func NewWriter(w io.Writer) *Writer
