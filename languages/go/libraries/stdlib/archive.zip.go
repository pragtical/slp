// Package zip provides support for reading and writing ZIP archives.
package zip // import "archive/zip"

// The input does not contain a valid ZIP archive structure.
var ErrFormat

// The archive uses a compression method for which no implementation is registered.
var ErrAlgorithm

// The checksum of the decompressed entry differs from the recorded value. Check for this error when reading through the end of the file.
var ErrChecksum

// An archive member uses a nonlocal path. Inspect the returned name before joining it to a destination directory.
var ErrInsecurePath

// A Reader serves content from a ZIP archive.
type Reader struct{}

  // File recorded by `Reader`. The slice preserves the order of the entries.
  File []*File

  // Comment recorded by `Reader`. Access this field on the zip package’s `Reader` value.
  Comment string

  // RegisterDecompressor registers or overrides a custom decompressor for a specific method ID. If a decompressor for a given method is not found, [Reader] will default to looking up the decompressor at the package level.
  func (v Reader) RegisterDecompressor(method uint16, dcomp Decompressor)

  // Open opens the named file in the ZIP archive, using the semantics of fs.FS.Open: paths are always slash separated, with no leading / or ../ elements.
  func (v Reader) Open(name string) (fs.File, error)

// A ReadCloser is a [Reader] that must be closed when no longer needed.
type ReadCloser struct{}

  // Embedded field `Reader`. Access it with `v.Reader` to select this component explicitly.
  Reader Reader

  // Close closes the Zip file, rendering it unusable for I/O.
  func (v ReadCloser) Close() error

// A File is a single file in a ZIP archive. The file information is in the embedded [FileHeader]. The file content can be accessed by calling [File.Open].
type File struct{}

  // Embedded field `FileHeader`. Access it with `v.FileHeader` to select this component explicitly.
  FileHeader FileHeader

  // DataOffset returns the offset of the file's possibly-compressed data, relative to the beginning of the zip file.
  func (v File) DataOffset() (offset int64, err error)

  // Open returns a [ReadCloser] that provides access to the [File]'s contents. Multiple files may be read concurrently.
  func (v File) Open() (io.ReadCloser, error)

  // OpenRaw returns a [Reader] that provides access to the [File]'s contents without decompression.
  func (v File) OpenRaw() (io.Reader, error)

// OpenReader will open the Zip file specified by name and return a ReadCloser.
func OpenReader(name string) (*ReadCloser, error)

// NewReader returns a new [Reader] reading from r, which is assumed to have the given size in bytes.
func NewReader(r io.ReaderAt, size int64) (*Reader, error)

// A Compressor returns a new compressing writer, writing to w. The WriteCloser's Close method must be used to flush pending data to w. The Compressor itself must be safe to invoke from multiple goroutines simultaneously, but each returned writer will be used only by one goroutine at a time.
type Compressor struct{}

// A Decompressor returns a new decompressing reader, reading from r. The [io.ReadCloser]'s Close method must be used to release associated resources. The Decompressor itself must be safe to invoke from multiple goroutines simultaneously, but each returned reader will be used only by one goroutine at a time.
type Decompressor struct{}

// RegisterDecompressor allows custom decompressors for a specified method ID. The common methods [Store] and [Deflate] are built in.
func RegisterDecompressor(method uint16, dcomp Decompressor)

// RegisterCompressor registers custom compressors for a specified method ID. The common methods [Store] and [Deflate] are built in.
func RegisterCompressor(method uint16, comp Compressor)

// no compression
const Store uint16

// DEFLATE compressed
const Deflate uint16

// FileHeader describes a file within a ZIP file. See the [ZIP specification] for details.
type FileHeader struct{}

  // Name is the name of the file.
  Name string

  // Comment is any arbitrary user-defined string shorter than 64KiB.
  Comment string

  // NonUTF8 indicates that Name and Comment are not encoded in UTF-8.
  NonUTF8 bool

  // Creator version recorded by `FileHeader`. Access this field on the zip package’s `FileHeader` value.
  CreatorVersion uint16

  // Reader version recorded by `FileHeader`. Access this field on the zip package’s `FileHeader` value.
  ReaderVersion uint16

  // Bit mask of options or status indicators. Use bitwise AND to test individual flags.
  Flags uint16

  // Method is the compression method. If zero, Store is used.
  Method uint16

  // Modified is the modified time of the file.
  Modified time.Time

  // ModifiedTime is an MS-DOS-encoded time.
  ModifiedTime uint16

  // ModifiedDate is an MS-DOS-encoded date.
  ModifiedDate uint16

  // CRC32 is the CRC32 checksum of the file content.
  CRC32 uint32

  // CompressedSize is the compressed size of the file in bytes. If either the uncompressed or compressed size of the file does not fit in 32 bits, CompressedSize is set to ^uint32(0).
  CompressedSize uint32

  // UncompressedSize is the uncompressed size of the file in bytes. If either the uncompressed or compressed size of the file does not fit in 32 bits, UncompressedSize is set to ^uint32(0).
  UncompressedSize uint32

  // CompressedSize64 is the compressed size of the file in bytes.
  CompressedSize64 uint64

  // UncompressedSize64 is the uncompressed size of the file in bytes.
  UncompressedSize64 uint64

  // Extra are the extensible data fields. The writer automatically includes the appropriate Zip64 field if necessary, and [Writer.Close] appends the Central Directory version of the Zip64 field to Extra.
  Extra []byte

  // Meaning depends on CreatorVersion
  ExternalAttrs uint32

  // FileInfo returns an fs.FileInfo for the [FileHeader].
  func (v FileHeader) FileInfo() fs.FileInfo

  // ModTime returns the modification time in UTC using the legacy [ModifiedDate] and [ModifiedTime] fields.
  func (v FileHeader) ModTime() time.Time

  // SetModTime sets the [Modified], [ModifiedTime], and [ModifiedDate] fields to the given time in UTC.
  func (v FileHeader) SetModTime(t time.Time)

  // Mode returns the permission and mode bits for the [FileHeader].
  func (v FileHeader) Mode() (mode fs.FileMode)

  // SetMode changes the permission and mode bits for the [FileHeader].
  func (v FileHeader) SetMode(mode fs.FileMode)

// FileInfoHeader creates a partially-populated [FileHeader] from an fs.FileInfo. Because fs.FileInfo's Name method returns only the base name of the file it describes, it may be necessary to modify the Name field of the returned header to provide the full path name of the file. If compression is desired, callers should set the FileHeader.Method field; it is unset by default.
func FileInfoHeader(fi fs.FileInfo) (*FileHeader, error)

// Writer implements a zip file writer.
type Writer struct{}

  // SetOffset sets the offset of the beginning of the zip data within the underlying writer. It should be used when the zip data is appended to an existing file, such as a binary executable. It must be called before any data is written.
  func (v Writer) SetOffset(n int64)

  // Flush flushes any buffered data to the underlying writer. Calling Flush is not normally necessary; calling Close is sufficient.
  func (v Writer) Flush() error

  // SetComment sets the end-of-central-directory comment field. It can only be called before [Writer.Close].
  func (v Writer) SetComment(comment string) error

  // Close finishes writing the zip file by writing the central directory. It does not close the underlying writer.
  func (v Writer) Close() error

  // Create adds a file to the zip file using the provided name. It returns a [Writer] to which the file contents should be written. The file contents will be compressed using the [Deflate] method. The name must be a relative path: it must not start with a drive letter (e.g. C:) or leading slash, and only forward slashes are allowed. To create a directory instead of a file, add a trailing slash to the name. Duplicate names will not overwrite previous entries and are appended to the zip file. The file's contents must be written to the [io.Writer] before the next call to [Writer.Create], [Writer.CreateHeader], or [Writer.Close].
  func (v Writer) Create(name string) (io.Writer, error)

  // CreateHeader adds a file to the zip archive using the provided [FileHeader] for the file metadata. [Writer] takes ownership of fh and may mutate its fields. The caller must not modify fh after calling [Writer.CreateHeader].
  func (v Writer) CreateHeader(fh *FileHeader) (io.Writer, error)

  // CreateRaw adds a file to the zip archive using the provided [FileHeader] and returns a [Writer] to which the file contents should be written. The file's contents must be written to the io.Writer before the next call to [Writer.Create], [Writer.CreateHeader], [Writer.CreateRaw], or [Writer.Close].
  func (v Writer) CreateRaw(fh *FileHeader) (io.Writer, error)

  // Copy copies the file f (obtained from a [Reader]) into w. It copies the raw form directly bypassing decompression, compression, and validation.
  func (v Writer) Copy(f *File) error

  // RegisterCompressor registers or overrides a custom compressor for a specific method ID. If a compressor for a given method is not found, [Writer] will default to looking up the compressor at the package level.
  func (v Writer) RegisterCompressor(method uint16, comp Compressor)

  // AddFS adds the files from fs.FS to the archive. It walks the directory tree starting at the root of the filesystem adding each file to the zip using deflate while maintaining the directory structure.
  func (v Writer) AddFS(fsys fs.FS) error

// NewWriter returns a new [Writer] writing a zip file to w.
func NewWriter(w io.Writer) *Writer
