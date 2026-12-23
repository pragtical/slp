import "core:os"


// A cross-platform API for things like `I/O`, intended to be uniform across all operating systems. Features not generally available appear in the system-specific packages under `core:sys`.
package os
  // Callback invoked by `os` for fstat. Keep the context pointer valid until the callback is unregistered.
  Fstat_Callback :: proc(f: ^File, allocator: runtime.Allocator) -> (File_Info, Error)
  // Temp allocator guard end for `os`. Delegates to `runtime.arena_temp_end(temp.tmp, temp.loc)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/allocators.odin#L40)
  TEMP_ALLOCATOR_GUARD_END :: proc(temp: Temp_Allocator)

  // Compare two paths for exactness without normalization.
  are_paths_identical :: proc(a, b: string) -> (identical: bool)

  // Gets the file name and extension from a path.
  base :: proc(path: string) -> string
  // Return the final component of a path without its parent directories.
  basename :: proc(name: string) -> (base: string)
  // Build env for `os`. When `g_env_built || g_env_error != nil`, returns `g_env_error`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/env_wasi.odin#L16)
  build_env :: proc() -> (err: Error)

  // Changes the current working directory to the named directory.
  change_directory :: proc(name: string) -> Error

  // Changes the mode/permissions of the named file to `mode`. If the file is a symbolic link, it changes the mode of the link's target.
  change_mode :: proc(name: string, mode: Permissions) -> Error

  // Changes the numeric `uid` and `gid` of a named file. If the file is a symbolic link, it changes the `uid` and `gid` of the link's target.
  change_owner :: proc(name: string, uid, gid: int) -> Error

  // Changes the numeric `uid` and `gid` of the file `f`. If the file is a symbolic link, it changes the `uid` and `gid` of the lin itself.
  change_owner_do_not_follow_links :: proc(name: string, uid, gid: int) -> Error

  // Changes the access `atime` and modification `mtime` times of a named file.
  change_times :: proc(name: string, atime, mtime: time.Time) -> Error

  // Normalize a path.
  clean_path :: proc(path: string, allocator: runtime.Allocator) -> (cleaned: string, err: runtime.Allocator_Error)

  // clear_env unsets every environment variable A failed allocation leaves some or all of them set
  clear_env :: proc()

  // `clone` returns a new `^File` based on the passed file `f` with the same underlying file descriptor.
  clone :: proc(f: ^File) -> (^File, Error)
  // Clone string for `os`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/internal_util.odin#L30)
  clone_string :: proc(s: string, allocator: runtime.Allocator) -> (res: string, err: runtime.Allocator_Error)
  // Convert clone to cstring. The allocator determines the lifetime of the returned storage.
  clone_to_cstring :: proc(s: string, allocator: runtime.Allocator) -> (res: cstring, err: runtime.Allocator_Error)

  // Close a file and its stream.
  close :: proc(f: ^File) -> Error
  // Combine the slices in input order into a single continuous result.
  concatenate :: proc(strings: []string, allocator: runtime.Allocator) -> (res: string, err: runtime.Allocator_Error)
  // Concatenate strings from buffer for `os`. Usage: `os.concatenate_strings_from_buffer(buf, strings)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/internal_util.odin#L59)
  concatenate_strings_from_buffer :: proc(buf: []byte, strings: ..string) -> string

  // Recursively copies a directory to `dst` from `src`
  copy_directory_all :: proc(dst, src: string, dst_perm := Permissions_Default) -> Error

  // `copy_file` copies `src_path` to `dst_path`. `dst_vfs` and `src_vfs`, if set, are the directories or VFS roots the paths are resolved in. They may differ, so this can copy between VFSes, or between a VFS and the OS.
  copy_file :: proc(dst_path, src_path: string, dst_vfs: ^File = nil, src_vfs: ^File = nil) -> (err: Error)

  // `create` creates or truncates a named file `name`. If the file already exists, it is truncated. If the file does not exist, it is created with the `Permissions_Default_File` permissions. If successful, a `^File` is return which can be used for I/O. And error is returned if any is encountered.
  create :: proc(name: string, vfs: ^File = nil) -> (^File, Error)

  // Creates a new temperatory file in the directory `dir`.
  create_temp_file :: proc(dir, pattern: string, additional_flags: File_Flags = {}) -> (f: ^File, err: Error)

  // Obtain information about the current process.
  current_process_info :: proc(selection: Process_Info_Fields, allocator: runtime.Allocator) -> (Process_Info, Error)
  // Delete string if not original for `os`. Usage: `os.delete_string_if_not_original(str)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/env_wasi.odin#L66)
  delete_string_if_not_original :: proc(str: string)

  // Gets the parent directory path from a path.
  dir :: proc(path: string) -> string

  // environ returns a copy of strings representing the environment, in the form "key=value" NOTE: the slice of strings and the strings with be allocated using the supplied allocator
  environ :: proc(allocator: runtime.Allocator) -> ([]string, Error)

  // Attempts to return the error `ferr` as a string without any allocation
  error_string :: proc(ferr: Error) -> string

  // `exists` returns whether or not a named file exists. It returns false if an allocation fails.
  exists :: proc(path: string, vfs: ^File = nil) -> bool

  // Tells the OS to exit the current process directly.
  exit :: proc(code: int) -> !

  // Gets the file extension from a path, including the dot.
  ext :: proc(path: string) -> string

  // Changes the current working directory to the file, which must be a directory.
  fchange_directory :: proc(f: ^File) -> Error

  // Changes the current `mode` permissions of the file `f`.
  fchange_mode :: proc(f: ^File, mode: Permissions) -> Error

  // Changes the numeric `uid` and `gid` of the file `f`. If the file is a symbolic link, it changes the `uid` and `gid` of the link's target.
  fchange_owner :: proc(f: ^File, uid, gid: int) -> Error

  // Changes the access `atime` and modification `mtime` times of the file `f`.
  fchange_times :: proc(f: ^File, atime, mtime: time.Time) -> Error

  // `fd` returns the file descriptor of the file `f` passed. If the file is not valid, an invalid handle will be returned.
  fd :: proc(f: ^File) -> uintptr
  // Returns `heap_allocator()`.
  file_allocator :: proc() -> runtime.Allocator
  // File info clone for `os`. Updates `cloned.fullpath`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/stat.odin#L28)
  file_info_clone :: proc(fi: File_Info, allocator: runtime.Allocator) -> (cloned: File_Info, err: runtime.Allocator_Error)
  // File info delete for `os`. Delegates to `delete(fi.fullpath, allocator)`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/stat.odin#L43)
  file_info_delete :: proc(fi: File_Info, allocator: runtime.Allocator)
  // File info slice delete for `os`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/stat.odin#L36)
  file_info_slice_delete :: proc(infos: []File_Info, allocator: runtime.Allocator)

  // `file_size` returns the length of the file `f` in bytes and an error, if any is encountered.
  file_size :: proc(f: ^File) -> (n: i64, err: Error)
  // File type for `os`. Possible results include `.Named_Pipe`, `.Character_Device` and `.Regular`. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/stat_windows.odin#L167)
  file_type :: proc(h: win32.HANDLE) -> File_Type

  // `flush` flushes a file `f`
  flush :: proc(f: ^File) -> Error

  // Free the information about the process.
  free_process_info :: proc(pi: Process_Info, allocator: runtime.Allocator)
  // Fstat for `os`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/stat.odin#L48)
  fstat :: proc(f: ^File, allocator: runtime.Allocator) -> (File_Info, Error)

  // Get the absolute path to `path` with respect to the process's current directory.
  get_absolute_path :: proc(path: string, allocator: runtime.Allocator, vfs: ^File = nil) -> (absolute_path: string, err: Error)

  // Obtain the current thread id
  get_current_thread_id :: proc() -> int

  // Obtain the effective GID of the current process.
  get_egid :: proc() -> int

  // `get_env` retrieves the value of the environment variable named by the key It returns the value, which will be empty if the variable is not present To distinguish between an empty value and an unset value, use lookup_env NOTE: the value will be allocated with the supplied allocator
  get_env_alloc :: proc(key: string, allocator: runtime.Allocator) -> string

  // `get_env` retrieves the value of the environment variable named by the key It returns the value, which will be empty if the variable is not present To distinguish between an empty value and an unset value, use lookup_env NOTE: this version takes a backing buffer for the string value
  get_env_buf :: proc(buf: []u8, key: string) -> string

  // Obtain the effective UID of the current process.
  get_euid :: proc() -> int

  // Get the directory for the currently running executable.
  get_executable_directory :: proc(allocator: runtime.Allocator) -> (path: string, err: Error)

  // Get the path for the currently running executable.
  get_executable_path :: proc(allocator: runtime.Allocator) -> (path: string, err: Error)

  // Obtain the GID of the current process.
  get_gid :: proc() -> int

  // Obtain the ID of the current process.
  get_pid :: proc() -> int

  // Obtain the ID of the parent process.
  get_ppid :: proc() -> int

  // Return the number of cores On Windows it returns 0 if an allocation fails
  get_processor_core_count :: proc() -> int

  // Get the relative path needed to change directories from `base` to `target`.
  get_relative_path :: proc(base, target: string, allocator: runtime.Allocator) -> (path: string, err: Error)

  // Obtain the UID of the current process.
  get_uid :: proc() -> int

  // Get the working directory of the current process.
  get_working_directory :: proc(allocator: runtime.Allocator) -> (dir: string, err: Error)

  // glob returns the names of all files matching pattern or nil if there are no matching files The syntax of patterns is the same as "match". The pattern may describe hierarchical names such as /usr/*/bin (assuming '/' is a separator)
  glob :: proc(pattern: string, allocator := context.allocator) -> (matches: []string, err: Error)
  // Heap alloc for `os`. Delegates to `win32.HeapAlloc(win32.GetProcessHeap(), win32.HEAP_ZERO_MEMORY if zero_memory else 0, uint(size))`. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/heap_windows.odin#L7)
  heap_alloc :: proc(size: int, zero_memory: bool) -> rawptr

  // Returns the default `heap_allocator` for this specific platform. On freestanding, returns `heap_allocator_override` if it is set; `core:os` allocates its `^File`s and temporary buffers from it.
  heap_allocator :: proc() -> runtime.Allocator
  // Heap free for `os`. Usage: `os.heap_free(ptr)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/heap_windows.odin#L22)
  heap_free :: proc(ptr: rawptr)
  // Heap resize for `os`. When `ptr == nil`, returns `heap_alloc(new_size, zero_memory)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/heap_windows.odin#L11)
  heap_resize :: proc(ptr: rawptr, new_size: int, zero_memory: bool) -> rawptr
  // Init preopens for `os`. Requires `err == .SUCCESS`. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/file_wasi.odin#L54)
  init_preopens :: proc()
  // Init std files for `os`. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/file_posix.odin#L28)
  init_std_files :: proc()
  // Internal stat for `os`. Updates `fi.access_time`, `fi.creation_time` and `fi.device`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/stat_posix.odin#L10)
  internal_stat :: proc(name: string, create_file_attributes: u32, allocator: runtime.Allocator) -> (fi: File_Info, e: Error)
  // Internal stat for `os`. Updates `fi.access_time`, `fi.creation_time` and `fi.device`. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/stat_posix.odin#L10)
  internal_stat :: proc(stat: posix.stat_t, fullpath: string) -> (fi: File_Info)
  // Internal stat for `os`. Updates `fi.access_time`, `fi.creation_time` and `fi.device`. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/stat_posix.odin#L10)
  internal_stat :: proc(stat: wasi.filestat_t, fullpath: string) -> (fi: File_Info)

  // Return true if `path` is an absolute path as opposed to a relative one.
  is_absolute_path :: proc(path: string) -> bool

  // Returns whether or not the type of a named file is a `File_Type.Directory` file.
  is_directory :: proc(path: string, vfs: ^File = nil) -> bool

  // `is_file` returns whether or not the type of a named file is a `File_Type.Regular` file.
  is_file :: proc(path: string, vfs: ^File = nil) -> bool

  // Return true if `c` is a character used to separate paths into directory and file hierarchies on the current system.
  is_path_separator :: proc(c: byte) -> bool

  // Attempts to convert an `Error` into a platform specific error as an integer. `ok` is false if not possible
  is_platform_error :: proc(ferr: Error) -> (err: i32, ok: bool)
  // Returns the modification time of the named file `path`. The resolution of the timestamp is system-dependent.
  is_reserved_name :: proc(path: string) -> bool

  // `is_tty` returns `true` if `f` is a TTY, `false` if not.
  is_tty :: proc(f: ^File) -> bool

  // Join `base` and `ext` with the system's filename extension separator.
  join_filename :: proc(base: string, ext: string, allocator: runtime.Allocator) -> (joined: string, err: Error)

  // Join all `elems` with the system's path separator and normalize the result.
  join_path :: proc(elems: []string, allocator: runtime.Allocator) -> (joined: string, err: runtime.Allocator_Error)

  // `link` creates a `new_name` as a hard link to the `old_name` file.
  link :: proc(old_name, new_name: string) -> Error

  // Gets the file extension from a path, including the dot.
  long_ext :: proc(path: string) -> string

  // `lookup_env` gets the value of the environment variable named by the key If the variable is found in the environment the value (which can be empty) is returned and the boolean is true Otherwise the returned value will be empty and the boolean will be false NOTE: the value will be allocated with the supplied allocator
  lookup_env_alloc :: proc(key: string, allocator: runtime.Allocator) -> (value: string, found: bool)

  // This version of `lookup_env` doesn't allocate and instead requires the user to provide a buffer. Note that it is limited to environment names and values of 512 utf-16 values each due to the necessary utf-8 <> utf-16 conversion.
  lookup_env_buf :: proc(buf: []u8, key: string) -> (value: string, err: Error)

  // Make a new directory.
  make_directory :: proc(name: string, perm := Permissions_Default_Directory, vfs: ^File = nil) -> (err: Error)

  // Make a new directory, creating new intervening directories when needed.
  make_directory_all :: proc(path: string, perm := Permissions_Default_Directory, vfs: ^File = nil) -> Error

  // Creates a new temporary directory in the directory `dir`, and returns the path of the new directory.
  make_directory_temp :: proc(dir, pattern: string, allocator: runtime.Allocator) -> (temp_path: string, err: Error)

  // `match` states whether "name" matches the shell pattern
  match :: proc(pattern, name: string) -> (matched: bool, err: Error)
  // Match preopen for `os`. When `len(prefix) == 0 && len(path) > 0 && path[0] != '/'`, returns `true`. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/file_wasi.odin#L121)
  match_preopen :: proc(path: string) -> (wasi.fd_t, string, bool)

  // Returns the modification time of the file `f`. The resolution of the timestamp is system-dependent.
  modification_time :: proc(f: ^File) -> (time.Time, Error)

  // Returns the modification time of the named file `path`. The resolution of the timestamp is system-dependent.
  modification_time_by_path :: proc(path: string) -> (time.Time, Error)

  // `name` returns the name of the file. The lifetime of this string lasts as long as the file handle itself.
  name :: proc(f: ^File) -> string

  // `new_file` returns a new `^File` with the given file descriptor `handle` and `name`. The return value will only be `nil` IF the `handle` is not a valid file descriptor.
  new_file :: proc(handle: uintptr, name: string) -> ^File

  // `open` is a generalized open call, which defaults to opening for reading. If the file does not exist, and the `{.Create}` flag is passed, it is created with the permissions `perm`, and please note that the containing directory must exist otherwise and an error will be returned. If successful, a `^File` is return which can be used for I/O. And error is returned if any is encountered.
  open :: proc(name: string, flags := File_Flags{.Read}, perm := Permissions_Default, vfs: ^File = nil) -> (^File, Error)

  // `perm_number` converts an integer value `perm` to the bit set `Permissions`
  perm_number :: proc(perm: int) -> Permissions

  // Create an anonymous pipe.
  pipe :: proc() -> (r, w: ^File, err: Error)

  // Check if the pipe has any data.
  pipe_has_data :: proc(r: ^File) -> (ok: bool, err: Error)

  // `print_error` is a utility procedure which will print an error `ferr` to a specified file `f`. If its buffer can't be allocated, it writes `msg`, ": ", the error and "\n" one by one.
  print_error :: proc(f: ^File, ferr: Error, msg: string)

  // Obtain information about a process.
  process_info_by_handle :: proc(process: Process, selection: Process_Info_Fields, allocator: runtime.Allocator) -> (Process_Info, Error)

  // Obtain information about a process.
  process_info_by_pid :: proc(pid: int, selection: Process_Info_Fields, allocator: runtime.Allocator) -> (Process_Info, Error)

  // Kill a process.
  process_kill :: proc(process: Process) -> (Error)

  // Obtain ID's of all processes running in the system.
  process_list :: proc(allocator: runtime.Allocator) -> ([]int, Error)

  // Open a process handle using it's pid.
  process_open :: proc(pid: int, flags := Process_Open_Flags {}) -> (Process, Error)

  // Create a new process and obtain its handle.
  process_start :: proc(desc: Process_Desc) -> (Process, Error)

  // Terminate a process.
  process_terminate :: proc(process: Process) -> (Error)

  // Wait for a process event.
  process_wait :: proc(process: Process, timeout := TIMEOUT_INFINITE) -> (Process_State, Error)
  // Random string for `os`. Usage: `os.random_string(buf)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/internal_util.odin#L84)
  random_string :: proc(buf: []byte) -> string

  // `read` reads up to len(p) bytes from the file `f`, and then stores them in `p`. It returns the number of bytes read and an error, if any is encountered. At the end of a file, it returns `0, io.EOF`.
  read :: proc(f: ^File, p: []byte) -> (n: int, err: Error)

  // Reads the file `f` (assuming it is a directory) and returns all of the unsorted directory entries.
  read_all_directory :: proc(f: ^File, allocator: runtime.Allocator) -> (fi: []File_Info, err: Error)

  // Reads the named directory by path (assuming it is a directory) and returns all of the unsorted directory entries.
  read_all_directory_by_path :: proc(path: string, allocator: runtime.Allocator, vfs: ^File = nil) -> (fi: []File_Info, err: Error)

  // `read_at` reads up to len(p) bytes from the file `f` at the byte offset `offset`, and then stores them in `p`. It returns the number of bytes read and an error, if any is encountered. `read_at` always returns a non-nil error when `n < len(p)`. At the end of a file, the error is `io.EOF`.
  read_at :: proc(f: ^File, p: []byte, offset: i64) -> (n: int, err: Error)

  // `read_at_least` reads from `f` into `buf` until it has read at least `min` bytes. It returns the number of bytes copied and an error if fewer bytes were read. The error is only an `io.EOF` if no bytes were read.
  read_at_least :: proc(f: ^File, buf: []byte, min: int) -> (n: int, err: Error)

  // Reads the file `f` (assuming it is a directory) and returns the unsorted directory entries. This returns up to `n` entries OR all of them if `n <= 0`.
  read_directory :: proc(f: ^File, n: int, allocator: runtime.Allocator) -> (files: []File_Info, err: Error)

  // Reads the named directory by path (assuming it is a directory) and returns the unsorted directory entries. This returns up to `n` entries OR all of them if `n <= 0`.
  read_directory_by_path :: proc(path: string, n: int, allocator: runtime.Allocator, vfs: ^File = nil) -> (fi: []File_Info, err: Error)

  // Returns the next file info entry for the iterator's directory.
  read_directory_iterator :: proc(it: ^Read_Directory_Iterator) -> (fi: File_Info, index: int, ok: bool)

  // Creates a directory iterator with the given directory.
  read_directory_iterator_create :: proc(f: ^File) -> (it: Read_Directory_Iterator)

  // Destroys a directory iterator.
  read_directory_iterator_destroy :: proc(it: ^Read_Directory_Iterator)

  // Retrieve the last error that happened during iteration.
  read_directory_iterator_error :: proc(it: ^Read_Directory_Iterator) -> (path: string, err: Error)

  // Initialize a directory iterator with the given directory.
  read_directory_iterator_init :: proc(it: ^Read_Directory_Iterator, f: ^File)

  // `read_entire_file_from_file` reads the entire file `f` into memory allocated with `allocator`. On an error nothing stays allocated, and `nil` is returned with the error.
  read_entire_file_from_file :: proc(f: ^File, allocator: runtime.Allocator, loc := #caller_location) -> (data: []byte, err: Error)

  // `read_entire_file_from_path` reads the entire named file `name` into memory allocated with `allocator`. If `vfs` is set, `name` is resolved inside that directory or VFS root. On an error nothing stays allocated, and `nil` is returned with the error.
  read_entire_file_from_path :: proc(name: string, allocator: runtime.Allocator, loc := #caller_location, vfs: ^File = nil) -> (data: []byte, err: Error)

  // `read_full` reads exactly `len(buf)` bytes from `f` into `buf`. It returns the number of bytes copied and an error if fewer bytes were read. The error is only an `io.EOF` if no bytes were read.
  read_full :: proc(f: ^File, buf: []byte) -> (n: int, err: Error)
  // Read full at from the input. Check for end of input or a read error before consuming the result.
  read_full_at :: proc(f: ^File, buf: []byte, offset: i64) -> (n: int, err: Error)

  // `read_link` returns the destinction of the named symbolic link `name`.
  read_link :: proc(name: string, allocator: runtime.Allocator) -> (string, Error)
  // Read memory as slice from the input. Check for end of input or a read error before consuming the result.
  read_memory_as_slice :: proc(h: win32.HANDLE, addr: rawptr, dest: []$T) -> (bytes_read: uint, err: Error)
  // Read memory as struct from the input. Check for end of input or a read error before consuming the result.
  read_memory_as_struct :: proc(h: win32.HANDLE, addr: rawptr, dest: ^$T) -> (bytes_read: uint, err: Error)

  // `read_ptr` is a utility procedure that reads the bytes points at `data` with length `len`.
  read_ptr :: proc(f: ^File, data: rawptr, len: int) -> (n: int, err: Error)

  // `read_slice` is a utility procedure that writes the bytes points at `slice`.
  read_slice :: proc(f: ^File, slice: $S/[]$T) -> (n: int, err: Error)

  // `remove` removes a named file or (empty) directory. If `vfs` is set, `name` is resolved inside that directory or VFS root.
  remove :: proc(name: string, vfs: ^File = nil) -> Error

  // Delete `path` and all files and directories inside of `path` if it is a directory.
  remove_all :: proc(path: string, vfs: ^File = nil) -> Error

  // `rename` renames (moves) `old_path` to `new_path`. `old_vfs` and `new_vfs`, if set, are the directories or VFS roots the paths are resolved in. Both must be set or neither; moving between VFSes, or between a VFS and the OS, returns `.Unsupported`.
  rename :: proc(old_path, new_path: string, old_vfs: ^File = nil, new_vfs: ^File = nil) -> Error

  // Always allocates for consistency.
  replace_environment_placeholders :: proc(path: string, allocator: runtime.Allocator) -> (res: string)

  // Returns the result of replacing each path separator character in the path with the `new_sep` rune.
  replace_path_separators :: proc(path: string, new_sep: rune, allocator: runtime.Allocator) -> (new_path: string, err: Error)

  // Returns true if two `File_Info`s are equivalent.
  same_file :: proc(fi1, fi2: File_Info) -> bool

  // seek sets the offsets for the next read or write on a file to a specified `offset`, according to what `whence` is set. `.Start` is relative to the origin of the file. `.Current` is relative to the current offset. `.End` is relative to the end. It returns the new offset and an error, if any is encountered. Prefer `read_at` or `write_at` if the offset does not want to be changed.
  seek :: proc(f: ^File, offset: i64, whence: io.Seek_From) -> (ret: i64, err: Error)

  // set_env sets the value of the environment variable named by the key Returns Error on failure
  set_env :: proc(key, value: string) -> Error

  // Change the working directory of the current process.
  set_working_directory :: proc(dir: string) -> (err: Error)

  // Gets the name of a file from a path.
  short_stem :: proc(path: string) -> string

  // Split a filename from its extension.
  split_filename :: proc(filename: string) -> (base, ext: string)

  // Split a filename from its extension.
  split_filename_all :: proc(filename: string) -> (base, ext: string)

  // Split a path into a directory hierarchy and a filename.
  split_path :: proc(path: string) -> (dir, filename: string)

  // Split a string that is separated by a system-specific separator, typically used for environment variables specifying multiple directories.
  split_path_list :: proc(path: string, allocator: runtime.Allocator) -> (list: []string, err: Error)

  // `stat` returns a `File_Info` describing the named file from the file system. The resulting `File_Info` must be deleted with `file_info_delete`. If `vfs` is set, `name` is resolved inside that directory or VFS root.
  stat :: proc(name: string, allocator: runtime.Allocator, vfs: ^File = nil) -> (File_Info, Error)

  // Returns a `File_Info` describing the named file from the file system. If the file is a symbolic link, the `File_Info` returns describes the symbolic link, rather than following the link. The resulting `File_Info` must be deleted with `file_info_delete`.
  stat_do_not_follow_links :: proc(name: string, allocator: runtime.Allocator) -> (File_Info, Error)

  // Gets the name of a file from a path.
  stem :: proc(path: string) -> string
  // String from null terminated bytes for `os`. Usage: `os.string_from_null_terminated_bytes(b)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/internal_util.odin#L47)
  string_from_null_terminated_bytes :: proc(b: []byte) -> (res: string)

  // `symlink` creates a `new_name` as a symbolic link to the `old_name` file.
  symlink :: proc(old_name, new_name: string) -> Error

  // `sync` commits the current contents of the file `f` to stable storage. This usually means flushing the file system's in-memory copy to disk.
  sync :: proc(f: ^File) -> Error
  // Returns `temp_allocator_begin(tmp.arena)`.
  temp_allocator_scope :: proc(tmp: Temp_Allocator) -> (runtime.Arena_Temp)

  // Returns the default directory to use for temporary files.
  temp_directory :: proc(allocator: runtime.Allocator) -> (string, Error)

  // Converts a file `f` into an `io.Stream`
  to_stream :: proc(f: ^File) -> (s: io.Stream)

  // `truncate` changes the size of the file `f` to `size` in bytes. This can be used to shorten or lengthen a file. It does not change the "offset" of the file.
  truncate :: proc(f: ^File, size: i64) -> Error

  // unset_env unsets a single environment variable Returns true on success, false on failure, including a failed allocation
  unset_env :: proc(key: string) -> bool

  // Files that applications can regenerate/refetch at a loss of speed, e.g. shader caches
  user_cache_dir :: proc(allocator: runtime.Allocator) -> (dir: string, err: Error)

  // Application settings/preferences
  user_config_dir :: proc(allocator: runtime.Allocator, roaming := false) -> (dir: string, err: Error)

  // User-hidden application data
  user_data_dir :: proc(allocator: runtime.Allocator, roaming := false) -> (dir: string, err: Error)

  // ``` Windows: C:\Users\Alice\Desktop macOS: /Users/Alice/Desktop Linux: /home/alice/Desktop ```
  user_desktop_dir :: proc(allocator: runtime.Allocator) -> (dir: string, err: Error)

  // ``` Windows: C:\Users\Alice\Documents macOS: /Users/Alice/Documents Linux: /home/alice/Documents ```
  user_documents_dir :: proc(allocator: runtime.Allocator) -> (dir: string, err: Error)

  // ``` Windows: C:\Users\Alice\Downloads macOS: /Users/Alice/Downloads Linux: /home/alice/Downloads ```
  user_downloads_dir :: proc(allocator: runtime.Allocator) -> (dir: string, err: Error)

  // ``` Windows: C:\Users\Alice macOS: /Users/Alice Linux: /home/alice ```
  user_home_dir :: proc(allocator: runtime.Allocator) -> (dir: string, err: Error)

  // Application log files
  user_log_dir :: proc(allocator: runtime.Allocator) -> (dir: string, err: Error)

  // ``` Windows: C:\Users\Alice\Music macOS: /Users/Alice/Music Linux: /home/alice/Music ```
  user_music_dir :: proc(allocator: runtime.Allocator) -> (dir: string, err: Error)

  // ``` Windows: C:\Users\Alice\Pictures macOS: /Users/Alice/Pictures Linux: /home/alice/Pictures ```
  user_pictures_dir :: proc(allocator: runtime.Allocator) -> (dir: string, err: Error)

  // ``` Windows: C:\Users\Alice\Public macOS: /Users/Alice/Public Linux: /home/alice/Public ```
  user_public_dir :: proc(allocator: runtime.Allocator) -> (dir: string, err: Error)

  // Non-essential application data, e.g. history, ui layout state
  user_state_dir :: proc(allocator: runtime.Allocator) -> (dir: string, err: Error)

  // ``` Windows: C:\Users\Alice\Videos macOS: /Users/Alice/Movies Linux: /home/alice/Videos ```
  user_videos_dir :: proc(allocator: runtime.Allocator) -> (dir: string, err: Error)

  // Normalizes a VFS-relative path to forward-slash form and rejects paths that escape the root.
  vfs_clean_relative_path :: proc(path: string, allocator: runtime.Allocator) -> (rel: string, err: Error)

  // Describes the VFS `f` belongs to; OS files report `name = "os"`.
  vfs_query :: proc(f: ^File) -> VFS_Info

  // Resolves a relative `path` beneath an already-cleaned VFS directory path `base`.
  vfs_resolve_subpath :: proc(base, path: string, allocator: runtime.Allocator) -> (resolved: string, err: Error)

  // Initializes `vf` as the borrowed root directory of a VFS, and returns it as a `^File` that can be passed as the `vfs` argument of `open`, `stat` and the like.
  vfs_root_init :: proc(vf: ^VFS_File, vtable: ^VFS_VTable, data: rawptr, handle: rawptr) -> ^File

  // Returns leading volume name.
  volume_name :: proc(path: string) -> string
  // Walker create file for `os`. Usage: `os.walker_create_file(f)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/dir_walker.odin#L80)
  walker_create_file :: proc(f: ^File) -> (w: Walker)
  // Walker create path for `os`. Usage: `os.walker_create_path(path, vfs)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/dir_walker.odin#L74)
  walker_create_path :: proc(path: string, vfs: ^File = nil) -> (w: Walker)
  // Walker destroy for `os`. Usage: `os.walker_destroy(w)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/dir_walker.odin#L147)
  walker_destroy :: proc(w: ^Walker)

  // Returns the last error that occurred during the walker's operations.
  walker_error :: proc(w: ^Walker) -> (path: string, err: Error)
  // Walker init file for `os`. Updates `w.owns_iter_f` and `w.root`. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/dir_walker.odin#L41)
  walker_init_file :: proc(w: ^Walker, f: ^File)
  // Walker init path for `os`. Updates `w.root`. [Source](https://github.com/odin-lang/Odin/blob/master/core/os/dir_walker.odin#L24)
  walker_init_path :: proc(w: ^Walker, path: string, vfs: ^File = nil)

  // Marks the current directory to be skipped (not entered into).
  walker_skip_dir :: proc(w: ^Walker)

  // Returns the next file info in the iterator, files are iterated in breadth-first order.
  walker_walk :: proc(w: ^Walker) -> (fi: File_Info, ok: bool)

  // `write` writes `len(p)` bytes from `p` to the file `f`. It returns the number of bytes written to and an error, if any is encountered. `write` returns a non-nil error when `n != len(p)`.
  write :: proc(f: ^File, p: []byte) -> (n: int, err: Error)

  // `write_at` writes `len(p)` bytes from `p` to the file `f` starting at byte offset `offset`. It returns the number of bytes written to and an error, if any is encountered. `write_at` returns a non-nil error when `n != len(p)`.
  write_at :: proc(f: ^File, p: []byte, offset: i64) -> (n: int, err: Error)

  // `write_byte` writes a byte `b` to file `f`. Returns the number of bytes written and an error, if any is encountered.
  write_byte :: proc(f: ^File, b: byte) -> (n: int, err: Error)

  // `write_entire_file_from_bytes` writes the contents of `data` into named file `name`. It defaults with the permssions `perm := Permissions_Read_All + {.Write_User}`, and `truncate`s by default. If `vfs` is set, `name` is resolved inside that directory or VFS root. An error is returned if any is encountered.
  write_entire_file_from_bytes :: proc(name: string, data: []byte, perm := Permissions_Read_All + {.Write_User}, truncate := true, vfs: ^File = nil) -> Error

  // `write_entire_file_from_string` writes the contents of `data` into named file `name`. It defaults with the permssions `perm := Permissions_Read_All + {.Write_User}`, and `truncate`s by default. An error is returned if any is encountered.
  write_entire_file_from_string :: proc(name: string, data: string, perm := Permissions_Read_All + {.Write_User}, truncate := true, vfs: ^File = nil) -> Error

  // `write_ptr` is a utility procedure that writes the bytes points at `data` with length `len`.
  write_ptr :: proc(f: ^File, data: rawptr, len: int) -> (n: int, err: Error)

  // `write_quoted_rune` writes a rune `r` as an UTF-8 encoded string which with escaped control codes to file `f`. The rune is surrounded with single quotes (`'`), such that it would parse back as a valid rune literal in Odin syntax. Returns the number of bytes written and an error, if any is encountered.
  write_quoted_rune :: proc(f: ^File, r: rune) -> (n: int, err: Error)

  // `write_rune` writes a rune `r` as an UTF-8 encoded string to file `f`. Returns the number of bytes written and an error, if any is encountered.
  write_rune :: proc(f: ^File, r: rune) -> (n: int, err: Error)

  // `write_slice` is a utility procedure that writes the bytes points at `slice`.
  write_slice :: proc(f: ^File, slice: $S/[]$T) -> (n: int, err: Error)

  // `write_string` writes a string `s` to file `f`. Returns the number of bytes written and an error, if any is encountered.
  write_string :: proc(f: ^File, s: string) -> (n: int, err: Error)

  // `write_strings` writes a variadic list of strings `strings` to file `f`. Returns the number of bytes written and an error, if any is encountered.
  write_strings :: proc(f: ^File, strings: ..string) -> (n: int, err: Error)

  // Zeroes `length` bytes of `f` starting at `offset`.
  zero_range :: proc(f: ^File, offset, length: i64) -> Error
