use std::fs::File;

/// Handle to an open file. Import `std::io::Read` or `Write` to use the corresponding trait
/// methods.
impl File {

  /// Attempts to open a file in read-only mode.
  pub fn open(path: P) -> io::Result<File> { unimplemented!() }

  /// Opens a file in write-only mode.
  pub fn create(path: P) -> io::Result<File> { unimplemented!() }

  /// Creates a new file in read-write mode; error if the file exists.
  pub fn create_new(path: P) -> io::Result<File> { unimplemented!() }

  /// Returns a new OpenOptions object.
  pub fn options() -> OpenOptions { unimplemented!() }

  /// Attempts to sync all OS-internal file content and metadata to disk.
  pub fn sync_all(&self) -> io::Result<()> { unimplemented!() }

  /// This function is similar to [`sync_all`], except that it might not synchronize file metadata to the filesystem.
  pub fn sync_data(&self) -> io::Result<()> { unimplemented!() }

  /// Acquire an exclusive lock on the file. Blocks until the lock can be acquired.
  pub fn lock(&self) -> io::Result<()> { unimplemented!() }

  /// Acquire a shared (non-exclusive) lock on the file. Blocks until the lock can be acquired.
  pub fn lock_shared(&self) -> io::Result<()> { unimplemented!() }

  /// Try to acquire an exclusive lock on the file.
  pub fn try_lock(&self) -> Result<(), TryLockError> { unimplemented!() }

  /// Try to acquire a shared (non-exclusive) lock on the file.
  pub fn try_lock_shared(&self) -> Result<(), TryLockError> { unimplemented!() }

  /// Release all locks on the file.
  pub fn unlock(&self) -> io::Result<()> { unimplemented!() }

  /// Truncates or extends the underlying file, updating the size of this file to become `size`.
  pub fn set_len(&self, size: u64) -> io::Result<()> { unimplemented!() }

  /// Queries metadata about the underlying file.
  pub fn metadata(&self) -> io::Result<Metadata> { unimplemented!() }

  /// Creates a new `File` instance that shares the same underlying file handle as the existing `File` instance. Reads, writes, and seeks will affect both `File` instances simultaneously.
  pub fn try_clone(&self) -> io::Result<File> { unimplemented!() }

  /// Changes the permissions on the underlying file.
  pub fn set_permissions(&self, perm: Permissions) -> io::Result<()> { unimplemented!() }

  /// Changes the timestamps of the underlying file.
  pub fn set_times(&self, times: FileTimes) -> io::Result<()> { unimplemented!() }

  /// Changes the modification time of the underlying file.
  pub fn set_modified(&self, time: SystemTime) -> io::Result<()> { unimplemented!() }
}
