// Use `import os.filelock` for filelock support. The module provides `LockMode`, `new`, `new_file` and `FileLock`.
module filelock

  // LockMode describes whether an existing file lock is shared/read or exclusive/write.
  pub enum LockMode

  // acquire blocks until the lock is acquired.
  pub fn (s FileLock) acquire() !

  // release unlocks the file and closes the underlying file descriptor or handle.
  pub fn (s FileLock) release() bool

  // try_acquire tries to acquire the lock without blocking.
  pub fn (s FileLock) try_acquire() bool

  // wait_acquire keeps trying to acquire the lock until `timeout` expires.
  pub fn (s FileLock) wait_acquire(timeout time.Duration) bool

  // new creates a sidecar lock file that is removed again when the lock is released.
  pub fn new(file_name string) FileLock

  // new_file creates a lock for an existing file path using OS-level file locking.
  pub fn new_file(path string, options LockOptions) FileLock
  // Represents file lock in `os.filelock`. Returned by `filelock.new()` and `filelock.new_file()`.
  pub struct FileLock {
  }

  // LockOptions configures how `new_file` locks an existing file.
  pub struct LockOptions {
  pub:
    // Set length when constructing `LockOptions`. Used by `new_file()`.
    len u64
    // Set mode when constructing `LockOptions`. Defaults to `.exclusive`. Used by `new_file()`.
    mode LockMode
    // Set start when constructing `LockOptions`. Used by `new_file()`.
    start u64
  }
