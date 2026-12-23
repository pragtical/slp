import "core:sys/freebsd"

// Use `import "core:sys/freebsd"` for freebsd support. The module provides `accept4_T`, `accept4_nil`, `accept_T` and `accept_nil`.
package sys_freebsd

  // Accept a connection on a socket.
  accept4_T :: proc(s: Fd, sockaddr: ^$T, flags: Socket_Flags = {}) -> (Fd, Errno)

  // Accept a connection on a socket.
  accept4_nil :: proc(s: Fd, flags: Socket_Flags = {}) -> (Fd, Errno)

  // Accept a connection on a socket.
  accept_T :: proc(s: Fd, sockaddr: ^$T) -> (Fd, Errno)

  // Accept a connection on a socket.
  accept_nil :: proc(s: Fd) -> (Fd, Errno)

  // Assign a local protocol address to a socket.
  bind :: proc(s: Fd, sockaddr: ^$T, addrlen: socklen_t) -> Errno

  // Delete a descriptor.
  close :: proc(fd: Fd) -> Errno

  // Initiate a connection on a socket.
  connect :: proc(fd: Fd, sockaddr: ^$T, addrlen: socklen_t) -> Errno

  // File control.
  fcntl :: proc(fd: Fd, cmd: File_Control_Command, arg: c.int) -> (int, Errno)
  // Low-level add seals operation in `sys.freebsd`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_add_seals :: proc(fd: Fd, seals: File_Seals) -> Errno
  // Low-level dupfd operation in `sys.freebsd`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_dupfd :: proc(fd: Fd, newfd: Fd) -> (Fd, Errno)
  // Low-level get seals operation in `sys.freebsd`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_get_seals :: proc(fd: Fd) -> (File_Seals, Errno)
  // Low-level getfd operation in `sys.freebsd`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_getfd :: proc(fd: Fd) -> (bool, Errno)
  // Low-level getfl operation in `sys.freebsd`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_getfl :: proc(fd: Fd) -> (File_Status_Flags, Errno)
  // Low-level getlk operation in `sys.freebsd`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_getlk :: proc(fd: Fd, flock: ^File_Lock) -> Errno
  // Low-level getown operation in `sys.freebsd`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_getown :: proc(fd: Fd) -> (pid_t, Errno)
  // Low-level setfd operation in `sys.freebsd`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_setfd :: proc(fd: Fd, close_on_exec: bool) -> Errno
  // Low-level setfl operation in `sys.freebsd`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_setfl :: proc(fd: Fd, flags: File_Status_Flags) -> Errno
  // Low-level setlk operation in `sys.freebsd`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_setlk :: proc(fd: Fd, flock: ^File_Lock) -> Errno
  // Low-level setown operation in `sys.freebsd`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_setown :: proc(fd: Fd, pid: pid_t) -> Errno

  // Synchronize changes to a file.
  fsync :: proc(fd: Fd) -> Errno

  // Get name of connected peer
  getpeername :: proc(s: Fd, sockaddr: ^$T) -> Errno

  // Get parent or calling process identification.
  getpid :: proc() -> pid_t

  // Get socket name.
  getsockname :: proc(s: Fd, sockaddr: ^$T) -> Errno
  // Getsockname or peername for `sys.freebsd`. When `!ok`, returns `cast(Errno)result`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/freebsd/syscalls.odin#L207)
  getsockname_or_peername :: proc(s: Fd, sockaddr: ^$T, is_peer: bool) -> Errno
  // Ioctl for `sys.freebsd`. Usage: `sys_freebsd.ioctl(fd, request, arg)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/freebsd/syscalls.odin#L639)
  ioctl :: proc(fd: Fd, request: c.ulong, arg: uintptr) -> (int, Errno)

  // Listen for connections on a socket.
  listen :: proc(s: Fd, backlog: int) -> Errno

  // Open or create a file for reading, writing or executing.
  open :: proc(path: string, flags: File_Status_Flags, mode: int = 0o000) -> (Fd, Errno)

  // Read input without modifying the file pointer.
  pread :: proc(fd: Fd, buf: []u8, offset: off_t) -> (int, Errno)

  // Write output without modifying the file pointer.
  pwrite :: proc(fd: Fd, buf: []u8, offset: off_t) -> (int, Errno)

  // Read input.
  read :: proc(fd: Fd, buf: []u8) -> (int, Errno)

  // Receive message(s) from a socket.
  recv :: proc(s: Fd, buf: []u8, flags: Recv_Flags) -> (int, Errno)

  // Receive message(s) from a socket.
  recvfrom :: proc(s: Fd, buf: []u8, flags: Recv_Flags, from: ^$T) -> (int, Errno)

  // Send message(s) from a socket.
  send :: proc(s: Fd, msg: []u8, flags: Send_Flags) -> (int, Errno)

  // Send message(s) from a socket.
  sendto :: proc(s: Fd, msg: []u8, flags: Send_Flags, to: ^$T) -> (int, Errno)

  // Get and set options on sockets.
  setsockopt :: proc(s: Fd, level: Valid_Socket_Option_Level, optname: Socket_Option, optval: rawptr, optlen: socklen_t) -> Errno

  // Disable sends and/or receives on a socket.
  shutdown :: proc(s: Fd, how: Shutdown_Method) -> Errno

  // Create an endpoint for communication.
  socket :: proc(domain: Protocol_Family, type: Socket_Type, protocol: Protocol) -> (Fd, Errno)

  // Get or set system information.
  sysctl :: proc(mib: []MIB_Identifier, oldp: rawptr, oldlenp: ^c.size_t, newp: rawptr, newlen: c.size_t) -> Errno

  // Write output.
  write :: proc(fd: Fd, buf: []u8) -> (int, Errno)
