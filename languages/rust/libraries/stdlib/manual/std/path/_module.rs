use std::path::absolute;
/// Makes the path absolute without accessing the filesystem.
pub fn absolute(path: P) -> Result<PathBuf> { unimplemented!() }

use std::path::is_separator;
/// Determines whether the character is one of the permitted path separators for the current platform.
pub fn is_separator(c: char) -> bool { unimplemented!() }
