// `os` provides common OS/platform independent functions for accessing command line arguments, reading/writing files, listing folders, handling processes etc.
module os
  // Args in `os`, defined as `arguments()`.
  pub const args

  // error_code_denied is the code for a permission failure. It is EACCES on
  // POSIX and ERROR_ACCESS_DENIED on Windows.
  pub const error_code_denied

  // error_code_exist is the code for a path that already exists. It is EEXIST
  // on POSIX and ERROR_ALREADY_EXISTS on Windows.
  pub const error_code_exist

  // error_code_noent is the code for a path that does not exist. It is ENOENT on
  // POSIX and ERROR_FILE_NOT_FOUND on Windows, which have the same value there.
  // Win32 functions report ERROR_PATH_NOT_FOUND instead for a missing directory
  // earlier in the path, which is_not_exist also accepts.
  pub const error_code_noent

  // Magic constant because zero is used explicitly at times
  pub const error_code_not_set

  // error_code_notdir is the code for a directory operation that targeted a
  // file. It is ENOTDIR on POSIX and ERROR_DIRECTORY on Windows.
  pub const error_code_notdir

  // error_code_perm is the code for an operation the caller is not allowed to
  // perform. It is EPERM on POSIX. Windows has no separate code for it and
  // uses ERROR_ACCESS_DENIED, so it is equal to error_code_denied there.
  pub const error_code_perm
  // Hkey current user in `os`, defined as `voidptr(0x80000001)`.
  pub const hkey_current_user

  // Windows Registry Constants
  pub const hkey_local_machine

  // Windows Messages
  pub const hwnd_broadcast

  // Use `os.key_enumerate_sub_keys` for the declared value `0x0008`.
  pub const key_enumerate_sub_keys

  // Use `os.key_query_value` for the declared value `0x0001`.
  pub const key_query_value

  // Use `os.key_set_value` for the declared value `0x0002`.
  pub const key_set_value

  // Use `os.key_wow64_32key` for the declared value `0x0200`.
  pub const key_wow64_32key

  // Use `os.max_path_len` for the declared value `4096`.
  pub const max_path_len

  // path_delimiter is the platform specific delimiter string, used between the paths in environment variables like PATH. It is ':' on POSIX, and ';' on Windows.
  pub const path_delimiter

  // path_devnull is a platform-specific file path of the null device.
  // It is '/dev/null' on POSIX, and r'\\.\nul' on Windows.
  pub const path_devnull

  // path_separator is the platform specific separator string, used between the folders, and filenames in a path. It is '/' on POSIX, and '\\' on Windows.
  pub const path_separator

  // block device
  pub const s_ifblk

  // character device
  pub const s_ifchr

  // directory
  pub const s_ifdir

  // FIFO
  pub const s_ififo

  // link
  pub const s_iflnk

  // (Must be realized in Syscall) (Must be specified)
  // ref: http://www.ccfit.nsu.ru/~deviv/courses/unix/unix/ng7c229.html
  // type of file
  pub const s_ifmt

  // regular file
  pub const s_ifreg

  // socket
  pub const s_ifsock

  // Read by group
  pub const s_irgrp

  // Read by others
  pub const s_iroth

  // Read by owner
  pub const s_irusr

  // SGID
  pub const s_isgid

  // SUID
  pub const s_isuid

  // Sticky
  pub const s_isvtx

  // Write by group
  pub const s_iwgrp

  // Write by others
  pub const s_iwoth

  // Write by owner
  pub const s_iwusr

  // Execute by group
  pub const s_ixgrp
  // S ixoth in `os`, defined as `u32(0o0001)`.
  pub const s_ixoth

  // Execute by owner
  pub const s_ixusr

  // Use `os.smto_abortifhung` for the declared value `0x0002`.
  pub const smto_abortifhung

  // Use `os.sys_close` for the declared value `6`.
  pub const sys_close

  // Use `os.sys_creat` for the declared value `85`.
  pub const sys_creat

  // Use `os.sys_mkdir` for the declared value `136`.
  pub const sys_mkdir

  // Use `os.sys_open` for the declared value `5`.
  pub const sys_open

  // Use `os.sys_open_nocancel` for the declared value `398`.
  pub const sys_open_nocancel

  // Use `os.sys_stat64` for the declared value `338`.
  pub const sys_stat64

  // Use `os.sys_write` for the declared value `4`.
  pub const sys_write
  // Wd at startup in `os`, defined as `getwd()`.
  pub const wd_at_startup

  // Use `os.wm_settingchange` for the declared value `0x001A`.
  pub const wm_settingchange
  // Select one of the asset mode alternatives in `os`. Pass to `os.AssetManager.open()`.
  pub enum AssetMode

  // The kind of the pipe file descriptor, that is used for communicating with the child process
  pub enum ChildProcessPipeKind

  // FileBufferMode describes the available buffering modes for an os.File: unbuffered, line buffered and block/fully buffered.
  // Normally all files are block buffered. If a stream refers to a terminal (as stdout normally does), it is line buffered.
  // The standard error stream stderr is always unbuffered by default.
  pub enum FileBufferMode
  // Select one of the file type alternatives in `os`. Returned by `os.Stat.get_filetype()`.
  pub enum FileType

  // MmapMode selects the protection of a memory mapping.
  pub enum MmapMode

  // - ProcessState.not_started - the process has not yet started
  // - ProcessState.running - the process is currently running
  // - ProcessState.stopped - the process was running, but was stopped temporarily
  // - ProcessState.exited - the process has finished/exited
  // - ProcessState.aborted - the process was terminated by a signal
  // - ProcessState.closed - the process resources like opened file descriptors were freed/discarded, final state.
  pub enum ProcessState
  // Select one of the seek mode alternatives in `os`. Pass to `os.File.seek()`.
  pub enum SeekMode
  // Select one of the signal alternatives in `os`. Pass to `os.signal_ignore()` and `os.signal_opt()`.
  pub enum Signal

  // WalkDirAction tells walk_dir what to do after its callback returns.
  pub enum WalkDirAction

  // close closes the asset, freeing all associated resources.
  pub fn (s Asset) close()

  // get_buffer returns a pointer to a buffer holding the entire contents of the asset.
  pub fn (s Asset) get_buffer() voidptr

  // get_length returns the total size of the asset data.
  pub fn (s Asset) get_length() int

  // get_length_64 returns the total size of the asset data using a 64-bit number instead of 32-bit as `get_length`.
  pub fn (s Asset) get_length_64() i64

  // read attempts to read 'count' bytes of data from the current offset.
  // read returns the number of bytes read, zero on EOF, or < 0 on error.
  pub fn (s Asset) read(buffer voidptr, count uint) int

  // open opens an Android `Asset`.
  pub fn (s AssetManager) open(filename string, mode AssetMode) !&Asset

  // close will close the pipe to the command, and wait for the command to finish,
  // then set .exit_code according to how its final process status.
  pub fn (s Command) close() !

  // read_line returns a single line from the stdout of the running command.
  // Note: c.eof will be set to true, if the command ended while a line was read.
  // The returned line will contain all of the accumulated output before the process ended.
  // In practice, that often means, you will get a single '' and c.eof == true at the end.
  pub fn (s Command) read_line() string

  // close closes the output pipe, waits for the program, and records its exit code.
  pub fn (s CommandArgs) close() !

  // read_line waits for the next output line without its newline, setting eof when the pipe closes.
  pub fn (s CommandArgs) read_line() string
  // Return the error message for display or logging. Use the error type for programmatic handling.
  pub fn (s ExecutableNotFoundError) msg() string

  // close releases the endpoint.
  pub fn (s Fifo) close()

  // read reads up to buf.len bytes. It mirrors File.read.
  pub fn (s Fifo) read(mut buf []u8) !int

  // write writes buf. It mirrors File.write.
  pub fn (s Fifo) write(buf []u8) !int
  // Finish using the underlying resource and release its handle.
  pub fn (s File) close()

  // eof returns true, when the end of file has been reached.
  pub fn (s File) eof() bool

  // flush writes any buffered unwritten data left in the file stream.
  pub fn (s File) flush()

  // read implements the Reader interface.
  pub fn (s File) read(mut buf []u8) !int

  // read_be reads an unsigned number value from the file.
  // It assumes that the value was stored in a *big endian order*.
  // If the machine is a little endian one, it will convert the value to a little endian one.
  // It is intended to use as a cross platform way to read data, for which the order is known (from the file format spec).
  pub fn (s File) read_be() !T

  // read_bytes reads `size` bytes from the beginning of the file.
  // Utility method, same as .read_bytes_at(size, 0).
  pub fn (s File) read_bytes(size int) []u8

  // read_bytes_at reads `size` bytes at the given position in the file.
  pub fn (s File) read_bytes_at(size int, pos u64) []u8

  // read_bytes_into fills `buf` with bytes at the given position in the file.
  // `buf` *must* have length greater than zero.
  // Returns the number of read bytes, or an error.
  pub fn (s File) read_bytes_into(pos u64, mut buf []u8) !int

  // read_bytes_with_newline reads from the current position of the file into the provided buffer.
  // Each consecutive call on the same file, continues reading, from where it previously ended.
  // A read call is either stopped, if the buffer is full, a newline was read or EOF.
  // On EOF, the method returns 0. The methods will also return any IO error encountered.
  pub fn (s File) read_bytes_with_newline(mut buf []u8) !int

  // read_from implements the RandomReader interface.
  pub fn (s File) read_from(pos u64, mut buf []u8) !int

  // read_into_ptr reads at most `max_size` bytes from the file and writes it into ptr.
  // Returns the amount of bytes read or an error.
  pub fn (s File) read_into_ptr(ptr &u8, max_size int) !int

  // read_le reads an unsigned number value from the file.
  // It assumes that the value was stored in a *little endian order*.
  // If the machine is a big endian one, it will convert the value to a big endian one.
  // It is intended to use as a cross platform way to read data, for which the order is known (from the file format spec).
  pub fn (s File) read_le() !T

  // read_raw reads and returns a single plain-data instance of type `T`.
  // `T` must not contain strings, dynamic arrays, maps, pointers, interfaces, or function values.
  pub fn (s File) read_raw() !T

  // read_raw_at reads and returns a single plain-data instance of type `T` starting at file byte offset `pos`.
  // `T` must not contain strings, dynamic arrays, maps, pointers, interfaces, or function values.
  pub fn (s File) read_raw_at(pos u64) !T

  // read_struct reads a single plain-data struct of type `T`.
  // `T` must not contain strings, dynamic arrays, maps, pointers, interfaces, or function values.
  pub fn (s File) read_struct(mut t T) !

  // read_struct_at reads a single plain-data struct of type `T` at position specified in file.
  // `T` must not contain strings, dynamic arrays, maps, pointers, interfaces, or function values.
  pub fn (s File) read_struct_at(mut t T, pos u64) !

  // read_u8 reads a single byte value from the file `f`.
  // Note: if possible, use some of the other APIs, that read larger chunks of data, before using read_u8/1.
  pub fn (s File) read_u8() !u8

  // reopen allows a `File` to be reused. It is mostly useful for reopening standard input and output.
  pub fn (s File) reopen(path string, mode string) !

  // seek moves the file cursor (if any) associated with a file to a new location, offset `pos` bytes from the origin.
  // The origin is dependent on the `mode` and can be:
  // - `.start` -> the origin is the start of the file
  // - `.current` -> the current position/cursor in the file
  // - `.end` -> the end of the file
  //
  // If the file is not seek-able, or an error occurs, the error will
  // be returned to the caller.
  // A successful call to the fseek() function clears the end-of-file
  // indicator for the file.
  pub fn (s File) seek(pos i64, mode SeekMode) !

  // set_buffer sets the buffer for the file, and the file buffering mode (see also os.FileBufferMode).
  // Unlike File.setvbuf, it allows you to pass an existing V []u8 array directly.
  // Note: f.set_buffer() may be used only after opening a file stream, and before any other operations have been performed on it.
  pub fn (s File) set_buffer(mut buffer []u8, mode FileBufferMode) int

  // set_line_buffered sets the file buffering mode to FileBufferMode.line_buffered.
  // Note: f.set_line_buffered() may be used only after opening a file stream, and before any other operations have been performed on it.
  pub fn (s File) set_line_buffered()

  // set_unbuffered sets the file buffering mode to FileBufferMode.not_buffered.
  // Note: f.set_unbuffered() may be used only after opening a file stream, and before any other operations have been performed on it.
  pub fn (s File) set_unbuffered()

  // setvbuf sets the buffer and buffering mode for the given file `f`. See also os.FileBufferMode.
  // It returns 0 on success. It returns nonzero on failure (the mode is invalid, or the request cannot be honored).
  // Except for unbuffered files, the buffer argument should point to a buffer at least size bytes long; this buffer will be used instead of the current buffer.
  // If the argument buffer is nil, only the mode is affected; a new buffer will be allocated on the next read or write operation.
  // Note: make sure, that the space, that buffer points to (when != 0), still exists by the time the file stream is closed, which also happens at program termination.
  // Note: f.setvbuf() may be used only after opening a file stream, and before any other operations have been performed on it.
  pub fn (s File) setvbuf(buffer &char, mode FileBufferMode, size uint) int

  // tell will return the current offset of the file cursor measured from the start of the file, in bytes.
  // It is complementary to seek, i.e. you can use the return value as the `pos` parameter to .seek( pos, .start ),
  // so that your next read will happen from the same place.
  pub fn (s File) tell() !i64

  // write implements the Writer interface.
  // It returns how many bytes were actually written.
  pub fn (s File) write(buf []u8) !int

  // write_be writes an unsigned number value to the file.
  // It assumes that the value should be stored in a *big endian order*.
  // If the machine is a little endian one, it will first convert the little endian value to a big endian one.
  // It is safe to use as a cross platform way to write data, for which you have to use a predefined order (defined in a file format spec).
  pub fn (s File) write_be(data T) !

  // write_full_buffer writes a whole buffer of data to the file, starting from the
  // address in `buffer`, no matter how many tries/partial writes it would take.
  // The size in bytes, of the `buffer`, should be passed in `buffer_len`.
  pub fn (s File) write_full_buffer(buffer voidptr, buffer_len uint) !

  // write_le writes an unsigned number value to the file.
  // It assumes that the value should be stored in a *little endian order*.
  // If the machine is a big endian one, it will first convert the big endian value to a little endian one.
  // It is safe to use as a cross platform way to write data, for which you have to use a predefined order (defined in a file format spec).
  pub fn (s File) write_le(data T) !

  // write_ptr writes `size` bytes to the file, starting from the address in `data`.
  // Note: write_ptr is unsafe and should be used carefully, since if you pass invalid
  // pointers to it, it will cause your programs to segfault.
  pub fn (s File) write_ptr(data voidptr, size int) int

  // write_ptr_at writes `size` bytes to the file, starting from the address in `data`,
  // at byte offset `pos`, counting from the start of the file (pos 0).
  // Note: write_ptr_at is unsafe and should be used carefully, since if you pass invalid
  // pointers to it, it will cause your programs to segfault.
  pub fn (s File) write_ptr_at(data voidptr, size int, pos u64) int

  // write_raw writes a single plain-data instance of type `T`.
  // `T` must not contain strings, dynamic arrays, maps, pointers, interfaces, or function values.
  pub fn (s File) write_raw(t &T) !

  // write_raw_at writes a single plain-data instance of type `T` starting at file byte offset `pos`.
  // `T` must not contain strings, dynamic arrays, maps, pointers, interfaces, or function values.
  pub fn (s File) write_raw_at(t &T, pos u64) !

  // write_string writes the string `s` into the file.
  // It returns how many bytes were actually written.
  pub fn (s File) write_string(s string) !int

  // write_struct writes a single plain-data struct of type `T`.
  // `T` must not contain strings, dynamic arrays, maps, pointers, interfaces, or function values.
  pub fn (s File) write_struct(t &T) !

  // write_struct_at writes a single plain-data struct of type `T` at file byte offset `pos`.
  // `T` must not contain strings, dynamic arrays, maps, pointers, interfaces, or function values.
  pub fn (s File) write_struct_at(t &T, pos u64) !

  // write_to implements the RandomWriter interface.
  // It returns how many bytes were actually written.
  // It resets the seek position to the end of the file.
  pub fn (s File) write_to(pos u64, buf []u8) !int

  // write_u8 writes a single byte value to the file `f`.
  // Note: if possible, use some of the other APIs, that write larger chunks of data, before using write_u8/1.
  pub fn (s File) write_u8(b u8) !

  // writeln writes the string `s` into the file, and appends a \n character.
  // It returns how many bytes were written, including the \n character.
  pub fn (s File) writeln(s string) !int

  // bitmask returns a 9 bit sequence in the order owner + group + others.
  // This is a valid bitmask to use with `os.chmod`.
  pub fn (s FileMode) bitmask() u32
  // Return the error message for display or logging. Use the error type for programmatic handling.
  pub fn (s FileNotOpenedError) msg() string

  // bitmask returns a 3 bit sequence in the order RWE, where the bit is set to 1 if the value is true or 0 otherwise.
  pub fn (s FilePermission) bitmask() u32

  // close releases all resources associated with the capture.
  pub fn (s IOCapture) close()

  // finish stops capturing, reads all captured data, and releases resources.
  pub fn (s IOCapture) finish() ([]string, []string)

  // stop restores the original stdout and stderr streams.
  // This should be called to resume normal console output
  pub fn (s IOCapture) stop()

  // bytes returns the mapped region as a zero-copy byte view.
  // The caller must keep the mapping open while using the view, must not resize or
  // free the view, and must not mutate a read_only view. The file must not be truncated
  // while the mapping is in use.
  pub fn (s Mmap) bytes() []u8

  // close unmaps the region and releases all handles. The bytes() view must
  // not be used afterwards. Closing twice is a no-op.
  pub fn (s Mmap) close()

  // len returns the mapped length in bytes.
  pub fn (s Mmap) len() u64

  // sync flushes writes through a read_write mapping to the file.
  // It returns an error for read-only or closed mappings.
  pub fn (s Mmap) sync() !

  // close closes the pipe and releases associated resources.
  pub fn (s Pipe) close()

  // read reads data from the pipe into the provided buffer.
  pub fn (s Pipe) read(mut buffer []u8) !int

  // slurp reads all data from the pipe until EOF.
  pub fn (s Pipe) slurp() []string

  // write writes data from the buffer to the pipe.
  pub fn (s Pipe) write(buffer []u8) !int

  // write_string writes data from the string to the pipe.
  pub fn (s Pipe) write_string(s string) !int

  // close frees the OS resources associated with the process.
  // It can be called multiple times, but will free the resources just once.
  // If the process has already finished, this sets the process state to
  // .closed, which is final.
  pub fn (s Process) close()
  // Release the storage owned by this instance. Discard outstanding views into its data before freeing it.
  pub fn (s Process) free()

  // is_alive query whether the process is still alive.
  pub fn (s Process) is_alive() bool

  // is_pending returns whether there is data to be read from child process's pipe corresponding to `pkind`.
  // For example `if p.is_pending(.stdout) { dump( p.stdout_read() ) }` will not block indefinitely.
  pub fn (s Process) is_pending(pkind ChildProcessPipeKind) bool

  // pipe_read reads a block of data, from the given pipe of the child process.
  // It will return `none`, if there is no data to be read, *without blocking*.
  pub fn (s Process) pipe_read(pkind ChildProcessPipeKind) ?string

  // run starts the new process.
  pub fn (s Process) run()

  // run_stopped starts a Unix child and waits for it to stop before exec.
  // Use signal_continue to let it execute once parent-side setup is complete.
  pub fn (s Process) run_stopped() !

  // set_args - set the arguments for the new process.
  // Pass literal arguments without shell quoting or escaping.
  pub fn (s Process) set_args(pargs []string)

  // set_environment - set a custom environment variable mapping for the new process.
  pub fn (s Process) set_environment(envs map[string]string)
  // Change the redirect stdio for `Process`.
  pub fn (s Process) set_redirect_stdio()

  // set_redirect_stdio_merged redirects both stdout and stderr to the stdout pipe.
  pub fn (s Process) set_redirect_stdio_merged()

  // set_stdin_path configures the new process to inherit an open file as its
  // standard input instead of creating a writable parent-side stdin pipe.
  pub fn (s Process) set_stdin_path(path string)

  // set_work_folder - set the initial working folder for the new process.
  // If you do not set it, it will reuse the current working folder of the parent process.
  pub fn (s Process) set_work_folder(path string)

  // signal_continue tell a stopped process to continue/resume its work.
  pub fn (s Process) signal_continue()

  // signal_kill kills the process, after that it is no longer running.
  // Call wait afterward to collect its exit status and release its resources.
  pub fn (s Process) signal_kill()

  // signal_pgkill kills the whole process group.
  pub fn (s Process) signal_pgkill()

  // signal_stop stops the process, you can resume it with p.signal_continue().
  pub fn (s Process) signal_stop()

  // signal_term terminates the process.
  pub fn (s Process) signal_term()

  // stderr_read reads a block of data from the child process stderr pipe.
  // It returns `''` immediately when there is currently no data to be read.
  pub fn (s Process) stderr_read() string

  // stderr_slurp will read from the stderr pipe.
  // It will block until it either reads all the data, or until the pipe is closed (end of file).
  pub fn (s Process) stderr_slurp() string

  // stdin_write will write the string `s`, to the stdin pipe of the child process.
  pub fn (s Process) stdin_write(s string)

  // stdout_read reads a block of data from the child process stdout pipe.
  // It returns `''` immediately when there is currently no data to be read.
  pub fn (s Process) stdout_read() string

  // stdout_slurp will read from the stdout pipe.
  // It will block until it either reads all the data, or until the pipe is closed (end of file).
  pub fn (s Process) stdout_slurp() string

  // wait waits for a process to finish, including one killed with signal_kill.
  // Note: You have to call p.wait(), otherwise a finished process
  // would get to a zombie state, and its resources will not get
  // released fully, until its parent process exits.
  // Note: This call will block the calling process until the child
  // process is finished.
  pub fn (s Process) wait()
  // Release the storage owned by this instance. Discard outstanding views into its data before freeing it.
  pub fn (s Result) free()
  // Return the error message for display or logging. Use the error type for programmatic handling.
  pub fn (s SizeOfTypeIs0Error) msg() string

  // get_filetype returns the FileType from the Stat struct.
  pub fn (s Stat) get_filetype() FileType

  // get_mode returns the file type and permissions (readable, writable, executable) in owner/group/others format.
  // Note: they will all be the same for Windows.
  pub fn (s Stat) get_mode() FileMode

  // abs_path joins the current working directory with the given `path` (if the `path` is relative), and returns the absolute path representation.
  pub fn abs_path(path string) string

  // This is defined in builtin because we use vectored exception handling
  // for our unhandled exception handler on windows
  // As a result this definition is commented out to prevent
  // duplicate definitions from displeasing the compiler
  // fn C.AddVectoredExceptionHandler(u32, VectoredExceptionHandler)
  pub fn add_vectored_exception_handler(first bool, handler VectoredExceptionHandler)

  // args_after returns all os.args, located *after* a specified `cut_word`.
  // When `cut_word` is NOT found, os.args is returned unmodified.
  pub fn args_after(cut_word string) []string

  // args_before returns all os.args, located *before* a specified `cut_word`.
  // When `cut_word` is NOT found, os.args is returned unmodified.
  pub fn args_before(cut_word string) []string

  // base returns the last element of path.
  // Trailing path separators are removed before extracting the last element.
  // If the path is empty, base returns ".". If the path consists entirely of separators, base returns a
  // single separator.
  // On Windows both `/` and `\` separate path elements. On other systems `\` does so only in
  // a path that has no `/`.
  pub fn base(path string) string

  // cache_dir returns the path to a *writable* user-specific folder, suitable for writing non-essential data.
  // See: https://specifications.freedesktop.org/basedir-spec/latest/ .
  // There is a single base directory relative to which user-specific non-essential
  // (cached) data should be written. This directory is defined by the environment
  // variable `$XDG_CACHE_HOME`.
  // `$XDG_CACHE_HOME` defines the base directory relative to which user specific
  // non-essential data files should be stored. If `$XDG_CACHE_HOME` is either not set
  // or empty, a default equal to `$HOME/.cache` should be used.
  // Note: This function ensures that the returned directory exists and panics if directory creation fails.
  pub fn cache_dir() string

  // chdir changes the current working directory to the new directory in `path`.
  pub fn chdir(path string) !

  // chmod change file access attributes of `path` to `mode`.
  // Octals like `0o600` can be used.
  pub fn chmod(path string, mode int) !

  // chown changes the owner and group attributes of `path` to `owner` and `group`.
  pub fn chown(path string, owner int, group int) !

  // clearenv removes all environment variables from the current process.
  // It is safe to call repeatedly, including when the environment is already empty.
  pub fn clearenv()

  // config_dir returns the path to the user configuration directory (depending on the platform).
  // On Windows, that is `%AppData%`.
  // On macOS, that is `~/Library/Application Support`.
  // On the rest, that is `$XDG_CONFIG_HOME`, or if that is not available, `~/.config`.
  // If the path cannot be determined, it returns an error.
  // (for example, when `$HOME` on Linux, or `%AppData%` on Windows is not defined)
  pub fn config_dir() !string

  // copy_file copies src's contents and basic permission bits (0o777) to dst,
  // following links. It rejects destinations that refer to the source object.
  // Read, write and permission-setting failures return an error.
  pub fn copy_file(src string, dst string) !

  // cp copies the file src to the file or directory dst. If dst specifies a directory, the file will be copied into dst
  // using the base filename from src. If dst specifies a file that already exists, it will be replaced by
  // default. Can be overridden to fail by setting fail_if_exists: true
  pub fn cp(src string, dst string, config CopyParams) !

  // cp_all will recursively copy `src` to `dst`, optionally overwriting files or dirs in `dst`.
  pub fn cp_all(src string, dst string, overwrite bool) !

  // create creates or opens a file at a specified location and returns a write-only `File` object.
  pub fn create(path string) !File

  // data_dir returns the path to a *writable* user-specific folder, suitable for writing application data.
  // On Windows, that is `%LocalAppData%`, or if that is not available,
  // `%USERPROFILE%/AppData/Local`.
  // On the rest, that is `$XDG_DATA_HOME`, or if that is not available,
  // `$HOME/.local/share`.
  // Note: This function ensures that the returned directory exists and panics if directory creation fails.
  pub fn data_dir() string

  // debugger_present returns a bool indicating if the process is being debugged.
  // Note: implementation available only on Darwin, FreeBSD, Linux, OpenBSD and
  // Windows. Otherwise, returns false.
  pub fn debugger_present() bool

  // dir returns all but the last element of path, typically the path's directory.
  // After dropping the final element, trailing slashes are removed.
  // If the path is empty, dir returns ".". If the path consists entirely of separators,
  // dir returns a single separator.
  // The returned path does not end in a separator unless it is the root directory.
  // On Windows both `/` and `\` separate path elements. On other systems `\` does so only in
  // a path that has no `/`.
  pub fn dir(path string) string

  // disk_usage returns disk usage of `path`.
  pub fn disk_usage(path string) !DiskUsage

  // ensure_folder_is_writable checks that `folder` exists, and is writable to the process, by creating an empty file in it, then deleting it.
  pub fn ensure_folder_is_writable(folder string) !

  // environ returns a map of all the current environment variables.
  // See: https://linux.die.net/man/5/environ for Unix platforms.
  // See: https://docs.microsoft.com/bg-bg/windows/win32/api/processenv/nf-processenv-getenvironmentstrings
  // for Windows OS.
  pub fn environ() map[string]string

  // error_posix returns a POSIX error:
  // Code defaults to last error (from C.errno)
  // Message defaults to POSIX error message for the error code
  pub fn error_posix(e SystemError) IError

  // error_win32 returns a Win32 API error:
  // example:
  // ```
  //    // save error code immediately, or it will be overwritten by other API
  //    // function calls, even by `str_intp`.
  //    code := int(C.GetLastError())
  //    error_win32(
  //       msg : 'some error'
  //       code : code
  //    )
  // ```
  // wrong usage:
  // ```
  //    error_win32(
  //        msg : 'some error ${path}'		// this will overwrite error code
  //        code : int(C.GetLastError())
  //    )
  // ```
  // Message defaults to Win 32 API error message for the error code
  pub fn error_win32(e SystemError) IError

  // exec starts the specified command with arguments, waits for it to complete, and returns its output.
  pub fn exec(args []string) Result

  // exec_opt returns the os.Result of executing `args`, or an error with its output on failure.
  pub fn exec_opt(args []string) !Result

  // exec_or_exit returns the os.Result of executing `args`, or exit with its output on failure.
  pub fn exec_or_exit(args []string) Result

  // exec_or_panic returns the os.Result of executing `args`, or panic with its output on failure.
  pub fn exec_or_panic(args []string) Result

  // executable returns the path name of the executable that started the current
  // process.
  pub fn executable() string

  // execve - loads and executes a new child process, *in place* of the current process.
  // The child process executable is located in `cmdpath`.
  // The arguments, that will be passed to it are in `args`.
  // You can pass environment variables to through `envs`.
  // Note: this function will NOT return when successful, since
  // the child process will take control over execution.
  pub fn execve(cmdpath string, cmdargs []string, envs []string) !

  // execvp - loads and executes a new child process, *in place* of the current process.
  // The child process executable is located in `cmdpath`.
  // The arguments, that will be passed to it are in `args`.
  // Note: this function will NOT return when successful, since
  // the child process will take control over execution.
  pub fn execvp(cmdpath string, cmdargs []string) !

  // existing_path returns the existing part of the given `path`.
  // An error is returned if there is no existing part of the given `path`.
  pub fn existing_path(path string) !string

  // exists returns true if `path` (file or directory) exists.
  //
  // Note that when used on symlinks, if the target of the symlink does not exist, the behavior of this function is complex.
  // On linux, mac, and similar systems, on such a symlink, this function returns false.
  // (This may make sense, in the sense that such a path does not contain anything readable.
  // It is also the same as the libc 'access' function, and may be familiar from that regard.
  // On the other hand, this case may be surprising, since it means this function can return "false" for a path that exists enough
  // that trying to create a new file or dir there subsequently (even aside from TOCTOU issues) will fail with EEXIST.)
  // On windows systems, a symlink with a target that does not exist, this function returns true.
  // Consider using lstat() for a less ambiguous result about whether a path is occupied or not;
  // whether lstat returns any result or a "not exists" error gives a clear indication of whether the path is occupied.
  pub fn exists(path string) bool

  // exists_in_system_path returns `true` if `prog` exists in the system's PATH.
  pub fn exists_in_system_path(prog string) bool

  // expand_env replaces ${var} or $var in s with the corresponding
  // environment variable values. Mirrors Go's os.ExpandEnv.
  // Undefined variables expand to an empty string; values are not expanded recursively.
  pub fn expand_env(s string) string

  // expand_tilde_to_home expands the character `~` in `path` to the user's home directory.
  // See also `home_dir()`.
  pub fn expand_tilde_to_home(path string) string

  // fd_close closes the file descriptor. It returns 0 on success.
  pub fn fd_close(fd int) int

  // fd_dup duplicates a file descriptor.
  pub fn fd_dup(fd int) int

  // fd_dup2 duplicates file descriptor `fd1` to descriptor number `fd2`
  // If `fd2` is already open, it is closed first before being reused.
  // Returns the new file descriptor on success, or -1 on error.
  pub fn fd_dup2(fd1 int, fd2 int) int

  // fd_is_pending returns true, when there is pending data, waiting to be read from file descriptor `fd`.
  // If the file descriptor is closed, or if reading from it, will block (there is no data), fd_is_pending returns false.
  pub fn fd_is_pending(fd int) bool

  // fd_read reads data from the file descriptor. It returns the read data, and how many bytes were read.
  // On signal interruption (EINTR), the read is retried so callers do not see spurious empty results
  // when a signal (for example a Boehm GC stop-the-world signal in a multi-threaded program) interrupts
  // a blocking read.
  pub fn fd_read(fd int, maxbytes int) (string, int)

  // fd_slurp reads all the remaining data from the file descriptor.
  pub fn fd_slurp(fd int) []string

  // fd_write writes the given string to the file descriptor.
  // It blocks until all the data in the string is written.
  pub fn fd_write(fd int, s string)

  // fifo_client connects to the endpoint at path for writing (blocks until a
  // server is waiting).
  pub fn fifo_client(path string) !&Fifo

  // fifo_server creates the endpoint at path and blocks until a client
  // connects, then returns it for reading. On POSIX path is a filesystem node
  // (removed by the caller when done); on Windows it is used as the pipe name.
  // mode is the POSIX permission bits (ignored on Windows).
  pub fn fifo_server(path string, mode u32) !&Fifo

  // file_ext will return the part after the last occurrence of `.` in `path`.
  // The `.` is included.
  // Examples:
  // ```v
  // assert os.file_ext('file.v') == '.v'
  // assert os.file_ext('.ignore_me') == ''
  // assert os.file_ext('.') == ''
  // ```
  pub fn file_ext(opath string) string

  // file_last_mod_unix returns the "last modified" time stamp of file in `path`.
  pub fn file_last_mod_unix(path string) i64

  // file_name will return all characters found after the last path separator.
  // file extension is included.
  // On Windows both `/` and `\` separate path elements. On other systems `\` does so only in
  // a path that has no `/`.
  pub fn file_name(path string) string

  // file_size returns the size in bytes, of the file located in `path`.
  // If an error occurs it returns 0.
  // Note that use of this on symbolic links on Windows returns always 0.
  pub fn file_size(path string) u64

  // fileno returns the file descriptor of an opened C file.
  pub fn fileno(cfile voidptr) int

  // find_abs_path_of_executable searches the environment PATH for the absolute path of the given executable name.
  pub fn find_abs_path_of_executable(exe_name string) !string

  // flush will flush the stdout buffer.
  pub fn flush()

  // fork will fork the current system process and return the pid of the fork.
  pub fn fork() int

  // from_slash returns the result of replacing each slash (`/`) character is path with a separator character.
  pub fn from_slash(path string) string

  // get_error_msg return error code representation in string.
  // The line break that FormatMessageW puts at the end of a system message is not
  // part of the result.
  pub fn get_error_msg(code int) string

  // Ref - https://docs.microsoft.com/en-us/cpp/c-runtime-library/reference/get-osfhandle?view=vs-2019
  // get_file_handle retrieves the operating-system file handle that is associated with the specified file descriptor.
  pub fn get_file_handle(path string) HANDLE

  // get_line returns a one-line string from stdin, removing its CRLF or LF line ending.
  pub fn get_line() string

  // get_lines returns an array of strings read from stdin.
  // reading is stopped when an empty line is read.
  pub fn get_lines() []string

  // get_lines_joined returns a string of the values read from stdin.
  // reading is stopped when an empty line is read.
  pub fn get_lines_joined() string

  // Ref - https://docs.microsoft.com/en-us/windows/win32/api/libloaderapi/nf-libloaderapi-getmodulefilenamea
  // get_module_filename retrieves the fully qualified path for the file that contains the specified module.
  // The module must have been loaded by the current process.
  pub fn get_module_filename(handle HANDLE) !string

  // get_raw_line returns a one-line string from stdin along with `\n` if there is any.
  pub fn get_raw_line() string

  // get_raw_lines reads *all* input lines from stdin, as an array of strings.
  // Note: unlike os.get_lines, empty lines (that contain only `\r\n` or `\n`),
  // will be present in the output.
  // Reading is stopped, only on EOF of stdin.
  pub fn get_raw_lines() []string

  // get_raw_lines_joined reads *all* input lines from stdin.
  // It returns them as one large string. Note: unlike os.get_lines_joined,
  // empty lines (that contain only `\r\n` or `\n`), will be present in
  // the output.
  // Reading is stopped, only on EOF of stdin.
  pub fn get_raw_lines_joined() string

  // get_raw_stdin reads all bytes from stdin until EOF, preserving newlines and NUL bytes.
  pub fn get_raw_stdin() []u8

  // get_trimmed_lines reads *all* input lines from stdin, as an array of strings.
  // The ending new line characters `\r` and `\n`, are removed from each line.
  // Note: unlike os.get_lines, empty lines will be present in the output as empty strings ''.
  // Reading is stopped, only on EOF of stdin.
  pub fn get_trimmed_lines() []string

  // getegid returns the effective group ID of the calling process.
  pub fn getegid() int

  // getenv returns the value of the environment variable named by the key.
  // If there is not one found, it returns an empty string ''.
  pub fn getenv(key string) string

  // getenv_opt returns the value of a given environment variable.
  // Returns `none` if the environment variable does not exist.
  pub fn getenv_opt(key string) ?string

  // geteuid returns the effective user ID of the calling process.
  pub fn geteuid() int

  // getgid returns the real group ID of the calling process.
  pub fn getgid() int

  // getpid returns the process ID (PID) of the calling process.
  pub fn getpid() int

  // getppid returns the process ID of the parent of the calling process.
  pub fn getppid() int

  // getuid returns the real user ID of the calling process.
  pub fn getuid() int

  // getwd returns the absolute path of the current directory.
  pub fn getwd() string

  // glob function searches for all the pathnames matching patterns and returns a
  // sorted list of found pathnames.
  // On Unix, each * matches zero or more characters within a path component;
  // literal pieces between multiple stars must occur in order without overlapping.
  pub fn glob(patterns ...string) ![]string

  // home_dir returns the path to the current user's home directory.
  pub fn home_dir() string

  // hostname returns the hostname (system's DNS name) or POSIX error message if the hostname call fails.
  pub fn hostname() !string

  // inode returns the metadata of the file/inode, containing inode type, permission information, size and modification time.
  // It supports Windows for regular files, but it doesn't matter if you use owner, group or others when checking permissions on Windows.
  // if a symlink is targeted, it returns info on the link, not the target.
  pub fn inode(path string) FileInfo

  // input returns a one-line string from stdin, after printing a prompt.
  // Returns `<EOF>` in case of an error (end of input).
  pub fn input(prompt string) string

  // input_opt returns a one-line string from stdin, after printing a prompt.
  // Returns `none` in case of an error (end of input).
  pub fn input_opt(prompt string) ?string

  // input_password prompts the user for a password-like secret.
  // It disables the terminal echo during user input and resets it back to normal when done.
  pub fn input_password(prompt string) !string

  // is_abs_path returns `true` if the given `path` is absolute.
  // On Windows it also accepts paths rooted on the current drive, such as `\x`
  // or `/x`; these do not specify a drive. UNC paths require a server and share,
  // so a bare doubled separator (`//` or `\\`) returns false.
  pub fn is_abs_path(path string) bool

  // is_absolute reports whether path is rooted at '/' on POSIX, or names a
  // drive root or UNC volume on Windows. Windows drive-relative paths such as
  // 'C:file' and paths rooted on the current drive such as '/file' are relative.
  pub fn is_absolute(path string) bool

  // is_atty returns 1 if the `fd` file descriptor is open and refers to a terminal.
  pub fn is_atty(fd int) int

  // is_dir returns a `bool` indicating whether the given `path` is a directory.
  pub fn is_dir(path string) bool

  // is_dir_empty will return a `bool` whether or not `path` is empty.
  // Note that it will return `true` if `path` does not exist.
  pub fn is_dir_empty(path string) bool

  // is_executable returns `true` if `path` is executable.
  // Warning: `is_executable()` is known to cause a TOCTOU vulnerability when used incorrectly
  // (for more information: https://github.com/vlang/v/blob/master/vlib/os/README.md).
  pub fn is_executable(path string) bool

  // is_exist reports whether err was caused by a path that already exists.
  pub fn is_exist(err IError) bool

  // is_file returns a `bool` indicating whether the given `path` is a file.
  pub fn is_file(path string) bool

  // is_link returns a boolean indicating whether `path` is a link.
  // Warning: `is_link()` is known to cause a TOCTOU vulnerability when used incorrectly
  // (for more information: https://github.com/vlang/v/blob/master/vlib/os/README.md).
  pub fn is_link(path string) bool

  // is_main_thread returns whether the current thread is the main thread.
  pub fn is_main_thread() bool

  // is_not_exist reports whether err was caused by a path that does not exist.
  pub fn is_not_exist(err IError) bool

  // is_path_separator reports whether c separates path elements on this
  // platform (both '/' and '\\' on Windows, '/' elsewhere).
  pub fn is_path_separator(c u8) bool

  // is_permission_denied reports whether err was caused by a permission failure.
  // It accepts both EACCES and EPERM.
  pub fn is_permission_denied(err IError) bool

  // is_readable returns `true` if `path` is readable.
  // Warning: `is_readable()` is known to cause a TOCTOU vulnerability when used incorrectly
  // (for more information: https://github.com/vlang/v/blob/master/vlib/os/README.md).
  pub fn is_readable(path string) bool

  // is_writable returns `true` if `path` is writable.
  // Warning: `is_writable()` is known to cause a TOCTOU vulnerability when used incorrectly
  // (for more information: https://github.com/vlang/v/blob/master/vlib/os/README.md).
  pub fn is_writable(path string) bool

  // join_path joins any number of path elements into a single path, separating
  // them with a platform-specific path_separator. Empty elements are ignored.
  // Windows platform output will rewrite forward slashes to backslash.
  // An absolute first nonempty element retains its root when base is empty.
  // A component naming only the current directory remains `.`.
  // Consider looking at the unit tests in os_test.v for semi-formal API.
  pub fn join_path(base string, dirs ...string) string

  // join_path_single appends the `elem` after `base`, separated with a
  // platform-specific path_separator. Empty elements are ignored.
  // An absolute elem retains its root when base is empty.
  // An elem naming only the current directory remains `.`.
  pub fn join_path_single(base string, elem string) string

  // last_error returns a V error, formed by the last libc error (from
  // `GetLastError()` on windows and from `errno` on !windows).
  pub fn last_error() IError

  // link creates a new link (also known as a hard link) to an existing file.
  // It returns a POSIX error message, if it can not do so.
  pub fn link(origin string, target string) !

  // local_bin_dir returns `$HOME/.local/bin`, which is *guaranteed* to be in the PATH of the current user.
  // It is compatible with stributions, following the XDG spec from https://specifications.freedesktop.org/basedir-spec/latest/ :
  // > User-specific executable files may be stored in `$HOME/.local/bin`.
  // > Distributions should ensure this directory shows up in the UNIX $PATH environment variable, at an appropriate place.
  // Note: This function ensures that the returned directory exists and panics if directory creation fails.
  pub fn local_bin_dir() string

  // log will print "os.log: "+`s` ...
  pub fn log(s string)

  // loginname returns the name of the user logged in on the controlling terminal of the process.
  // It returns a POSIX error message, if the getlogin call fails.
  pub fn loginname() !string

  // ls returns ![]string of the files and dirs in the given `path` ( os.ls uses C.readdir ). Symbolic links are returned to be files. For recursive list see os.walk functions.
  // The entries come in the order the operating system reports them, which os.ls does not sort.
  // That order differs between platforms and filesystems, so call `.sort()` on the result when
  // a stable order is needed.
  // See also: `os.walk`, `os.walk_ext`, `os.is_dir`, `os.is_file`
  // Example:
  // ```
  //   entries := os.ls(os.home_dir()) or { [] }
  //   for entry in entries {
  //     if os.is_dir(os.join_path(os.home_dir(), entry)) {
  //       println('dir: ${entry}')
  //     } else {
  //       println('file: ${entry}')
  //     }
  //   }
  // ```
  pub fn ls(path string) ![]string

  // lstat is the same as stat() for Windows, including reporting symbolic links as regular files.
  // Unlike stat(), it can also report a dangling symbolic link.
  pub fn lstat(path string) !Stat

  // mkdir creates a new directory with the specified path.
  pub fn mkdir(path string, params MkdirParams) !

  // mkdir_all creates all directories in `path`, allowing concurrent creation of the same directories.
  pub fn mkdir_all(opath string, params MkdirParams) !

  // mmap_create creates (or truncates) path to len bytes and maps it read-write,
  // zero-filled. len must be positive.
  pub fn mmap_create(path string, len u64) !&Mmap

  // mmap_open maps the whole file at path. Missing and empty files are errors
  // (use mmap_create for those).
  pub fn mmap_open(path string, mode MmapMode) !&Mmap

  // mv moves files or folders from `src` to `dst`.
  pub fn mv(source string, target string, opts MvParams) !

  // mv_by_cp copies files or folders from `source` to `target`.
  // If copying is successful, `source` is deleted.
  // It may be used when the paths are not on the same mount/partition.
  pub fn mv_by_cp(source string, target string, opts MvParams) !

  // new_process - create a new process descriptor.
  // Note: new does NOT start the new process.
  // That is done because you may want to customize it first,
  // by calling different set_ methods on it.
  // In order to start it, call p.run() or p.wait()
  // The filename and arguments are used literally, without shell or environment expansion.
  pub fn new_process(filename string) &Process

  // norm_path returns the normalized version of the given `path`
  // by resolving backlinks (..), turning forward slashes into
  // back slashes on a Windows system and eliminating:
  // - references to current directories (.)
  // - redundant path separators
  // - the last path separator
  pub fn norm_path(path string) string

  // open tries to open a file from a given path for reading.
  pub fn open(path string) !File

  // open_append tries to open a file from a given path.
  // If successful, it and returns a `File` for appending.
  pub fn open_append(path string) !File

  // open_file tries to open or create a file with custom flags and permissions.
  // On Unix-like systems the file is close-on-exec: programs started later do not
  // inherit it.
  pub fn open_file(path string, mode string, options ...int) !File

  // open_uri opens a given uri.
  pub fn open_uri(uri string) !

  // page_size returns the page size in bytes.
  pub fn page_size() int

  // parent_dir returns the parent directory of the given `path`, or an empty
  // string when `path` has no parent. A path has no parent when it is a
  // filesystem root (`/`, `C:\`, `\\server\share`, `\\?\UNC\server\share`), the
  // current directory reference `.`, a single element with no directory in it
  // (`file.v`), or a Windows drive relative path (`C:`, `C:file.v`,
  // `C:dir\file.v`), which resolves against the current directory *of that
  // drive* - state the caller cannot see, and which every one of its ancestors
  // shares, so none of them is safe to hand back.
  // A separator is any byte the platform accepts as one, so a Windows path may
  // mix `/` and `\` freely, and trailing separators are ignored: they name the
  // same directory, so `parent_dir('/a/b/')` is `/a`, exactly like `/a/b`.
  //
  // Every value parent_dir returns is safe to probe directly, and that is what
  // separates it from `dir`, which has two Windows answers that resolve against
  // a current directory rather than against the path they came from:
  // `dir('C:')` is the relative `.`, and `dir(r'C:\outside')` is the bare volume
  // `C:`, which names the current directory *on drive C*, not its root.
  // parent_dir reports "no parent" for the first and the absolute root `C:\` for
  // the second, so a parent directory walk can neither escape the drive nor
  // probe a drive relative path on the way up.
  pub fn parent_dir(path string) string

  // path_rel returns a path which, resolved against basepath, reaches targpath.
  // It follows Go's path/filepath.Rel, except that the result is always
  // normalized: both paths are normalized first, `.` is returned when they name
  // the same path, and an error is returned when targpath cannot be expressed
  // relative to basepath. That happens when one path is absolute and the other is
  // not, when the two paths are on different Windows volumes, or when, after the
  // leading components it shares with targpath, basepath still contains `..`.
  // path_rel is purely lexical: it does not access the filesystem, resolve
  // symlinks or use the working directory. Pass the paths through `os.real_path`
  // or `os.abs_path` first if that matters.
  //
  // Example:
  // ```v
  // assert os.path_rel('/a/b', '/a/b/c')! == 'c'
  // assert os.path_rel('/a/b', '/a/c')! == os.join_path('..', 'c')
  // ```
  pub fn path_rel(basepath string, targpath string) !string

  // pipe creates a new pipe for inter-process communication.
  pub fn pipe() !Pipe

  // posix_get_error_msg returns error code representation in string.
  pub fn posix_get_error_msg(code int) string

  // Turns the given bit on or off, depending on the `enable` parameter.
  pub fn posix_set_permission_bit(path_s string, mode u32, enable bool)

  // quoted path - return a quoted version of the path, depending on the platform.
  pub fn quoted_path(path string) string

  // read_apk_asset returns all the data located at `path`.
  // `path` is expected to be relative to the APK/AAB `assets` directory.
  pub fn read_apk_asset(path string) ![]u8

  // read_bytes returns all bytes read from file in `path`.
  pub fn read_bytes(path string) ![]u8

  // read_file reads the file in `path` and returns the contents.
  pub fn read_file(path string) !string

  // read_file_array reads an array of `T` values from file `path`.
  pub fn read_file_array(path string) []T

  // read_lines reads the file in `path` into an array of lines.
  pub fn read_lines(path string) ![]string

  // readlink reads the target of a symbolic link.
  // It returns a POSIX error message if it can not do so.
  //
  // Note that the target of a symbolic link can be any string:
  // it is often used to point to another path, but the target is not guaranteed
  // to resolve as a path, nor to point to a path that exists.
  pub fn readlink(path string) !string

  // real_path returns the full absolute path for fpath, with all relative ../../, symlinks and so on resolved.
  // See http://pubs.opengroup.org/onlinepubs/9699919799/functions/realpath.html
  // Also https://insanecoding.blogspot.com/2007/11/pathmax-simply-isnt.html
  // and https://insanecoding.blogspot.com/2007/11/implementing-realpath-in-c.html
  // On Windows, extended-length path prefixes like `\\?\` and `\\?\UNC\` are normalized back
  // to standard DOS and UNC paths.
  // Note: this particular rabbit hole is *deep* ...
  pub fn real_path(fpath string) string

  // rename renames the file or folder from `src` to `dst`.
  // Use mv to move or rename a file in a platform independent manner.
  pub fn rename(src string, dst string) !

  // rename_dir renames the folder from `src` to `dst`.
  // Use mv to move or rename a file in a platform independent manner.
  pub fn rename_dir(src string, dst string) !

  // resource_abs_path returns an absolute path, for the given `path`.
  // (the path is expected to be relative to the executable program)
  // See https://discordapp.com/channels/592103645835821068/592294828432424960/630806741373943808
  // It gives a convenient way to access program resources like images, fonts, sounds and so on,
  // *no matter* how the program was started, and what is the current working directory.
  pub fn resource_abs_path(path string) string

  // rm removes file in `path`.
  // On Windows it clears the file's read-only attribute for deletion and preserves
  // its other attributes. If deletion fails, it attempts to restore the original attributes.
  // A directory symlink or junction is removed itself, without touching its target.
  pub fn rm(path string) !

  // rmdir removes a specified directory.
  pub fn rmdir(path string) !

  // rmdir_all recursively removes the specified directory.
  // It continues after deletion errors and returns the first error's message and code.
  pub fn rmdir_all(path string) !

  // same_file reports whether a and b refer to the same filesystem object,
  // following symbolic links. Hard links compare equal; distinct copies do not.
  // Missing or inaccessible paths return an error.
  pub fn same_file(a string, b string) !bool

  // setenv sets the value of an environment variable with `name` to `value`.
  pub fn setenv(name string, value string, overwrite bool) int

  // short_path is a Windows-only helper that returns the DOS 8.3 short path.
  // On non-Windows platforms it simply returns the given path unchanged,
  // so that callers guarded by `$if windows { ... }` type-check on other targets.
  pub fn short_path(path string) string

  // sigint_to_signal_name will translate `si` signal integer code to it's string code representation.
  pub fn sigint_to_signal_name(si int) string

  // signal_ignore to mask system signals, e.g.: signal_ignore(.pipe, .urg, ...).
  pub fn signal_ignore(args ...Signal)

  // signal will assign `handler` callback to be called when `signum` signal is received.
  pub fn signal_opt(signum Signal, handler SignalHandler) !SignalHandler

  // split_args parses a directive or tool response into literal argv elements.
  // Quotes and quoting backslash escapes group text; no shell expansion is performed.
  pub fn split_args(input string) ![]string

  // split_path will split `path` into (`dir`,`filename`,`ext`).
  // On Windows both `/` and `\` separate path elements. On other systems `\` does so only in
  // a path that has no `/`.
  // Examples:
  // ```v
  // dir,filename,ext := os.split_path('/usr/lib/test.so')
  // assert [dir,filename,ext] == ['/usr/lib','test','.so']
  // ```
  pub fn split_path(path string) (string, string, string)

  // start_new_command_args starts a program with literal arguments and merged output.
  // Use read_line(), eof, close(), and exit_code to stream its output.
  // Standard input is empty; use Process for interactive input.
  pub fn start_new_command_args(args []string) !CommandArgs

  // stat returns metadata for the given file/folder.
  // It will return a POSIX error message, if it can not do so.
  // Pre-1970 timestamps are read from the target's Win32 file information.
  // Trailing directory separators are supported with both legacy and current CRTs.
  // C._wstat64() can be used on 32- and 64-bit Windows per
  // https://learn.microsoft.com/en-us/cpp/c-runtime-library/reference/stat-functions?view=msvc-170
  pub fn stat(path string) !Stat

  // state_dir returns a *writable* folder user-specific folder.
  // It is suitable for storing state data, that should persist between (application) restarts,
  // but that is not important or portable enough to the user that it should be stored in os.data_dir().
  // See: https://specifications.freedesktop.org/basedir-spec/latest/ .
  // `$XDG_STATE_HOME` defines the base directory relative to which user-specific state files should be stored.
  // If `$XDG_STATE_HOME` is either not set or empty, a default equal to
  // `$HOME/.local/state should be used`.
  // It may contain:
  // * actions history (logs, history, recently used files, …)
  // * current state of the application that can be reused on a restart (view, layout, open files, undo history, …)
  // Note: This function ensures that the returned directory exists and panics if directory creation fails.
  pub fn state_dir() string

  // stderr returns an os.File for stderr.
  pub fn stderr() File

  // stdin returns an os.File for stdin.
  pub fn stdin() File

  // stdio_capture starts capturing stdout and stderr by redirecting them to pipes.
  // Example:
  // ```v
  //    	import os
  //    	unbuffer_stdout()
  //    	mut cap := os.stdio_capture()!
  //    	println('hello println')
  //    	eprintln('hello eprintln')
  //    	cap.stop()
  //    	sout := cap.stdout.slurp()
  //    	serr := cap.stderr.slurp()
  //    	cap.close()
  //    	assert sout == ['hello println\n']
  //    	assert serr == ['hello eprintln\n']
  // ```
  // or
  // ```v
  //    	import os
  //    	unbuffer_stdout()
  //    	mut cap := os.stdio_capture()!
  //    	println('hello println')
  //    	eprintln('hello eprintln')
  //    	eprintln('World eprintln')
  //    	println('World println')
  //    	sout, serr := cap.finish()
  //    	assert sout == ['hello println\nWorld println\n']
  //    	assert serr == ['hello eprintln\nWorld eprintln\n']
  // ```
  pub fn stdio_capture() !IOCapture

  // stdout returns an os.File for stdout.
  pub fn stdout() File

  // symlink creates a symbolic link and preserves the Win32 error code on failure.
  pub fn symlink(origin string, target string) !

  // symlink creates a symbolic link named link_name, which points to target.
  // It returns a POSIX error message, if it can not do so.
  pub fn symlink(target string, link_name string) !

  // system_args runs a program with literal arguments and inherited standard streams.
  // It waits for the program and returns its exit code without invoking a shell.
  pub fn system_args(args []string) int

  // temp_dir returns the path to a folder, that is suitable for storing temporary files.
  pub fn temp_dir() string

  // to_slash returns the result of replacing each separator character in path with a slash (`/`).
  pub fn to_slash(path string) string

  // truncate changes the size of the file located in `path` to `len`.
  // Note that changing symbolic links on Windows only works as admin.
  pub fn truncate(path string, len u64) !

  // uname returns information about the platform on which the program is running.
  // For example:
  // ```v ignore
  // os.Uname{
  //     sysname: 'Linux'
  //     nodename: 'nemesis'
  //     release: '5.15.0-57-generic'
  //     version: '#63~20.04.1-Ubuntu SMP Wed Nov 30 13:40:16 UTC 2022'
  //     machine: 'x86_64'
  // }
  // ```
  // where the fields have the following meaning:
  // - `sysname` is the name of this implementation of the operating system
  // - `nodename` is the name of this node within an implementation-dependent communications network
  // - `release` is the current release level of this implementation
  // - `version` is the current version level of this release
  // - `machine` is the name of the hardware type, on which the system is running
  //
  // See also https://pubs.opengroup.org/onlinepubs/7908799/xsh/sysutsname.h.html
  pub fn uname() Uname

  // unsetenv clears an environment variable with `name`.
  pub fn unsetenv(name string) int

  // user_cache_dir returns the user cache directory: LOCALAPPDATA on Windows,
  // or XDG_CACHE_HOME on POSIX. Empty values use AppData/Local or ~/.cache.
  // A nonempty XDG_CACHE_HOME must be absolute.
  pub fn user_cache_dir() !string

  // user_config_dir returns the configuration directory: APPDATA on Windows,
  // or XDG_CONFIG_HOME on POSIX. Empty values use AppData/Roaming or ~/.config.
  // A nonempty XDG_CONFIG_HOME must be absolute.
  pub fn user_config_dir() !string

  // user_home_dir returns the nonempty HOME directory on POSIX or USERPROFILE
  // on Windows. Windows can also use HOMEDRIVE together with HOMEPATH.
  // It returns an error when the platform's home variables are unavailable.
  pub fn user_home_dir() !string

  // user_names returns an array containing the names of all users on the system.
  pub fn user_names() ![]string

  // user_os returns the current user's operating system name.
  pub fn user_os() string

  // utime changes the access and modification times of the file or directory at path.
  // Times are Unix timestamps in seconds. Failures preserve the Win32 error code.
  pub fn utime(path string, actime i64, modtime i64) !

  // vfopen returns an opened C file, given its path and open mode.
  // Note: os.vfopen is useful for compatibility with C libraries, that expect `FILE *`.
  // If you write pure V code, os.create or os.open are more convenient.
  // On Unix-like systems the file is close-on-exec: programs started later do not
  // inherit it.
  pub fn vfopen(path string, mode string) !&C.FILE

  // vmodules_dir returns the path to a folder, where v stores its global modules.
  pub fn vmodules_dir() string

  // vmodules_paths returns a list of paths, where v looks up for modules.
  // You can customize it through setting the environment variable `VMODULES`.
  pub fn vmodules_paths() []string

  // volume_name returns the Windows drive or UNC volume prefix of path, or an
  // empty string on other platforms.
  pub fn volume_name(path string) string

  // vtmp_dir returns the path to a folder, that is writable to V programs, *and* specific to the OS user.
  // It can be overridden by setting the env variable `VTMP`.
  // Note: This function ensures that the returned directory exists and panics if directory creation fails.
  pub fn vtmp_dir() string

  // wait blocks the calling process until one of its child processes exits or a signal is received.
  // After child process terminates, parent continues its execution after wait system call instruction.
  pub fn wait() int

  // wait4 blocks until the child process `pid` exits and writes its status to `status`.
  // `options` takes the target system's own W* values (for example WNOHANG) in every
  // build mode, including -freestanding and -syscalls.
  // When `rusage` is not nil, it must point to a `struct rusage`, which receives the
  // child's resource usage (on illumos, like its libc, only the approximate user and
  // system times are filled).
  pub fn wait4(pid int, status &int, options int, rusage voidptr) int

  // walk traverses the given directory `path`.
  // When a file is encountered, it will call the callback `f` with current file as argument.
  // A link is passed to `f` too, and is not followed, also when it leads to a directory.
  // Except on Windows and Linux, whether a directory is a link is looked up right before the walk
  // lists it, so a directory that another process replaces by a link between that lookup and the
  // listing is still entered.
  // The entries of each directory are visited in the order of `os.ls`, which is not sorted and
  // differs between platforms and filesystems. For a walk in lexical order, see: `os.walk_dir`
  // On Windows, what an entry is comes from the listing of its directory. Only what was listed
  // as a directory is opened, without following a link, and what was opened is then asked what
  // it is and listed, so a directory that was replaced by a link is not entered. On a file system
  // that can not list a directory through what was opened, the directory is listed by its name
  // once it has said that it is no link, and is entered when it is replaced by a link right then,
  // as on systems other than Windows and Linux. An entry that
  // was listed as a file or as a link is passed to `f` and not entered, also when the callback
  // or another process has replaced it by a directory before the walk reaches it, and also when
  // its name ends in a dot or a space and a directory has that name without the ending.
  // A directory, the root included, is opened under its name with a separator after it, so a
  // directory that has the name of a device, such as `NUL` or `CON`, and one whose name ends
  // in a space, is entered like any other.
  // A root that is only separators, such as `\` or `/`, is not walked.
  // On Linux, what an entry is comes from the listing of its directory too, where the file system
  // says it there. What was listed as a directory is opened without following a link, so a
  // directory that was replaced by a link is not entered. An entry that was listed as a file or
  // as a link is passed to `f` and not entered, also when it has been replaced by a directory
  // before the walk reaches it. An entry whose kind the listing does not say is looked up by name,
  // as on other systems, and is entered when it is a directory by then.
  // On Windows and on Linux, that a link is not followed holds for the directory that is opened.
  // A directory is opened by its path, so when a directory above it is replaced by a link while
  // its entries are still to be visited, the walk goes through that link, as on other systems.
  // Note: walk can be called even for deeply nested folders,
  // since it does not recurse, but processes them iteratively.
  // For listing only one level deep, see: `os.ls`
  pub fn walk(path string, f fn (string))

  // walk_dir traverses the directory tree rooted at `root` and calls `cb` for
  // every entry, directories included, in lexical order. It is the counterpart of
  // Go's filepath.WalkDir.
  //
  // Returning `.skip_dir` leaves the directory that was just reported unread,
  // which is what makes pruning a large tree possible; on a non-directory it has no
  // effect. Returning `.stop` ends the walk immediately, and walk_dir then returns
  // no error. An entry that cannot be read, or a directory that cannot be listed,
  // is reported through `entry.err` (see WalkDirFn) rather than aborting the walk,
  // and walk_dir itself only fails when `root` is empty; a missing `root` is
  // reported to the callback.
  //
  // Symlinks are reported but never followed, and that includes a symlinked `root`;
  // pass `os.real_path(root)` to walk the directory it points to.
  //
  // Like walk, walk_dir iterates rather than recurses, so tree depth costs no stack.
  //
  // Example:
  // ```v
  // os.walk_dir('/srv/app', fn (path string, entry os.WalkDirEntry) os.WalkDirAction {
  //     if err := entry.err {
  //         eprintln('skipping ${path}: ${err}')
  //         return .proceed
  //     }
  //     if entry.is_dir && entry.name == '.git' {
  //         return .skip_dir
  //     }
  //     println(path)
  //     return .proceed
  // }) or { panic(err) }
  // ```
  pub fn walk_dir(root string, cb WalkDirFn) !

  // walk_ext returns a recursive list of all files in `path` ending with `ext`.
  // The files of each directory come in the order of `os.ls`, which is not sorted and differs
  // between platforms and filesystems. Call `.sort()` on the result when a stable order is needed.
  // For listing only one level deep, see: `os.ls`
  pub fn walk_ext(path string, ext string, opts WalkParams) []string

  // walk_with_context traverses the given directory `path`.
  // For each encountered file *and* directory, it will call your `fcb` callback,
  // passing it the arbitrary `context` in its first parameter,
  // and the path to the file in its second parameter.
  // A link is passed to `fcb` too, and is not followed, also when it leads to a directory.
  // Except on Windows and Linux, whether a directory is a link is looked up right before the walk
  // lists it, so a directory that another process replaces by a link between that lookup and the
  // listing is still entered.
  // The entries of each directory are visited in the order of `os.ls`, which is not sorted and
  // differs between platforms and filesystems. For a walk in lexical order, see: `os.walk_dir`
  // On Windows, what an entry is comes from the listing of its directory. Only what was listed
  // as a directory is opened, without following a link, and what was opened is then asked what
  // it is and listed, so a directory that was replaced by a link is not entered. On a file system
  // that can not list a directory through what was opened, the directory is listed by its name
  // once it has said that it is no link, and is entered when it is replaced by a link right then,
  // as on systems other than Windows and Linux. An entry that
  // was listed as a file or as a link is passed to `fcb` and not entered, also when the callback
  // or another process has replaced it by a directory before the walk reaches it, also when `fcb`
  // does so on being passed it, and also when
  // its name ends in a dot or a space and a directory has that name without the ending.
  // A directory, the root included, is opened under its name with a separator after it, so a
  // directory that has the name of a device, such as `NUL` or `CON`, and one whose name ends
  // in a space, is entered like any other.
  // A root that is only separators, such as `\` or `/`, is not walked.
  // On Linux, what an entry is comes from the listing of its directory too, where the file system
  // says it there. What was listed as a directory is opened without following a link, so a
  // directory that was replaced by a link is not entered. An entry that was listed as a file or
  // as a link is passed to `fcb` and not entered, also when it has been replaced by a directory
  // before the walk reaches it, or by `fcb` on being passed it. An entry whose kind the listing does
  // not say is looked up by name, as on other systems, and is entered when it is a directory by then.
  // On Windows and on Linux, that a link is not followed holds for the directory that is opened.
  // A directory is opened by its path, so when a directory above it is replaced by a link while
  // its entries are still to be visited, the walk goes through that link, as on other systems.
  // Note: walk_with_context can be called even for deeply nested folders,
  // since it does not recurse, but processes them iteratively.
  // For listing only one level deep, see: `os.ls`
  pub fn walk_with_context(path string, context voidptr, fcb FnWalkContextCB)

  // windows_volume returns the volume name from the given `path` on a Windows system.
  // An empty string is returned if no Windows volume is present.
  // Examples (on a Windows system):
  // ```v
  // assert os.windows_volume(r'C:\path\to\file.v') == 'C:'
  // assert os.windows_volume('D:') == 'D:'
  // assert os.windows_volume(r'\\Host\share\files\file.v') == r'\\Host\share'
  // ```
  pub fn windows_volume(path string) string

  // write_bytes writes all the `bytes` to `path`.
  pub fn write_bytes(path string, bytes []u8) !

  // write_file writes `text` data to a file with the given `path`.
  // If `path` already exists, it will be overwritten.
  pub fn write_file(path string, text string) !

  // write_file_array writes the data in `buffer` to a file in `path`.
  // The file is closed on both success and write failure.
  pub fn write_file_array(path string, buffer array) !

  // write_lines writes the given array of `lines` to `path`.
  // The lines are separated by `\n` .
  pub fn write_lines(path string, lines []string) !

  // The directory entry of Linux, with its fields in the order in which glibc, musl and bionic
  // lay them out on a 64-bit system. A backend that takes the layout of a C struct from its V
  // declaration, as the native backend does, reads `d_type` and `d_name` where this puts them.
  pub struct C {
  pub:

    // Pointer to the Asset Manager instance for the application.
    assetManager &AssetManager

    // (jobject) The NativeActivity object handle.
    clazz voidptr

    // (JNIEnv *) JNI context for the main thread of the app.
    env voidptr

    // Path to this application's external (removable/mountable) data directory.
    externalDataPath &char

    // This is the native instance of the application.
    instance voidptr

    // Path to this application's internal data directory.
    internalDataPath &char

    // Available starting with Honeycomb: path to the directory containing the application's OBB files (if any).
    obbPath &char

    // The platform's SDK version code.
    sdkVersion int
    // Tv nsec of `C`. The directory entry of Linux, with its fields in the order in which glibc, musl and bionic lay them out on a 64-bit system.
    tv_nsec i64
    // Tv sec of `C`. The directory entry of Linux, with its fields in the order in which glibc, musl and bionic lay them out on a 64-bit system.
    tv_sec i64
    // Tv sec of `C`. The directory entry of Linux, with its fields in the order in which glibc, musl and bionic lay them out on a 64-bit system.
    tv_sec u64
    // Tv usec of `C`. The directory entry of Linux, with its fields in the order in which glibc, musl and bionic lay them out on a 64-bit system.
    tv_usec u64

    // (JavaVM *) The global handle on the process's Java VM.
    vm voidptr
  }

  // Command represents a running shell command, that the parent process
  // wishes to monitor for output on its stdout pipe.
  pub struct Command {
  pub:
    // Flag indicating EOF for `Command`. Used by `read_line()`.
    eof bool
    // Exit code of `Command`. Used by `close()`.
    exit_code int
    // Path of `Command`. Example initializer: `path: 'cat'`.
    path string
    // Flag indicating redirect stdout for `Command`. Example initializer: `redirect_stdout: true`.
    redirect_stdout bool
  }

  // CommandArgs streams merged output from a program started with literal arguments.
  pub struct CommandArgs {
  pub:
    // Flag indicating EOF for `CommandArgs`. Used by `read_line()`.
    eof bool
    // Exit code of `CommandArgs`. Used by `close()`.
    exit_code int
    // Path of `CommandArgs`. Returned by `os.start_new_command_args()`.
    path string
  }
  // Represents context record in `os`. Refer to the type as `ContextRecord` in declarations that use this module.
  pub struct ContextRecord {
  }
  // Options for copy in `os`. Pass to `os.cp()`.
  pub struct CopyParams {
  pub:
    // Controls fail if exists for `CopyParams`. Used by `cp()`.
    fail_if_exists bool
  }
  // Represents disk usage in `os`. Returned by `os.disk_usage()`.
  pub struct DiskUsage {
  pub:
    // Available of `DiskUsage`. Returned by `os.disk_usage()`.
    available u64
    // Total of `DiskUsage`. Returned by `os.disk_usage()`.
    total u64
    // Used of `DiskUsage`. Returned by `os.disk_usage()`.
    used u64
  }

  // Eof error means that we reach the end of the file.
  pub struct Eof {
  }
  // Represents exception pointers in `os`. Inspect `context_record` and `exception_record` on an instance.
  pub struct ExceptionPointers {
  pub:
    // Context record referenced by `ExceptionPointers`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    context_record &ContextRecord
    // Exception record referenced by `ExceptionPointers`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    exception_record &ExceptionRecord
  }
  // Represents exception record in `os`. Inspect `address`, `code` and `flags` on an instance.
  pub struct ExceptionRecord {
  pub:
    // Address of `ExceptionRecord`.
    address voidptr

    // status_ constants
    code u32
    // Flags of `ExceptionRecord`.
    flags u32
    // Param count of `ExceptionRecord`.
    param_count u32
    // Record referenced by `ExceptionRecord`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    record &ExceptionRecord
  }
  // Represents executable not found error in `os`. Available operations include `msg`.
  pub struct ExecutableNotFoundError {
  }

  // Fifo is a named-pipe endpoint for IPC between related or unrelated
  // processes. The server creates the endpoint and blocks waiting for a client;
  // the client connects to it. Afterwards bytes flow in one
  // direction: client writes, server reads (open a second pair for duplex).
  // It is the cross-platform form of POSIX fifos and Windows named pipes.
  pub struct Fifo {
  }
  // Represents file in `os`. Returned by `os.create()` and `os.open()`.
  pub struct File {
  pub:
    // Fd of `File`. Example initializer: `fd: 0`. Used by `read()` and `write()`.
    fd int
    // Whether `File` is opened. Example initializer: `is_opened: true`. Used by `read()` and `write()`.
    is_opened bool
  }
  // Represents file info in `os`. Returned by `os.inode()`.
  pub struct FileInfo {
  pub:

    // last modification time in seconds after the Unix epoch
    mtime i64

    // size of the file in bytes
    size u64
  }
  // Represents file mode in `os`. Returned by `os.Stat.get_mode()`.
  pub struct FileMode {
  pub:
    // Group of `FileMode`. Used by `bitmask()`.
    group FilePermission
    // Others of `FileMode`. Used by `bitmask()`.
    others FilePermission
    // Owner of `FileMode`. Used by `bitmask()`.
    owner FilePermission
    // Typ of `FileMode`. Returned by `os.Stat.get_mode()`.
    typ FileType
  }
  // Represents file not opened error in `os`. Available operations include `msg`.
  pub struct FileNotOpenedError {
  }
  // Represents file permission in `os`. Available operations include `bitmask`.
  pub struct FilePermission {
  pub:
    // Flag indicating execute for `FilePermission`. Used by `bitmask()`.
    execute bool
    // Flag indicating read for `FilePermission`. Used by `bitmask()`.
    read bool
    // Flag indicating write for `FilePermission`. Used by `bitmask()`.
    write bool
  }

  // IOCapture manages redirection of standard output and error streams
  pub struct IOCapture {
  pub:
    // Stderr of `IOCapture`. Used by `close()` and `finish()`.
    stderr Pipe
    // Stdout of `IOCapture`. Used by `close()` and `finish()`.
    stdout Pipe
  }
  // Options for mkdir in `os`. Pass to `os.mkdir()` and `os.mkdir_all()`.
  pub struct MkdirParams {
  pub:

    // note that the actual mode is affected by the process's umask
    mode u32
  }

  // Mmap is a memory-mapped file region: the file (or its prefix) is visible
  // as bytes, backed by the OS page cache. Writes through a read_write mapping
  // reach the file after sync (or OS page-out). The bytes() view must not be
  // used after close.
  pub struct Mmap {
  }
  // Options for mv in `os`. Pass to `os.mv()` and `os.mv_by_cp()`.
  pub struct MvParams {
  pub:

    // Defaults to `true` when omitted from the `MvParams` initializer.
    overwrite bool
  }

  // NotExpected is a generic error that means that we receave a not expected error.
  pub struct NotExpected {
  }

  // Pipe represents a bidirectional communication channel
  pub struct Pipe {
  pub:

    // Defaults to `-1` when omitted from the `Pipe` initializer.
    read_fd int

    // Defaults to `-1` when omitted from the `Pipe` initializer.
    write_fd int
  }
  // Represents process in `os`. Returned by `os.new_process()`.
  pub struct Process {
  pub:

    // the arguments that the command takes
    args []string

    // the exit code; on Windows this is a signed 32-bit value, so an exited child can also return -1
    code int

    // sets a value indicating whether to start the process in a new window, The default is false; used only by the windows implementation
    create_no_window bool

    // the environment with which the process was started  (list of 'var=val')
    env []string

    // true, when the environment was customized with .set_environment
    env_is_custom bool

    // if the process fails, contains the reason why
    err string

    // the process's command file path
    filename string

    // true after set_stdin_path is called
    has_stdin_path bool

    // the PID of the process
    pid int

    // the current status of the process
    status ProcessState

    // when non-empty, use this file as the child process's standard input
    stdin_path string

    // the stdio file descriptors for the child process, used only by the nix implementation
    stdio_fd [3]int

    // when true, the process will create a new process group, enabling .signal_pgkill()
    use_pgroup bool

    // when true, then you can use p.stdin_write(), p.stdout_slurp() and p.stderr_slurp()
    use_stdio_ctl bool

    // the WProcess; used only by the windows implementation
    wdata voidptr

    // the initial working folder of the process. When '', reuse the same folder as the parent process.
    work_folder string
  }
  // Represents result in `os`. Returned by `os.exec()` and `os.exec_opt()`.
  pub struct Result {
  pub:
    // Exit code of `Result`. Returned by `os.exec()` and `os.exec_opt()`.
    exit_code int
    // Output of `Result`. Used by `free()`.
    output string
  }
  // Represents size of type is0 error in `os`. Available operations include `msg`.
  pub struct SizeOfTypeIs0Error {
  }

  // Stat struct modeled on POSIX.
  pub struct Stat {
  pub:

    // Last access (seconds since UNIX epoch)
    atime i64

    // Last status change (seconds since UNIX epoch)
    ctime i64

    // ID of device containing file
    dev u64

    // Owner group ID
    gid u32

    // Inode number
    inode u64

    // File type and user/group/world permission bits
    mode u32

    // Last modified (seconds since UNIX epoch)
    mtime i64

    // Number of hard links to file
    nlink u64

    // Device ID (if special file)
    rdev u64

    // Total size in bytes
    size u64

    // Owner user ID
    uid u32
  }
  // Represents system error in `os`. Pass to `os.error_posix()` and `os.error_win32()`.
  pub struct SystemError {
  pub:
    // Code of `SystemError`. Defaults to `error_code_not_set`. Used by `error_posix()` and `error_win32()`.
    code int
    // Message of `SystemError`. Used by `error_posix()` and `error_win32()`.
    msg string
  }
  // Represents uname in `os`. Returned by `os.uname()`.
  pub struct Uname {
  pub:
    // Machine of `Uname`. Returned by `os.uname()`.
    machine string
    // Nodename of `Uname`. Example initializer: `nodename: 'nemesis'`.
    nodename string
    // Release of `Uname`. Returned by `os.uname()`.
    release string
    // Sysname of `Uname`. Example initializer: `sysname: 'Linux'`.
    sysname string
    // Version of `Uname`. Returned by `os.uname()`.
    version string
  }
  // Represents w process in `os`. Inspect `child_stderr_read`, `child_stderr_write` and `child_stdin_read` on an instance.
  pub struct WProcess {
  pub:
    // Child stderr read referenced by `WProcess`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    child_stderr_read &u32
    // Child stderr write referenced by `WProcess`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    child_stderr_write &u32
    // Child stdin read referenced by `WProcess`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    child_stdin_read &u32
    // Child stdin write referenced by `WProcess`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    child_stdin_write &u32
    // Child stdout read referenced by `WProcess`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    child_stdout_read &u32
    // Child stdout write referenced by `WProcess`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    child_stdout_write &u32
    // Command line of `WProcess`.
    command_line [65536]u8
    // Proc info stored as `ProcessInformation` on `WProcess`.
    proc_info ProcessInformation
  }

  // WalkDirEntry describes one entry visited by walk_dir.
  pub struct WalkDirEntry {
  pub:

    // why the entry could not be read or listed; none when it could
    err ?IError

    // true for a directory; symlinks are reported, never followed
    is_dir bool

    // the entry's base name, without any directory part
    name string
    // Typ of `WalkDirEntry`. WalkDirEntry describes one entry visited by walk_dir.
    typ FileType
  }
  // Options for walk in `os`. Pass to `os.walk_ext()`.
  pub struct WalkParams {
  pub:
    // Controls hidden for `WalkParams`. Pass to `os.walk_ext()`.
    hidden bool
  }
  // Represents asset in `os`. Returned by `os.AssetManager.open()`.
  pub type Asset

  // AssetManager provides access to an application's raw assets by creating Asset objects.
  pub type AssetManager
  // Represents function sa handler in `os`. Refer to the type as `FN_SA_Handler` in declarations that use this module.
  pub type FN_SA_Handler

  // FnWalkContextCB is used to define the callback functions, passed to os.walk_context.
  pub type FnWalkContextCB

  // Ref - https://docs.microsoft.com/en-us/windows/desktop/winprog/windows-data-types
  // A handle to an object.
  pub type HANDLE
  // Represents hmodule in `os`. Refer to the type as `HMODULE` in declarations that use this module.
  pub type HMODULE

  // NativeActivity defines the native side of an android.app.NativeActivity.
  pub type NativeActivity
  // Represents signal handler in `os`. Pass to `os.signal_opt()`.
  pub type SignalHandler
  // Represents vectored exception handler in `os`. Pass to `os.add_vectored_exception_handler()`.
  pub type VectoredExceptionHandler

  // WalkDirFn is the callback type for walk_dir.
  // `entry.err` is set in two cases, so a callback should look at it before relying
  // on the other fields:
  // - an entry that cannot be stat'ed is reported once, with `is_dir` and `typ` left
  //   at their zero values, so it is never descended into;
  // - a directory that was reported normally but then cannot be listed is reported
  //   a second time, with `err` set and `is_dir` and `typ` still describing the
  //   directory. Returning `.stop` from that second report ends the walk; anything
  //   else carries on with the directory's next sibling.
  pub type WalkDirFn
