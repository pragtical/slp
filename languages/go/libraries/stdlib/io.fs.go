// Package fs defines basic interfaces to a file system.
package fs // import "io/fs"

// FormatFileInfo returns a formatted version of info for human readability. Implementations of [FileInfo] can call this from a String method. The output for a file named "hello.go", 100 bytes, mode 0o644, created January 1, 1970 at noon is
func FormatFileInfo(info FileInfo) string

// FormatDirEntry returns a formatted version of dir for human readability. Implementations of [DirEntry] can call this from a String method. The outputs for a directory named subdir and a file named hello.go are:
func FormatDirEntry(dir DirEntry) string

// An FS provides access to a hierarchical file system.
type FS struct{}

  // Open opens the named file. [File.Close] must be called to release any associated resources.
  func (v FS) Open(name string) (File, error)

// ValidPath reports whether the given path name is valid for use in a call to Open.
func ValidPath(name string) bool

// A File provides access to a single file. The File interface is the minimum implementation required of the file. Directory files should also implement [ReadDirFile]. A file may implement [io.ReaderAt] or [io.Seeker] as optimizations.
type File struct{}

  // Stat for `File`. Check the returned error before using the result.
  func (v File) Stat() (FileInfo, error)

  // Read for `File`. Check the returned error before using the result.
  func (v File) Read([]byte) (int, error)

  // Release the file or stream held by `File`. Check the returned error before discarding the handle.
  func (v File) Close() error

// A DirEntry is an entry read from a directory (using the [ReadDir] function or a [ReadDirFile]'s ReadDir method).
type DirEntry struct{}

  // Name returns the name of the file (or subdirectory) described by the entry. This name is only the final element of the path (the base name), not the entire path. For example, Name would return "hello.go" not "home/gopher/hello.go".
  func (v DirEntry) Name() string

  // IsDir reports whether the entry describes a directory.
  func (v DirEntry) IsDir() bool

  // Type returns the type bits for the entry. The type bits are a subset of the usual FileMode bits, those returned by the FileMode.Type method.
  func (v DirEntry) Type() FileMode

  // Info returns the FileInfo for the file or subdirectory described by the entry. The returned FileInfo may be from the time of the original directory read or from the time of the call to Info. If the file has been removed or renamed since the directory read, Info may return an error satisfying errors.Is(err, ErrNotExist). If the entry denotes a symbolic link, Info reports the information about the link itself, not the link's target.
  func (v DirEntry) Info() (FileInfo, error)

// A ReadDirFile is a directory file whose entries can be read with the ReadDir method. Every directory file should implement this interface. (It is permissible for any file to implement this interface, but if so ReadDir should return an error for non-directories.)
type ReadDirFile struct{}

  // ReadDir reads the contents of the directory and returns a slice of up to n DirEntry values in directory order. Subsequent calls on the same file will yield further DirEntry values.
  func (v ReadDirFile) ReadDir(n int) ([]DirEntry, error)

// "invalid argument"
var ErrInvalid

// "permission denied"
var ErrPermission

// "file already exists"
var ErrExist

// "file does not exist"
var ErrNotExist

// ErrClosed is returned when operations are attempted on a file that has already been closed, including when Close is called more than once.
var ErrClosed

// A FileInfo describes a file and is returned by [Stat].
type FileInfo struct{}

  // Last path component of the file name. Use the caller’s directory to build a complete path.
  func (v FileInfo) Name() string

  // length in bytes for regular files; system-dependent for others
  func (v FileInfo) Size() int64

  // Permission and file type bits. Test `Mode().IsRegular()` before treating an entry as an ordinary file.
  func (v FileInfo) Mode() FileMode

  // Time of the last modification to the file. Compare instants with `time.Time.Equal`.
  func (v FileInfo) ModTime() time.Time

  // abbreviation for Mode().IsDir()
  func (v FileInfo) IsDir() bool

  // underlying data source (can return nil)
  func (v FileInfo) Sys() any

// A FileMode represents a file's mode and permission bits. The bits have the same definition on all systems, so that information about files can be moved from one system to another portably. Not all bits apply to all systems. The only required bit is [ModeDir] for directories.
type FileMode struct{}

  // Format the receiver as text. The `fmt` package can call this method for ordinary string
  // formatting.
  func (v FileMode) String() string

  // IsDir reports whether m describes a directory. That is, it tests for the [ModeDir] bit being set in m.
  func (v FileMode) IsDir() bool

  // IsRegular reports whether m describes a regular file. That is, it tests that no mode type bits are set.
  func (v FileMode) IsRegular() bool

  // Perm returns the Unix permission bits in m (m & [ModePerm]).
  func (v FileMode) Perm() FileMode

  // Type returns type bits in m (m & [ModeType]).
  func (v FileMode) Type() FileMode

// The single letters are the abbreviations used by the String method's formatting.
const ModeDir FileMode

// a: append-only
const ModeAppend FileMode

// l: exclusive use
const ModeExclusive FileMode

// T: temporary file; Plan 9 only
const ModeTemporary FileMode

// L: symbolic link
const ModeSymlink FileMode

// D: device file
const ModeDevice FileMode

// p: named pipe (FIFO)
const ModeNamedPipe FileMode

// S: Unix domain socket
const ModeSocket FileMode

// u: setuid
const ModeSetuid FileMode

// g: setgid
const ModeSetgid FileMode

// c: Unix character device, when ModeDevice is set
const ModeCharDevice FileMode

// t: sticky
const ModeSticky FileMode

// ?: non-regular file; nothing else is known about this file
const ModeIrregular FileMode

// Mask for the type bits. For regular files, none will be set.
const ModeType

// Unix permission bits
const ModePerm FileMode

// PathError records an error and the operation and file path that caused it.
type PathError struct{}

  // Op recorded by `PathError`. Access this field on the fs package’s `PathError` value.
  Op string

  // Path recorded by `PathError`. Access this field on the fs package’s `PathError` value.
  Path string

  // Underlying failure. Use `errors.Is` or `errors.As` to examine the cause without parsing the message.
  Err error

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v PathError) Error() string

  // Expose the underlying error to `errors.Is` and `errors.As`.
  func (v PathError) Unwrap() error

  // Timeout reports whether this error represents a timeout.
  func (v PathError) Timeout() bool

// A GlobFS is a file system with a Glob method.
type GlobFS struct{}

  // Glob returns the names of all files matching pattern, providing an implementation of the top-level Glob function.
  func (v GlobFS) Glob(pattern string) ([]string, error)

// Glob returns the names of all files matching pattern or nil if there is no matching file. The syntax of patterns is the same as in [path.Match]. The pattern may describe hierarchical names such as usr/*/bin/ed.
func Glob(fsys FS, pattern string) (matches []string, err error)

// ReadDirFS is the interface implemented by a file system that provides an optimized implementation of [ReadDir].
type ReadDirFS struct{}

  // ReadDir reads the named directory and returns a list of directory entries sorted by filename.
  func (v ReadDirFS) ReadDir(name string) ([]DirEntry, error)

// ReadDir reads the named directory and returns a list of directory entries sorted by filename.
func ReadDir(fsys FS, name string) ([]DirEntry, error)

// FileInfoToDirEntry returns a [DirEntry] that returns information from info. If info is nil, FileInfoToDirEntry returns nil.
func FileInfoToDirEntry(info FileInfo) DirEntry

// ReadFileFS is the interface implemented by a file system that provides an optimized implementation of [ReadFile].
type ReadFileFS struct{}

  // ReadFile reads the named file and returns its contents. A successful call returns a nil error, not io.EOF. (Because ReadFile reads the whole file, the expected EOF from the final Read is not treated as an error to be reported.)
  func (v ReadFileFS) ReadFile(name string) ([]byte, error)

// ReadFile reads the named file from the file system fsys and returns its contents. A successful call returns a nil error, not [io.EOF]. (Because ReadFile reads the whole file, the expected EOF from the final Read is not treated as an error to be reported.)
func ReadFile(fsys FS, name string) ([]byte, error)

// ReadLinkFS is the interface implemented by a file system that supports reading symbolic links.
type ReadLinkFS struct{}

  // ReadLink returns the destination of the named symbolic link. If there is an error, it should be of type [*PathError].
  func (v ReadLinkFS) ReadLink(name string) (string, error)

  // Lstat returns a [FileInfo] describing the named file. If the file is a symbolic link, the returned [FileInfo] describes the symbolic link. Lstat makes no attempt to follow the link. If there is an error, it should be of type [*PathError].
  func (v ReadLinkFS) Lstat(name string) (FileInfo, error)

// ReadLink returns the destination of the named symbolic link.
func ReadLink(fsys FS, name string) (string, error)

// Lstat returns a [FileInfo] describing the named file. If the file is a symbolic link, the returned [FileInfo] describes the symbolic link. Lstat makes no attempt to follow the link.
func Lstat(fsys FS, name string) (FileInfo, error)

// A StatFS is a file system with a Stat method.
type StatFS struct{}

  // Stat returns a FileInfo describing the file. If there is an error, it should be of type *PathError.
  func (v StatFS) Stat(name string) (FileInfo, error)

// Stat returns a [FileInfo] describing the named file from the file system.
func Stat(fsys FS, name string) (FileInfo, error)

// A SubFS is a file system with a Sub method.
type SubFS struct{}

  // Sub returns an FS corresponding to the subtree rooted at dir.
  func (v SubFS) Sub(dir string) (FS, error)

// Sub returns an [FS] corresponding to the subtree rooted at fsys's dir.
func Sub(fsys FS, dir string) (FS, error)

// SkipDir is used as a return value from [WalkDirFunc] to indicate that the directory named in the call is to be skipped. It is not returned as an error by any function.
var SkipDir

// SkipAll is used as a return value from [WalkDirFunc] to indicate that all remaining files and directories are to be skipped. It is not returned as an error by any function.
var SkipAll

// WalkDirFunc is the type of the function called by [WalkDir] to visit each file or directory.
type WalkDirFunc struct{}

// WalkDir walks the file tree rooted at root, calling fn for each file or directory in the tree, including root.
func WalkDir(fsys FS, root string, fn WalkDirFunc) error
