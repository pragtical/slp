use std::os::chown;
/// Change the owner and group of the specified path.
pub fn chown( dir: P, uid: Option<u32>, gid: Option<u32>, ) -> Result<()> { unimplemented!() }

use std::os::chroot;
/// Change the root directory of the current process to the specified path.
pub fn chroot(dir: P) -> Result<()> { unimplemented!() }

use std::os::fchown;
/// Change the owner and group of the file referenced by the specified open file descriptor.
pub fn fchown(fd: F, uid: Option<u32>, gid: Option<u32>) -> Result<()> { unimplemented!() }

use std::os::lchown;
/// Change the owner and group of the specified path, without dereferencing symbolic links.
pub fn lchown( dir: P, uid: Option<u32>, gid: Option<u32>, ) -> Result<()> { unimplemented!() }

use std::os::mkfifo;
/// Create a FIFO special file at the specified path with the specified mode.
pub fn mkfifo(path: P, permissions: Permissions) -> Result<()> { unimplemented!() }

use std::os::symlink;
/// Creates a new symbolic link on the filesystem.
pub fn symlink( original: P, link: Q, ) -> Result<()> { unimplemented!() }

use std::os::parent_id;
/// Returns the OS-assigned process identifier associated with this process’s parent.
pub fn parent_id() -> u32 { unimplemented!() }

use std::os::symlink_path;
/// Creates a symbolic link.
pub fn symlink_path( old_path: P, new_path: U, ) -> Result<()> { unimplemented!() }

use std::os::junction_point;
/// Creates a junction point.
pub fn junction_point( original: P, link: Q, ) -> Result<()> { unimplemented!() }

use std::os::symlink_dir;
/// Creates a new symlink to a directory on the filesystem.
pub fn symlink_dir( original: P, link: Q, ) -> Result<()> { unimplemented!() }

use std::os::symlink_file;
/// Creates a new symlink to a non-directory file on the filesystem.
pub fn symlink_file( original: P, link: Q, ) -> Result<()> { unimplemented!() }
