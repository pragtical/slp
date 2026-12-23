use io;

// Import `io` to use these exported functions.
export namespace io {

  // Duplicates a file descriptor.
  // Build selector `+dragonfly`.
  export fn dup(old: file, flags: dupflag = dupflag::NONE) (file | error);

  // Duplicates a file descriptor and stores the new file at a specific file
  // descriptor number. If the file indicated by "new" already refers to an open
  // file, this file will be closed before the file descriptor is reused.
  // Build selector `+dragonfly`.
  export fn dup2(old: file, new: file, flags: dupflag = dupflag::NONE) (file | error);

  // Performs the mmap syscall. Consult your system for documentation on this
  // function.
  // Build selector `+dragonfly`.
  export fn mmap(addr: nullable *opaque, length: size, prot: prot, flags: mflag, fd: file, offs: size) (*opaque | errors::error);

  // Unmaps memory previously mapped with `mmap`.
  // Build selector `+dragonfly`.
  export fn munmap(addr: *opaque, length: size) (void | errors::error);

  // Opens a Unix file descriptor as a file. This is a low-level interface, to
  // open files most programs will use something like `os::open`. This function
  // is not portable.
  // Build selector `+dragonfly`.
  export fn fdopen(fd: int) file;

  // Flushes all in-flight I/O for the given file descriptor to persistent
  // storage, flushing any writes the kernel has cached, and any changes to the
  // corresponding inode.
  // Build selector `+dragonfly`.
  export fn fsync(fd: file) (void | error);

  // Flushes all in-flight I/O for the given file descriptor to persistent
  // storage, flushing any writes the kernel has cached. Only persists changes to
  // the associated inode if it is not required for the file contents to be
  // successfully retrieved. If the file size has changed, for example, this will
  // block until the inode is updated; but it would not block on an update to its
  // mtime.
  // Build selector `+dragonfly`.
  export fn fdatasync(fd: file) (void | error);

  // Creates a vector for use with `writev` and `readv`.
  // Build selector `+dragonfly`.
  export fn mkvector(buf: []u8) vector;

  // Returns the byte slice a `vector` refers to.
  // Build selector `+dragonfly`.
  export fn vector_buf(vec: *vector) []u8;

  // Performs a vectored read on the given file. A read is performed on each of
  // the vectors, prepared with `mkvector`, in order, and the total number of
  // bytes read is returned.
  // Build selector `+dragonfly`.
  export fn readv(fd: file, vectors: vector...) (size | EOF | error);

  // Performs a vectored write on the given file. Each of the vectors, prepared
  // with `mkvector`, are written to the file in order, and the total number of
  // bytes written is returned.
  // Build selector `+dragonfly`.
  export fn writev(fd: file, vectors: vector...) (size | error);

}
