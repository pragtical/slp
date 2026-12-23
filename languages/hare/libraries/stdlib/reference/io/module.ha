use io;

// Import `io` to use these exported functions.
export namespace io {

  // Copies data from one handle into another. If reading from the source file
  // returns zero (underread), the copy is terminated and the amount of data
  // copied is returned. Note that this function will never return if the source
  // handle is infinite.
  export fn copy(dest: handle, src: handle) (size | error);

  // Reads an entire stream into a []u8. The caller must free the return value.
  // Note that this function will never return if the handle is infinite.
  export fn drain(in: handle) ([]u8 | error);

  // Apply or remove an advisory lock on an open file. If block is true, the
  // request will block while waiting for the lock.
  export fn lock(fd: file, block: bool, op: lockop) (bool | error);

  // Truncate a file to a specified length. The file must be open for writing.
  export fn trunc(fd: file, ln: size) (void | error);

  // Reads up to len(buf) bytes from a `handle` into the given buffer, returning
  // the number of bytes read.
  export fn read(h: handle, buf: []u8) (size | EOF | error);

  // Writes up to len(buf) bytes to the `handle` from the given buffer,
  // returning the number of bytes written.
  export fn write(h: handle, buf: const []u8) (size | error);

  // Closes a `handle`. No further operations against this handle are permitted
  // after calling this function. Closing a file handle can fail only under
  // certain conditions (for example, closing a file twice, or an interrupted
  // syscall). However, the user should not attempt to close the file again on
  // failure - at best the user should print a diagnostic message and move on. See
  // close(2) for details.
  export fn close(h: handle) (void | error);

  // Sets the offset within a `handle`, returning the new offset. The new offset
  // is obtained by adding `off` to the position specified by `whence`.
  export fn seek(h: handle, off: off, w: whence) (off | error);

  // Returns the current offset within a `handle`.
  export fn tell(h: handle) (off | error);

  // Create an overlay stream that only allows a limited amount of bytes to be
  // read from the underlying stream. This stream does not need to be closed, and
  // closing it does not close the underlying stream. Reading any data beyond the
  // given limit causes the reader to return `EOF`.
  export fn limitreader(source: handle, limit: size) limitstream;

  // Create an overlay stream that only allows a limited amount of bytes to be
  // written to the underlying stream. This stream does not need to be closed, and
  // closing it does not close the underlying stream. Writing beyond the given
  // limit causes the writer to return short writes (as few as zero bytes).
  export fn limitwriter(source: handle, limit: size) limitstream;

  // Creates a stream which copies writes and reads into 'sink' after forwarding
  // them to the handle 'h'. This stream does not need to be closed, and closing
  // it will not close the secondary stream.
  export fn tee(h: handle, sink: handle) teestream;

  // Converts an I/O `error` into a user-friendly string.
  export fn strerror(err: error) str;

  // Create an overlay stream that allows bytes to be "unread", such that the
  // unread bytes are always returned before new bytes are fetched from the
  // underlying stream. For example,
  //
  // let s = io::unreader(...);
  // io::unread(&s, [3, 4])!;
  // io::unread(&s, [1, 2])!;
  // let buf: [4]u8 = [0...];
  // io::read(&s, buf)!;
  //
  // will fill buf with [1, 2, 3, 4] and not issue any reads to the underlying
  // stream.
  //
  // There is no limit to the number of bytes which may be unread. The unreader
  // stream must be closed, and doing so will not automatically close the
  // underlying stream.
  export fn unreader(source: handle) unstream;

  // Unreads bytes onto an unreader stream, such that they're returned before new
  // bytes are fetched from the underlying stream. See `unreader` for details.
  export fn unread(s: *unstream, buf: []u8) (void | nomem);

  // Reads an entire buffer, perhaps issuing several `read` calls to do so. If
  // EOF is immediately encountered, it is returned; if `EOF` is encountered
  // partway through reading the buffer, `underread` is returned.
  export fn readall(in: handle, buf: []u8) (size | EOF | error);

  // Reads an entire buffer, perhaps issuing several `read` calls to do so. If
  // `EOF` is encountered, `underread` is returned.
  export fn mustread(in: handle, buf: []u8) (size | error);

  // Writes an entire buffer, perhaps issuing several `write` calls to do so.
  // Aborts on errors after partial writes. Hence it should only be used if it is
  // certain that the underlying writes will not fail after an initial write.
  export fn writeall(out: handle, buf: const []u8) (size | error);

}
