// `io.fs` defines small filesystem interfaces that can be shared by different backends and virtual filesystems.
module fs

  // file_info_to_dir_entry wraps a `FileInfo` in a `DirEntry`.
  pub fn file_info_to_dir_entry(info FileInfo) DirEntry

  // read_dir reads and sorts the named directory from `filesystem`.
  pub fn read_dir(filesystem FS, name string) ![]DirEntry

  // read_file reads the named file from `filesystem`.
  pub fn read_file(filesystem FS, name string) ![]u8

  // stat returns file information for the named path from `filesystem`.
  pub fn stat(filesystem FS, name string) !FileInfo

  // valid_path reports whether `name` is a valid slash-separated path for `FS.open`.
  pub fn valid_path(name string) bool

  // DirEntry describes a single directory entry.
  pub interface DirEntry

  // FS opens slash-separated paths that pass `valid_path`.
  pub interface FS

  // File is the minimum interface required to read from a filesystem entry.
  pub interface File

  // FileInfo describes a file or directory entry.
  pub interface FileInfo

  // GlobFS can expand glob patterns within a filesystem.
  pub interface GlobFS

  // ReadDirFS can read a directory without first opening it as a `File`.
  pub interface ReadDirFS

  // ReadDirFile can read directory entries directly from an opened file.
  pub interface ReadDirFile

  // ReadFileFS can read a whole file without first opening it as a `File`.
  pub interface ReadFileFS

  // StatFS can stat a path without first opening it as a `File`.
  pub interface StatFS

  // SubFS can return a filesystem rooted at a subdirectory.
  pub interface SubFS
