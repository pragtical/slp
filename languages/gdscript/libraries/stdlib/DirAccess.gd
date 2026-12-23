## Provides methods for managing directories and their content.
class DirAccess extends RefCounted:

  ## Changes the currently opened directory to the one passed as an argument. The argument can be relative to the current directory (e.g. `newdir` or `../newdir`), or an absolute path (e.g. `/tmp/newdir` or `res://somedir/newdir`).
  func change_dir(to_dir: String) -> int: pass

  ## Copies the `from` file to the `to` destination. Both arguments should be paths to files, either relative or absolute. If the destination file exists and is not access-protected, it will be overwritten.
  func copy(from: String, to: String, chmod_flags: int = -1) -> int: pass

  ## Static version of `copy`. Supports only absolute paths.
  static func copy_absolute(from: String, to: String, chmod_flags: int = -1) -> int: pass

  ## Creates symbolic link between files or folders.
  func create_link(source: String, target: String) -> int: pass

  ## Creates a temporary directory. This directory will be freed when the returned `DirAccess` is freed.
  static func create_temp(prefix: String = "", keep: bool = false) -> DirAccess: pass

  ## Returns whether the current item processed with the last `get_next` call is a directory (`.` and `..` are considered directories).
  func current_is_dir() -> bool: pass

  ## Returns whether the target directory exists. The argument can be relative to the current directory, or an absolute path.
  func dir_exists(path: String) -> bool: pass

  ## Static version of `dir_exists`. Supports only absolute paths.
  static func dir_exists_absolute(path: String) -> bool: pass

  ## Returns whether the target file exists. The argument can be relative to the current directory, or an absolute path.
  func file_exists(path: String) -> bool: pass

  ## Returns the absolute path to the currently opened directory (e.g. `res://folder` or `C:\tmp\folder`).
  func get_current_dir(include_drive: bool = true) -> String: pass

  ## Returns the currently opened directory's drive index. See `get_drive_name` to convert returned index to the name of the drive.
  func get_current_drive() -> int: pass

  ## Returns a `PackedStringArray` containing filenames of the directory contents, excluding files. The array is sorted alphabetically.
  func get_directories() -> PackedStringArray: pass

  ## Returns a `PackedStringArray` containing filenames of the directory contents, excluding files, at the given `path`. The array is sorted alphabetically.
  static func get_directories_at(path: String) -> PackedStringArray: pass

  ## On Windows, returns the number of drives (partitions) mounted on the current filesystem.
  static func get_drive_count() -> int: pass

  ## On Windows, returns the label of the drive (partition) passed as an argument.
  static func get_drive_label(idx: int) -> String: pass

  ## On Windows, returns the name of the drive (partition) passed as an argument (e.g. `C:`).
  static func get_drive_name(idx: int) -> String: pass

  ## Returns a `PackedStringArray` containing filenames of the directory contents, excluding directories. The array is sorted alphabetically.
  func get_files() -> PackedStringArray: pass

  ## Returns a `PackedStringArray` containing filenames of the directory contents, excluding directories, at the given `path`. The array is sorted alphabetically.
  static func get_files_at(path: String) -> PackedStringArray: pass

  ## Returns file system type name of the current directory's disk. Returned values are uppercase strings like `NTFS`, `FAT32`, `EXFAT`, `APFS`, `EXT4`, `BTRFS`, and so on.
  func get_filesystem_type() -> String: pass

  ## Returns the next element (file or directory) in the current directory.
  func get_next() -> String: pass

  ## Returns the result of the last `open` call in the current thread.
  static func get_open_error() -> int: pass

  ## Returns the available space on the current directory's disk, in bytes. Returns `0` if the platform-specific method to query the available space fails.
  func get_space_left() -> int: pass

  ## Returns `true` if the directory is a macOS bundle.
  func is_bundle(path: String) -> bool: pass

  ## Returns `true` if the file system or directory use case sensitive file names.
  func is_case_sensitive(path: String) -> bool: pass

  ## Returns `true` if paths `path_a` and `path_b` resolve to the same file system object. Returns `false` otherwise, even if the files are bit-for-bit identical (e.g., identical copies of the file that are not symbolic links).
  func is_equivalent(path_a: String, path_b: String) -> bool: pass

  ## Returns `true` if the file or directory is a symbolic link, directory junction, or other reparse point.
  func is_link(path: String) -> bool: pass

  ## Initializes the stream used to list all files and directories using the `get_next` function, closing the currently opened stream if needed. Once the stream has been processed, it should typically be closed with `list_dir_end`.
  func list_dir_begin() -> int: pass

  ## Closes the current stream opened with `list_dir_begin` (whether it has been fully processed with `get_next` does not matter).
  func list_dir_end() -> void: pass

  ## Creates a directory. The argument can be relative to the current directory, or an absolute path. The target directory should be placed in an already existing directory (to create the full path recursively, see `make_dir_recursive`).
  func make_dir(path: String) -> int: pass

  ## Static version of `make_dir`. Supports only absolute paths.
  static func make_dir_absolute(path: String) -> int: pass

  ## Creates a target directory and all necessary intermediate directories in its path, by calling `make_dir` recursively. The argument can be relative to the current directory, or an absolute path.
  func make_dir_recursive(path: String) -> int: pass

  ## Static version of `make_dir_recursive`. Supports only absolute paths.
  static func make_dir_recursive_absolute(path: String) -> int: pass

  ## Creates a new `DirAccess` object and opens an existing directory of the filesystem. The `path` argument can be within the project tree (`res://folder`), the user directory (`user://folder`) or an absolute path of the user filesystem (e.g. `/tmp/folder` or `C:\tmp\folder`).
  static func open(path: String) -> DirAccess: pass

  ## Returns target of the symbolic link.
  func read_link(path: String) -> String: pass

  ## Permanently deletes the target file or an empty directory. The argument can be relative to the current directory, or an absolute path. If the target directory is not empty, the operation will fail.
  func remove(path: String) -> int: pass

  ## Static version of `remove`. Supports only absolute paths.
  static func remove_absolute(path: String) -> int: pass

  ## Renames (move) the `from` file or directory to the `to` destination. Both arguments should be paths to files or directories, either relative or absolute. If the destination file or directory exists and is not access-protected, it will be overwritten.
  func rename(from: String, to: String) -> int: pass

  ## Static version of `rename`. Supports only absolute paths.
  static func rename_absolute(from: String, to: String) -> int: pass

  ## If `true`, hidden files are included when navigating the directory.
  var include_hidden: bool

  ## If `true`, `.` and `..` are included when navigating the directory.
  var include_navigational: bool
