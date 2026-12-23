// Use `import io.util` for util support. The module provides `temp_dir`, `temp_file`, `TempDirOptions` and `TempFileOptions`.
module util

  // temp_dir returns a uniquely named, writable, directory path.
  pub fn temp_dir(tdo TempDirOptions) !string

  // temp_file returns a uniquely named, open, writable, `os.File` and it's path.
  pub fn temp_file(tfo TempFileOptions) !(os.File, string)
  // Options for temp directory in `io.util`. Pass to `util.temp_dir()`.
  pub struct TempDirOptions {
  pub:
    // Set path when constructing `TempDirOptions`. Defaults to `os.temp_dir()`. Used by `temp_dir()`.
    path string
    // Set pattern when constructing `TempDirOptions`. Used by `temp_dir()`.
    pattern string
  }
  // Options for temp file in `io.util`. Pass to `util.temp_file()`.
  pub struct TempFileOptions {
  pub:
    // Set path when constructing `TempFileOptions`. Defaults to `os.temp_dir()`. Used by `temp_file()`.
    path string
    // Set pattern when constructing `TempFileOptions`. Used by `temp_file()`.
    pattern string
  }
