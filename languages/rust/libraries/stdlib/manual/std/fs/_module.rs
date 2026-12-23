use std::fs::canonicalize;
/// Returns the canonical, absolute form of a path with all intermediate components normalized and symbolic links resolved.
pub fn canonicalize(path: P) -> Result<PathBuf> { unimplemented!() }

use std::fs::copy;
/// Copies the contents of one file to another. This function will also copy the permission bits of the original file to the destination file.
pub fn copy(from: P, to: Q) -> Result<u64> { unimplemented!() }

use std::fs::create_dir;
/// Creates a new, empty directory at the provided path.
pub fn create_dir(path: P) -> Result<()> { unimplemented!() }

use std::fs::create_dir_all;
/// Recursively create a directory and all of its parent components if they are missing.
pub fn create_dir_all(path: P) -> Result<()> { unimplemented!() }

use std::fs::exists;
/// Returns Ok(true) if the path points at an existing entity.
pub fn exists(path: P) -> Result<bool> { unimplemented!() }

use std::fs::hard_link;
/// Creates a new hard link on the filesystem.
pub fn hard_link( original: P, link: Q, ) -> Result<()> { unimplemented!() }

use std::fs::metadata;
/// Given a path, queries the file system to get information about a file, directory, etc.
pub fn metadata(path: P) -> Result<Metadata> { unimplemented!() }

use std::fs::read;
/// Reads the entire contents of a file into a bytes vector.
pub fn read(path: P) -> Result<Vec<u8>> { unimplemented!() }

use std::fs::read_dir;
/// Returns an iterator over the entries within a directory.
pub fn read_dir(path: P) -> Result<ReadDir> { unimplemented!() }

use std::fs::read_link;
/// Reads a symbolic link, returning the file that the link points to.
pub fn read_link(path: P) -> Result<PathBuf> { unimplemented!() }

use std::fs::read_to_string;
/// Reads the entire contents of a file into a string.
pub fn read_to_string(path: P) -> Result<String> { unimplemented!() }

use std::fs::remove_dir;
/// Removes an empty directory.
pub fn remove_dir(path: P) -> Result<()> { unimplemented!() }

use std::fs::remove_dir_all;
/// Removes a directory at this path, after removing all its contents. Use carefully!
pub fn remove_dir_all(path: P) -> Result<()> { unimplemented!() }

use std::fs::remove_file;
/// Removes a file from the filesystem.
pub fn remove_file(path: P) -> Result<()> { unimplemented!() }

use std::fs::rename;
/// Renames a file or directory to a new name, replacing the original file if to already exists.
pub fn rename(from: P, to: Q) -> Result<()> { unimplemented!() }

use std::fs::set_permissions;
/// Changes the permissions found on a file or a directory.
pub fn set_permissions(path: P, perm: Permissions) -> Result<()> { unimplemented!() }

use std::fs::set_permissions_nofollow;
/// Changes the permissions found on a file or a directory. On certain platforms, if the file is a symlink, it will change the permissions bits on the symlink itself rather than the target (e.g. Windows, BSD, MacOS). On other platforms, this results in an error when attempting to change permissions on a symlink (e.g. Linux).
pub fn set_permissions_nofollow( path: P, perm: Permissions, ) -> Result<()> { unimplemented!() }

use std::fs::set_times;
/// Changes the timestamps of the file or directory at the specified path.
pub fn set_times(path: P, times: FileTimes) -> Result<()> { unimplemented!() }

use std::fs::set_times_nofollow;
/// Changes the timestamps of the file or symlink at the specified path.
pub fn set_times_nofollow( path: P, times: FileTimes, ) -> Result<()> { unimplemented!() }

use std::fs::soft_link;
/// replaced with std::os::unix::fs::symlink and std::os::windows::fs::{symlink_file, symlink_dir}
pub fn soft_link( original: P, link: Q, ) -> Result<()> { unimplemented!() }

use std::fs::symlink_metadata;
/// Queries the metadata about a file without following symlinks.
pub fn symlink_metadata(path: P) -> Result<Metadata> { unimplemented!() }

use std::fs::write;
/// Writes a slice as the entire contents of a file.
pub fn write(path: P, contents: C) -> Result<()> { unimplemented!() }
