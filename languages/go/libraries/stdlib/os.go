// Package os provides a platform-independent interface to operating system functionality.
package os // import "os"

// File represents an open file descriptor.
type File struct{}

  // Readdir reads the contents of the directory associated with file and returns a slice of up to n [FileInfo] values, as would be returned by [Lstat], in directory order. Subsequent calls on the same file will yield further FileInfos.
  func (v File) Readdir(n int) ([]FileInfo, error)

  // Readdirnames reads the contents of the directory associated with file and returns a slice of up to n names of files in the directory, in directory order. Subsequent calls on the same file will yield further names.
  func (v File) Readdirnames(n int) (names []string, err error)

  // ReadDir reads the contents of the directory associated with the file f and returns a slice of [DirEntry] values in directory order. Subsequent calls on the same file will yield later DirEntry records in the directory.
  func (v File) ReadDir(n int) ([]DirEntry, error)

  // Name returns the name of the file as presented to Open.
  func (v File) Name() string

  // Read reads up to len(b) bytes from the File and stores them in b. It returns the number of bytes read and any error encountered. At end of file, Read returns 0, io.EOF.
  func (v File) Read(b []byte) (n int, err error)

  // ReadAt reads len(b) bytes from the File starting at byte offset off. It returns the number of bytes read and the error, if any. ReadAt always returns a non-nil error when n < len(b). At end of file, that error is io.EOF.
  func (v File) ReadAt(b []byte, off int64) (n int, err error)

  // ReadFrom implements io.ReaderFrom.
  func (v File) ReadFrom(r io.Reader) (n int64, err error)

  // Write writes len(b) bytes from b to the File. It returns the number of bytes written and an error, if any. Write returns a non-nil error when n != len(b).
  func (v File) Write(b []byte) (n int, err error)

  // WriteAt writes len(b) bytes to the File starting at byte offset off. It returns the number of bytes written and an error, if any. WriteAt returns a non-nil error when n != len(b).
  func (v File) WriteAt(b []byte, off int64) (n int, err error)

  // WriteTo implements io.WriterTo.
  func (v File) WriteTo(w io.Writer) (n int64, err error)

  // Seek sets the offset for the next Read or Write on file to offset, interpreted according to whence: 0 means relative to the origin of the file, 1 means relative to the current offset, and 2 means relative to the end. It returns the new offset and an error, if any. The behavior of Seek on a file opened with [O_APPEND] is not specified.
  func (v File) Seek(offset int64, whence int) (ret int64, err error)

  // WriteString is like Write, but writes the contents of string s rather than a slice of bytes.
  func (v File) WriteString(s string) (n int, err error)

  // Chmod changes the mode of the file to mode. If there is an error, it will be of type [*PathError].
  func (v File) Chmod(mode FileMode) error

  // SetDeadline sets the read and write deadlines for a File. It is equivalent to calling both SetReadDeadline and SetWriteDeadline.
  func (v File) SetDeadline(t time.Time) error

  // SetReadDeadline sets the deadline for future Read calls and any currently-blocked Read call. A zero value for t means Read will not time out. Not all files support setting deadlines; see SetDeadline.
  func (v File) SetReadDeadline(t time.Time) error

  // SetWriteDeadline sets the deadline for any future Write calls and any currently-blocked Write call. Even if Write times out, it may return n > 0, indicating that some of the data was successfully written. A zero value for t means Write will not time out. Not all files support setting deadlines; see SetDeadline.
  func (v File) SetWriteDeadline(t time.Time) error

  // SyscallConn returns a raw file. This implements the syscall.Conn interface.
  func (v File) SyscallConn() (syscall.RawConn, error)

  // Fd returns the system file descriptor or handle referencing the open file. If f is closed, the descriptor becomes invalid. If f is garbage collected, a finalizer may close the descriptor, making it invalid; see [runtime.SetFinalizer] for more information on when a finalizer might be run.
  func (v File) Fd() uintptr

  // Close closes the [File], rendering it unusable for I/O. On files that support [File.SetDeadline], any pending I/O operations will be canceled and return immediately with an [ErrClosed] error. Close will return an error if it has already been called.
  func (v File) Close() error

  // Chown changes the numeric uid and gid of the named file. If there is an error, it will be of type [*PathError].
  func (v File) Chown(uid, gid int) error

  // Truncate changes the size of the file. It does not change the I/O offset. If there is an error, it will be of type [*PathError].
  func (v File) Truncate(size int64) error

  // Sync commits the current contents of the file to stable storage. Typically, this means flushing the file system's in-memory copy of recently written data to disk.
  func (v File) Sync() error

  // Chdir changes the current working directory to the file, which must be a directory. If there is an error, it will be of type [*PathError].
  func (v File) Chdir() error

  // Stat returns the [FileInfo] structure describing file. If there is an error, it will be of type [*PathError].
  func (v File) Stat() (FileInfo, error)

// A DirEntry is an entry read from a directory (using the [ReadDir] function or a [File.ReadDir] method).
type DirEntry struct{}

// ReadDir reads the named directory, returning all its directory entries sorted by filename. If an error occurs reading the directory, ReadDir returns the entries it was able to read before the error, along with the error.
func ReadDir(name string) ([]DirEntry, error)

// CopyFS copies the file system fsys into the directory dir, creating dir if necessary.
func CopyFS(dir string, fsys fs.FS) error

// Expand replaces ${var} or $var in the string based on the mapping function. For example, [os.ExpandEnv](s) is equivalent to [os.Expand](s, [os.Getenv]).
func Expand(s string, mapping func(string) string) string

// ExpandEnv replaces ${var} or $var in the string according to the values of the current environment variables. References to undefined variables are replaced by the empty string.
func ExpandEnv(s string) string

// Getenv retrieves the value of the environment variable named by the key. It returns the value, which will be empty if the variable is not present. To distinguish between an empty value and an unset value, use [LookupEnv].
func Getenv(key string) string

// LookupEnv retrieves the value of the environment variable named by the key. If the variable is present in the environment the value (which may be empty) is returned and the boolean is true. Otherwise the returned value will be empty and the boolean will be false.
func LookupEnv(key string) (string, bool)

// Setenv sets the value of the environment variable named by the key. It returns an error, if any.
func Setenv(key, value string) error

// Unsetenv unsets a single environment variable.
func Unsetenv(key string) error

// Clearenv deletes all environment variables.
func Clearenv()

// Environ returns a copy of strings representing the environment, in the form "key=value".
func Environ() []string

// ErrInvalid indicates an invalid argument. Methods on File will return this error when the receiver is nil.
var ErrInvalid

// "permission denied"
var ErrPermission

// "file already exists"
var ErrExist

// "file does not exist"
var ErrNotExist

// "file already closed"
var ErrClosed

// "file type does not support deadline"
var ErrNoDeadline

// "i/o timeout"
var ErrDeadlineExceeded

// PathError records an error and the operation and file path that caused it.
type PathError struct{}

// SyscallError records an error from a specific system call.
type SyscallError struct{}

  // Syscall recorded by `SyscallError`. Access this field on the os package’s `SyscallError` value.
  Syscall string

  // Underlying failure. Use `errors.Is` or `errors.As` to examine the cause without parsing the message.
  Err error

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v SyscallError) Error() string

  // Expose the underlying error to `errors.Is` and `errors.As`.
  func (v SyscallError) Unwrap() error

  // Timeout reports whether this error represents a timeout.
  func (v SyscallError) Timeout() bool

// NewSyscallError returns, as an error, a new [SyscallError] with the given system call name and error details. As a convenience, if err is nil, NewSyscallError returns nil.
func NewSyscallError(syscall string, err error) error

// IsExist returns a boolean indicating whether its argument is known to report that a file or directory already exists. It is satisfied by [ErrExist] as well as some syscall errors.
func IsExist(err error) bool

// IsNotExist returns a boolean indicating whether its argument is known to report that a file or directory does not exist. It is satisfied by [ErrNotExist] as well as some syscall errors.
func IsNotExist(err error) bool

// IsPermission returns a boolean indicating whether its argument is known to report that permission is denied. It is satisfied by [ErrPermission] as well as some syscall errors.
func IsPermission(err error) bool

// IsTimeout returns a boolean indicating whether its argument is known to report that a timeout occurred.
func IsTimeout(err error) bool

// ErrProcessDone indicates a [Process] has finished.
var ErrProcessDone

// ErrNoHandle indicates a [Process] does not have a handle.
var ErrNoHandle

// Process stores the information about a process created by [StartProcess].
type Process struct{}

  // Pid is the operating system process ID.
  Pid int

  // Release releases any resources associated with the [Process] p, rendering it unusable in the future. Release only needs to be called if [Process.Wait] is not.
  func (v Process) Release() error

  // Kill causes the [Process] to exit immediately. Kill does not wait until the Process has actually exited. This only kills the Process itself, not any other processes it may have started.
  func (v Process) Kill() error

  // Wait waits for the [Process] to exit, and then returns a ProcessState describing its status and an error, if any. Wait releases any resources associated with the Process. On most operating systems, the Process must be a child of the current process or an error will be returned.
  func (v Process) Wait() (*ProcessState, error)

  // Signal sends a signal to the [Process]. Sending [Interrupt] on Windows is not implemented.
  func (v Process) Signal(sig Signal) error

  // WithHandle calls a supplied function f with a valid process handle as an argument. The handle is guaranteed to refer to process p until f returns, even if p terminates. This function cannot be used after [Process.Release] or [Process.Wait].
  func (v Process) WithHandle(f func(handle uintptr)) error

// ProcAttr holds the attributes that will be applied to a new process started by StartProcess.
type ProcAttr struct{}

  // If Dir is non-empty, the child changes into the directory before creating the process.
  Dir string

  // If Env is non-nil, it gives the environment variables for the new process in the form returned by Environ. If it is nil, the result of Environ will be used.
  Env []string

  // Files specifies the open files inherited by the new process. The first three entries correspond to standard input, standard output, and standard error. An implementation may support additional entries, depending on the underlying operating system. A nil entry corresponds to that file being closed when the process starts. On Unix systems, StartProcess will change these File values to blocking mode, which means that SetDeadline will stop working and calling Close will not interrupt a Read or Write.
  Files []*File

  // Operating system-specific process creation attributes. Note that setting this field means that your program may not execute properly or even compile on some operating systems.
  Sys *syscall.SysProcAttr

// A Signal represents an operating system signal. The usual underlying implementation is operating system-dependent: on Unix it is syscall.Signal.
type Signal struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Signal) String() string

  // to distinguish from other Stringers
  func (v Signal) Signal()

// Getpid returns the process id of the caller.
func Getpid() int

// Getppid returns the process id of the caller's parent.
func Getppid() int

// FindProcess looks for a running process by its pid.
func FindProcess(pid int) (*Process, error)

// StartProcess starts a new process with the program, arguments and attributes specified by name, argv and attr. The argv slice will become [os.Args] in the new process, so it normally starts with the program name.
func StartProcess(name string, argv []string, attr *ProcAttr) (*Process, error)

// ProcessState stores information about a process, as reported by Wait.
type ProcessState struct{}

  // UserTime returns the user CPU time of the exited process and its children.
  func (v ProcessState) UserTime() time.Duration

  // SystemTime returns the system CPU time of the exited process and its children.
  func (v ProcessState) SystemTime() time.Duration

  // Exited reports whether the program has exited. On Unix systems this reports true if the program exited due to calling exit, but false if the program terminated due to a signal.
  func (v ProcessState) Exited() bool

  // Success reports whether the program exited successfully, such as with exit status 0 on Unix.
  func (v ProcessState) Success() bool

  // Sys returns system-dependent exit information about the process. Convert it to the appropriate underlying type, such as [syscall.WaitStatus] on Unix, to access its contents.
  func (v ProcessState) Sys() any

  // SysUsage returns system-dependent resource usage information about the exited process. Convert it to the appropriate underlying type, such as [*syscall.Rusage] on Unix, to access its contents. (On Unix, *syscall.Rusage matches struct rusage as defined in the getrusage(2) manual page.)
  func (v ProcessState) SysUsage() any

  // Pid returns the process id of the exited process.
  func (v ProcessState) Pid() int

  // Format the receiver as text. The `fmt` package can call this method for ordinary string
  // formatting.
  func (v ProcessState) String() string

  // ExitCode returns the exit code of the exited process, or -1 if the process hasn't exited or was terminated by a signal.
  func (v ProcessState) ExitCode() int

// The only signal values guaranteed to be present in the os package on all systems are os.Interrupt (send the process an interrupt) and os.Kill (force the process to exit). On Windows, sending os.Interrupt to a process with os.Process.Signal is not implemented; it will return an error instead of sending a signal.
var Interrupt Signal

// The only signal values guaranteed to be present in the os package on all systems are os.Interrupt (send the process an interrupt) and os.Kill (force the process to exit). On Windows, sending os.Interrupt to a process with os.Process.Signal is not implemented; it will return an error instead of sending a signal.
var Kill Signal

// Executable returns the path name for the executable that started the current process. There is no guarantee that the path is still pointing to the correct executable. If a symlink was used to start the process, depending on the operating system, the result might be the symlink or the path it pointed to. If a stable result is needed, [path/filepath.EvalSymlinks] might help.
func Executable() (string, error)

// Stdin, Stdout, and Stderr are open Files pointing to the standard input, standard output, and standard error file descriptors.
var Stdin

// Stdin, Stdout, and Stderr are open Files pointing to the standard input, standard output, and standard error file descriptors.
var Stdout

// Stdin, Stdout, and Stderr are open Files pointing to the standard input, standard output, and standard error file descriptors.
var Stderr

// Exactly one of O_RDONLY, O_WRONLY, or O_RDWR must be specified.
const O_RDONLY int

// open the file write-only.
const O_WRONLY int

// open the file read-write.
const O_RDWR int

// The remaining values may be or'ed in to control behavior.
const O_APPEND int

// create a new file if none exists.
const O_CREATE int

// used with O_CREATE, file must not exist.
const O_EXCL int

// open for synchronous I/O.
const O_SYNC int

// truncate regular writable file when opened.
const O_TRUNC int

// seek relative to the origin of the file
const SEEK_SET int

// seek relative to the current offset
const SEEK_CUR int

// seek relative to the end
const SEEK_END int

// LinkError records an error during a link or symlink or rename system call and the paths that caused it.
type LinkError struct{}

  // Op recorded by `LinkError`. Access this field on the os package’s `LinkError` value.
  Op string

  // Old recorded by `LinkError`. Access this field on the os package’s `LinkError` value.
  Old string

  // New recorded by `LinkError`. Access this field on the os package’s `LinkError` value.
  New string

  // Underlying failure. Use `errors.Is` or `errors.As` to examine the cause without parsing the message.
  Err error

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v LinkError) Error() string

  // Expose the underlying error to `errors.Is` and `errors.As`.
  func (v LinkError) Unwrap() error

// NewFile returns a new [File] with the given file descriptor and name. The returned value will be nil if fd is not a valid file descriptor.
func NewFile(fd uintptr, name string) *File

// Mkdir creates a new directory with the specified name and permission bits (before umask). If there is an error, it will be of type [*PathError].
func Mkdir(name string, perm FileMode) error

// Chdir changes the current working directory to the named directory. If there is an error, it will be of type [*PathError].
func Chdir(dir string) error

// Open opens the named file for reading. If successful, methods on the returned file can be used for reading; the associated file descriptor has mode [O_RDONLY]. If there is an error, it will be of type [*PathError].
func Open(name string) (*File, error)

// Create creates or truncates the named file. If the file already exists, it is truncated. If the file does not exist, it is created with mode 0o666 (before umask). If successful, methods on the returned File can be used for I/O; the associated file descriptor has mode [O_RDWR]. The directory containing the file must already exist. If there is an error, it will be of type [*PathError].
func Create(name string) (*File, error)

// OpenFile is the generalized open call; most users will use Open or Create instead. It opens the named file with specified flag ([O_RDONLY] etc.). If the file does not exist, and the [O_CREATE] flag is passed, it is created with mode perm (before umask); the containing directory must exist. If successful, methods on the returned File can be used for I/O. If there is an error, it will be of type [*PathError].
func OpenFile(name string, flag int, perm FileMode) (*File, error)

// Rename renames (moves) oldpath to newpath. If newpath already exists and is not a directory, Rename replaces it. If newpath already exists and is a directory, Rename returns an error. OS-specific restrictions may apply when oldpath and newpath are in different directories. Even within the same directory, on non-Unix platforms Rename is not an atomic operation. If there is an error, it will be of type *LinkError.
func Rename(oldpath, newpath string) error

// Readlink returns the destination of the named symbolic link. If there is an error, it will be of type [*PathError].
func Readlink(name string) (string, error)

// TempDir returns the default directory to use for temporary files.
func TempDir() string

// UserCacheDir returns the default root directory to use for user-specific cached data. Users should create their own application-specific subdirectory within this one and use that.
func UserCacheDir() (string, error)

// UserConfigDir returns the default root directory to use for user-specific configuration data. Users should create their own application-specific subdirectory within this one and use that.
func UserConfigDir() (string, error)

// UserHomeDir returns the current user's home directory.
func UserHomeDir() (string, error)

// Chmod changes the mode of the named file to mode. If the file is a symbolic link, it changes the mode of the link's target. If there is an error, it will be of type [*PathError].
func Chmod(name string, mode FileMode) error

// DirFS returns a file system (an fs.FS) for the tree of files rooted at the directory dir.
func DirFS(dir string) fs.FS

// ReadFile reads the named file and returns the contents. A successful call returns err == nil, not err == EOF. Because ReadFile reads the whole file, it does not treat an EOF from Read as an error to be reported. If there is an error, it will be of type [*PathError].
func ReadFile(name string) ([]byte, error)

// WriteFile writes data to the named file, creating it if necessary. If the file does not exist, WriteFile creates it with permissions perm (before umask); otherwise WriteFile truncates it before writing, without changing permissions. Since WriteFile requires multiple system calls to complete, a failure mid-operation can leave the file in a partially written state.
func WriteFile(name string, data []byte, perm FileMode) error

// Chown changes the numeric uid and gid of the named file. If the file is a symbolic link, it changes the uid and gid of the link's target. A uid or gid of -1 means to not change that value. If there is an error, it will be of type [*PathError].
func Chown(name string, uid, gid int) error

// Lchown changes the numeric uid and gid of the named file. If the file is a symbolic link, it changes the uid and gid of the link itself. If there is an error, it will be of type [*PathError].
func Lchown(name string, uid, gid int) error

// Chtimes changes the access and modification times of the named file, similar to the Unix utime() or utimes() functions. A zero [time.Time] value will leave the corresponding file time unchanged.
func Chtimes(name string, atime time.Time, mtime time.Time) error

// DevNull is the name of the operating system's “null device.” On Unix-like systems, it is "/dev/null"; on Windows, "NUL".
const DevNull

// Truncate changes the size of the named file. If the file is a symbolic link, it changes the size of the link's target. If there is an error, it will be of type [*PathError].
func Truncate(name string, size int64) error

// Remove removes the named file or (empty) directory. If there is an error, it will be of type [*PathError].
func Remove(name string) error

// Link creates newname as a hard link to the oldname file. If there is an error, it will be of type *LinkError.
func Link(oldname, newname string) error

// Symlink creates newname as a symbolic link to oldname. On Windows, a symlink to a non-existent oldname creates a file symlink; if oldname is later created as a directory the symlink will not work. If there is an error, it will be of type *LinkError.
func Symlink(oldname, newname string) error

// Getwd returns an absolute path name corresponding to the current directory. If the current directory can be reached via multiple paths (due to symbolic links), Getwd may return any one of them.
func Getwd() (dir string, err error)

// MkdirAll creates a directory named path, along with any necessary parents, and returns nil, or else returns an error. The permission bits perm (before umask) are used for all directories that MkdirAll creates. If path is already a directory, MkdirAll does nothing and returns nil.
func MkdirAll(path string, perm FileMode) error

// RemoveAll removes path and any children it contains. It removes everything it can but returns the first error it encounters. If the path does not exist, RemoveAll returns nil (no error). If there is an error, it will be of type [*PathError].
func RemoveAll(path string) error

// OS-specific path separator
const PathSeparator

// OS-specific path list separator
const PathListSeparator

// IsPathSeparator reports whether c is a directory separator character.
func IsPathSeparator(c uint8) bool

// Pipe returns a connected pair of Files; reads from r return bytes written to w. It returns the files and an error, if any.
func Pipe() (r *File, w *File, err error)

// Args hold the command-line arguments, starting with the program name.
var Args []string

// Getuid returns the numeric user id of the caller.
func Getuid() int

// Geteuid returns the numeric effective user id of the caller.
func Geteuid() int

// Getgid returns the numeric group id of the caller.
func Getgid() int

// Getegid returns the numeric effective group id of the caller.
func Getegid() int

// Getgroups returns a list of the numeric ids of groups that the caller belongs to.
func Getgroups() ([]int, error)

// Exit causes the current program to exit with the given status code. Conventionally, code zero indicates success, non-zero an error. The program terminates immediately; deferred functions are not run.
func Exit(code int)

// OpenInRoot opens the file name in the directory dir. It is equivalent to OpenRoot(dir) followed by opening the file in the root.
func OpenInRoot(dir, name string) (*File, error)

// Root may be used to only access files within a single directory tree.
type Root struct{}

  // Name returns the name of the directory presented to OpenRoot.
  func (v Root) Name() string

  // Close closes the Root. After Close is called, methods on Root return errors.
  func (v Root) Close() error

  // Open opens the named file in the root for reading. See [Open] for more details.
  func (v Root) Open(name string) (*File, error)

  // Create creates or truncates the named file in the root. See [Create] for more details.
  func (v Root) Create(name string) (*File, error)

  // OpenFile opens the named file in the root. See [OpenFile] for more details.
  func (v Root) OpenFile(name string, flag int, perm FileMode) (*File, error)

  // OpenRoot opens the named directory in the root. If there is an error, it will be of type [*PathError].
  func (v Root) OpenRoot(name string) (*Root, error)

  // Chmod changes the mode of the named file in the root to mode. See [Chmod] for more details.
  func (v Root) Chmod(name string, mode FileMode) error

  // Mkdir creates a new directory in the root with the specified name and permission bits (before umask). See [Mkdir] for more details.
  func (v Root) Mkdir(name string, perm FileMode) error

  // MkdirAll creates a new directory in the root, along with any necessary parents. See [MkdirAll] for more details.
  func (v Root) MkdirAll(name string, perm FileMode) error

  // Chown changes the numeric uid and gid of the named file in the root. See [Chown] for more details.
  func (v Root) Chown(name string, uid, gid int) error

  // Lchown changes the numeric uid and gid of the named file in the root. See [Lchown] for more details.
  func (v Root) Lchown(name string, uid, gid int) error

  // Chtimes changes the access and modification times of the named file in the root. See [Chtimes] for more details.
  func (v Root) Chtimes(name string, atime time.Time, mtime time.Time) error

  // Remove removes the named file or (empty) directory in the root. See [Remove] for more details.
  func (v Root) Remove(name string) error

  // RemoveAll removes the named file or directory and any children that it contains. See [RemoveAll] for more details.
  func (v Root) RemoveAll(name string) error

  // Stat returns a [FileInfo] describing the named file in the root. See [Stat] for more details.
  func (v Root) Stat(name string) (FileInfo, error)

  // Lstat returns a [FileInfo] describing the named file in the root. If the file is a symbolic link, the returned FileInfo describes the symbolic link. See [Lstat] for more details.
  func (v Root) Lstat(name string) (FileInfo, error)

  // Readlink returns the destination of the named symbolic link in the root. See [Readlink] for more details.
  func (v Root) Readlink(name string) (string, error)

  // Rename renames (moves) oldname to newname. Both paths are relative to the root. See [Rename] for more details.
  func (v Root) Rename(oldname, newname string) error

  // Link creates newname as a hard link to the oldname file. Both paths are relative to the root. See [Link] for more details.
  func (v Root) Link(oldname, newname string) error

  // Symlink creates newname as a symbolic link to oldname. See [Symlink] for more details.
  func (v Root) Symlink(oldname, newname string) error

  // ReadFile reads the named file in the root and returns its contents. See [ReadFile] for more details.
  func (v Root) ReadFile(name string) ([]byte, error)

  // WriteFile writes data to the named file in the root, creating it if necessary. See [WriteFile] for more details.
  func (v Root) WriteFile(name string, data []byte, perm FileMode) error

  // FS returns a file system (an fs.FS) for the tree of files in the root.
  func (v Root) FS() fs.FS

// OpenRoot opens the named directory. It follows symbolic links in the directory name. If there is an error, it will be of type [*PathError].
func OpenRoot(name string) (*Root, error)

// Stat returns a [FileInfo] describing the named file. If there is an error, it will be of type [*PathError].
func Stat(name string) (FileInfo, error)

// Lstat returns a [FileInfo] describing the named file. If the file is a symbolic link, the returned FileInfo describes the symbolic link. Lstat makes no attempt to follow the link. If there is an error, it will be of type [*PathError].
func Lstat(name string) (FileInfo, error)

// Hostname returns the host name reported by the kernel.
func Hostname() (name string, err error)

// CreateTemp creates a new temporary file in the directory dir, opens the file for reading and writing, and returns the resulting file. The filename is generated by taking pattern and adding a random string to the end. If pattern includes a "*", the random string replaces the last "*". The file is created with mode 0o600 (before umask). If dir is the empty string, CreateTemp uses the default directory for temporary files, as returned by [TempDir]. Multiple programs or goroutines calling CreateTemp simultaneously will not choose the same file. The caller can use the file's Name method to find the pathname of the file. It is the caller's responsibility to remove the file when it is no longer needed.
func CreateTemp(dir, pattern string) (*File, error)

// MkdirTemp creates a new temporary directory in the directory dir and returns the pathname of the new directory. The new directory's name is generated by adding a random string to the end of pattern. If pattern includes a "*", the random string replaces the last "*" instead. The directory is created with mode 0o700 (before umask). If dir is the empty string, MkdirTemp uses the default directory for temporary files, as returned by TempDir. Multiple programs or goroutines calling MkdirTemp simultaneously will not choose the same directory. It is the caller's responsibility to remove the directory when it is no longer needed.
func MkdirTemp(dir, pattern string) (string, error)

// Getpagesize returns the underlying system's memory page size.
func Getpagesize() int

// A FileInfo describes a file and is returned by [Stat] and [Lstat].
type FileInfo struct{}

// A FileMode represents a file's mode and permission bits. The bits have the same definition on all systems, so that information about files can be moved from one system to another portably. Not all bits apply to all systems. The only required bit is [ModeDir] for directories.
type FileMode struct{}

// The single letters are the abbreviations used by the String method's formatting.
const ModeDir

// a: append-only
const ModeAppend

// l: exclusive use
const ModeExclusive

// T: temporary file; Plan 9 only
const ModeTemporary

// L: symbolic link
const ModeSymlink

// D: device file
const ModeDevice

// p: named pipe (FIFO)
const ModeNamedPipe

// S: Unix domain socket
const ModeSocket

// u: setuid
const ModeSetuid

// g: setgid
const ModeSetgid

// c: Unix character device, when ModeDevice is set
const ModeCharDevice

// t: sticky
const ModeSticky

// ?: non-regular file; nothing else is known about this file
const ModeIrregular

// Mask for the type bits. For regular files, none will be set.
const ModeType

// Unix permission bits, 0o777
const ModePerm

// SameFile reports whether fi1 and fi2 describe the same file. For example, on Unix this means that the device and inode fields of the two underlying structures are identical; on other systems the decision may be based on the path names. SameFile only applies to results returned by this package's [Stat]. It returns false in other cases.
func SameFile(fi1, fi2 FileInfo) bool
