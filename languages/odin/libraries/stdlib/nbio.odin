import "core:nbio"


// package nbio implements a non-blocking I/O and event loop abstraction layer over several platform-specific asynchronous I/O APIs.
package nbio
  // Handle accept completion for a pending nonblocking operation.
  accept_callback :: proc(op: ^Operation)
  // Handle accept completion for a pending nonblocking operation.
  accept_callback :: proc(op: ^Operation, res: i32)
  // Handle accept execution for a queued nonblocking operation.
  accept_exec :: proc(op: ^Operation)
  // Handle accept execution for a queued nonblocking operation.
  accept_exec :: proc(op: ^Operation) -> Op_Result

  // Initialize or increment the reference counted event loop for the current thread.
  acquire_thread_event_loop :: proc() -> General_Error
  // Add pending for `nbio`. Requires `op._impl.next == nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_posix.odin#L1238)
  add_pending :: proc(op: ^Operation, filter: kq.Filter, ident: uintptr)
  // Advance and constrain bufs for `nbio`. Usage: `nbio.advance_and_constrain_bufs(bufs, processed)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl.odin#L405)
  advance_and_constrain_bufs :: proc(bufs: [][]byte, processed: int) -> (constrained: [][]byte, total: int)

  // Associate the given OS handle, not opened through this package, with the event loop.
  associate_handle :: proc(handle: uintptr, l: ^Event_Loop = nil, loc := #caller_location) -> (Handle, Association_Error)

  // Associate the given socket, not created through this package, with the event loop.
  associate_socket :: proc(socket: Any_Socket, l: ^Event_Loop = nil, loc := #caller_location) -> Association_Error

  // Returns the active I/O backend for the given event loop (or the current thread's event loop if `l` is nil), or `.None` if no event loop is currently acquired.
  backend :: proc(l: ^Event_Loop = nil) -> Backend
  // Bufs delete for `nbio`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl.odin#L382)
  bufs_delete :: proc(bufs: ^Bufs($N), orig: [][]byte, allocator: runtime.Allocator)
  // Bufs init for `nbio`. Updates `bufs.total`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl.odin#L361)
  bufs_init :: proc(bufs: ^Bufs($N), orig: ^[][]byte, allocator: runtime.Allocator) -> runtime.Allocator_Error
  // Convert bufs to process.
  bufs_to_process :: proc(bufs: ^Bufs($N), orig: [][]byte, processed: int) -> (working: [][]byte, total: int)

  // Cancels an in-progress operation and still invokes its callback once the kernel is finished with it.
  cancel :: proc(target: ^Operation)
  // Cancel iocp op for `nbio`. Requires `handle != win.INVALID_HANDLE`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_windows.odin#L974)
  cancel_iocp_op :: proc(op: ^Operation)
  // Check timeouts for `nbio`. Usage: `nbio.check_timeouts(l)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_epoll.odin#L570)
  check_timeouts :: proc(l: ^Event_Loop) -> (expired: int)
  // Cleanup op handles for `nbio`. Usage: `nbio.cleanup_op_handles(op)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_epoll.odin#L587)
  cleanup_op_handles :: proc(op: ^Operation)
  // Cleanup op handles for `nbio`. Usage: `nbio.cleanup_op_handles(op, destroy)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_epoll.odin#L587)
  cleanup_op_handles :: proc(op: ^Operation, destroy := false)
  // Convert closable to fd.
  closable_to_fd :: proc(subject: Closable) -> (linux.Fd, bool)
  // Handle close completion for a pending nonblocking operation.
  close_callback :: proc(op: ^Operation, res: i32)
  // Close dial socket for `nbio`. Usage: `nbio.close_dial_socket(op, destroy)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_epoll.odin#L425)
  close_dial_socket :: proc(op: ^Operation, destroy := false)
  // Handle close execution for a queued nonblocking operation.
  close_exec :: proc(op: ^Operation)
  // Close fd for `nbio`. Usage: `nbio.close_fd(l, fd)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_epoll.odin#L420)
  close_fd :: proc(l: ^Event_Loop, fd: linux.Fd) -> linux.Errno

  // Creates a TCP socket for use in `nbio` and relates it to the given event loop.
  create_tcp_socket :: proc(family: Address_Family, l: ^Event_Loop = nil, loc := #caller_location) -> (net.TCP_Socket, Create_Socket_Error)

  // Creates a UDP socket for use in `nbio` and relates it to the given event loop.
  create_udp_socket :: proc(family: Address_Family, l: ^Event_Loop = nil, loc := #caller_location) -> (net.UDP_Socket, Create_Socket_Error)
  // Returns `_current_thread_event_loop(loc)`.
  current_thread_event_loop :: proc(loc := #caller_location) -> ^Event_Loop
  // Debug for `nbio`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl.odin#L282)
  debug :: proc(contents: ..Debuggable, location := #caller_location)

  // Detach an operation from the package's lifetime management.
  detach :: proc(op: ^Operation)
  // Handle dial completion for a pending nonblocking operation.
  dial_callback :: proc(op: ^Operation)
  // Handle dial completion for a pending nonblocking operation.
  dial_callback :: proc(op: ^Operation, res: i32)
  // Handle dial execution for a queued nonblocking operation.
  dial_exec :: proc(op: ^Operation)
  // Handle dial execution for a queued nonblocking operation.
  dial_exec :: proc(op: ^Operation) -> (result: Op_Result)
  // Handle dial execution for a queued nonblocking operation.
  dial_exec :: proc(op: ^Operation) -> Op_Result

  // Disassociate an externally-owned socket/fd from the event loop before an external library closes it.
  disassociate_socket :: proc(socket: Any_Socket, l: ^Event_Loop = nil, loc := #caller_location)
  // Convert endpoint to sockaddr.
  endpoint_to_sockaddr :: proc($T: typeid, ep: Endpoint) -> (sockaddr: T)
  // Convert endpoint to sockaddr.
  endpoint_to_sockaddr :: proc(ep: Endpoint) -> (sockaddr: posix.sockaddr_storage)
  // Convert endpoint to sockaddr.
  endpoint_to_sockaddr :: proc(ep: Endpoint) -> (sockaddr: win.SOCKADDR_STORAGE_LH)
  // Enqueue for `nbio`. Usage: `nbio.enqueue(op, ok)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_uring.odin#L465)
  enqueue :: proc(op: ^Operation, _: ^linux.IO_Uring_SQE, ok: bool)

  // Ensures the current thread has an initialized event loop without adding a reference if one is already active.
  ensure_thread_event_loop :: proc() -> General_Error
  // Epoll wait timeout for `nbio`. When `err != .ENOSYS && err != .EPERM && err != .EACCES`, returns `n, err`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_epoll.odin#L291)
  epoll_wait_timeout :: proc(l: ^Event_Loop, events: []linux.EPoll_Event, timeout: time.Duration) -> (i32, linux.Errno)
  // Error string for `nbio`. Usage: `nbio.error_string(err)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/errors.odin#L40)
  error_string :: proc(err: Error) -> string
  // Error string recv for `nbio`. Usage: `nbio.error_string_recv(recv_err)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/errors.odin#L63)
  error_string_recv :: proc(recv_err: Recv_Error) -> string
  // Error string send for `nbio`. Usage: `nbio.error_string_send(send_err)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/errors.odin#L71)
  error_string_send :: proc(send_err: Send_Error) -> string
  // Error string sendfile for `nbio`. Usage: `nbio.error_string_sendfile(send_err)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/errors.odin#L79)
  error_string_sendfile :: proc(send_err: Send_File_Error) -> string

  // Execute an operation.
  exec :: proc(op: ^Operation, trigger_wake_up := true)

  // Non-blocking, contextless, and async-signal-safe variant of `exec`.
  exec_urgent :: proc(op: ^Operation, trigger_wake_up := true) -> (ok: bool)
  // Fail fd ops for `nbio`. Usage: `nbio.fail_fd_ops(l, head, errno)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_epoll.odin#L498)
  fail_fd_ops :: proc(l: ^Event_Loop, head: ^Operation, errno: linux.Errno)
  // File type from mode for `nbio`. Possible results include `.Device`, `.Directory` and `.Pipe_Or_Socket`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux.odin#L393)
  file_type_from_mode :: proc(mode: linux.Mode) -> File_Type
  // Flush dirty fds for `nbio`. Usage: `nbio.flush_dirty_fds(l)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_epoll.odin#L437)
  flush_dirty_fds :: proc(l: ^Event_Loop)
  // Forget fd for `nbio`. Usage: `nbio.forget_fd(l, fd)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_epoll.odin#L405)
  forget_fd :: proc(l: ^Event_Loop, fd: linux.Fd)
  // G ref for `nbio`. When `g.err != nil`, returns `g.err`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_windows.odin#L888)
  g_ref :: proc() -> General_Error
  // G unref for `nbio`. Updates `g.err`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_windows.odin#L937)
  g_unref :: proc()
  // Read result for `nbio`. Inspect `err` before consuming the other returned values.
  get_result :: proc(over: win.OVERLAPPED) -> (n: int, err: win.System_Error)
  // Handle completed for `nbio`. Usage: `nbio.handle_completed(op)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_uring.odin#L395)
  handle_completed :: proc(op: ^Operation)
  // Handle completed for `nbio`. Usage: `nbio.handle_completed(op, res)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_uring.odin#L395)
  handle_completed :: proc(op: ^Operation, res: i32)
  // Handle fd ready for `nbio`. Usage: `nbio.handle_fd_ready(l, fd, events)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_epoll.odin#L512)
  handle_fd_ready :: proc(l: ^Event_Loop, fd: linux.Fd, events: linux.EPoll_Event_Set)
  // Test whether the input is fresh under the rules of `nbio`. Returns `over.Internal == nil && over.InternalHigh == nil`.
  is_fresh :: proc(over: win.OVERLAPPED) -> bool
  // Test whether the input is incomplete under the rules of `nbio`.
  is_incomplete :: proc(err: win.System_Error) -> bool
  // Test whether the input is pending under the rules of `nbio`. Returns `over.Internal == STATUS_PENDING`.
  is_pending :: proc(over: win.OVERLAPPED) -> bool

  // Creates a socket, sets non blocking mode, relates it to the given IO, binds the socket to the given endpoint and starts listening.
  listen_tcp :: proc(endpoint: Endpoint, backlog := 1000, l: ^Event_Loop = nil, loc := #caller_location) -> (socket: TCP_Socket, err: net.Network_Error)
  // Load socket function for `nbio`. Requires `rc != win.SOCKET_ERROR`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_windows.odin#L1916)
  load_socket_fn :: proc(subject: win.SOCKET, guid: win.GUID, fn: ^$T)
  // Mark dirty for `nbio`. Updates `state.dirty`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_epoll.odin#L354)
  mark_dirty :: proc(l: ^Event_Loop, fd: linux.Fd, state: ^Epoll_Fd_State)
  // Returns `len(mpscq.buffer)`.
  mpsc_cap :: proc(mpscq: ^Multi_Producer_Single_Consumer) -> int
  // Mpsc count for `nbio`. Delegates to `sync.atomic_load_explicit(&mpscq.count, .Relaxed)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/mpsc.odin#L58)
  mpsc_count :: proc(mpscq: ^Multi_Producer_Single_Consumer) -> int
  // Mpsc dequeue for `nbio`. When `ret == nil`, returns `nil`. Requires `r > 0`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/mpsc.odin#L43)
  mpsc_dequeue :: proc(mpscq: ^Multi_Producer_Single_Consumer) -> rawptr
  // Mpsc destroy for `nbio`. Delegates to `delete(mpscq.buffer, allocator)`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/mpsc.odin#L24)
  mpsc_destroy :: proc(mpscq: ^Multi_Producer_Single_Consumer, allocator: runtime.Allocator)
  // Mpsc enqueue for `nbio`. Usage: `nbio.mpsc_enqueue(mpscq, obj, reserve)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/mpsc.odin#L29)
  mpsc_enqueue :: proc(mpscq: ^Multi_Producer_Single_Consumer, obj: rawptr, reserve := 0) -> bool
  // Mpsc init for `nbio`. Updates `mpscq.buffer` and `mpscq.mask`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/mpsc.odin#L16)
  mpsc_init :: proc(mpscq: ^Multi_Producer_Single_Consumer, cap: int, allocator: runtime.Allocator) -> runtime.Allocator_Error

  // Returns the current time (cached during an event loop tick, fresh `time.now()` outside a tick).
  now :: proc() -> time.Time
  // Convert nanoseconds to time spec.
  ns_to_time_spec :: proc(nsec: i64) -> linux.Time_Spec

  // Returns the number of in-progress operations to be completed on the event loop.
  num_waiting :: proc(l: Maybe(^Event_Loop) = nil) -> int
  // Op kq ident filter for `nbio`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_posix.odin#L1272)
  op_kq_ident_filter :: proc(target: ^Operation) -> (ident: uintptr, filter: kq.Filter, ok: bool)
  // Op list push back for `nbio`. Requires `op._impl.epoll.next == nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_epoll.odin#L327)
  op_list_push_back :: proc(list: ^Epoll_Op_List, op: ^Operation)
  // Op list push front for `nbio`. Requires `op._impl.epoll.next == nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_epoll.odin#L315)
  op_list_push_front :: proc(list: ^Epoll_Op_List, op: ^Operation)
  // Op list remove for `nbio`. Updates `list.head` and `list.tail`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_epoll.odin#L339)
  op_list_remove :: proc(list: ^Epoll_Op_List, op: ^Operation)
  // Op watch info for `nbio`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_epoll.odin#L617)
  op_watch_info :: proc(op: ^Operation) -> (fd: linux.Fd, is_write: bool, expires: time.Time, ok: bool)
  // Handle open completion for a pending nonblocking operation.
  open_callback :: proc(op: ^Operation, res: i32)
  // Handle open execution for a queued nonblocking operation.
  open_exec :: proc(op: ^Operation)
  // Open flags from mode for `nbio`. Usage: `nbio.open_flags_from_mode(mode)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux.odin#L321)
  open_flags_from_mode :: proc(mode: File_Flags) -> linux.Open_Flags

  // Opens a file and associates it with the event loop.
  open_sync :: proc(path: string, dir: Handle = CWD, mode: File_Flags = {.Read}, perm := Permissions_Default_File, l: ^Event_Loop = nil, loc := #caller_location) -> (handle: Handle, err: FS_Error)
  // Operation handle for `nbio`. Possible results include `.INVALID_HANDLE`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_windows.odin#L947)
  operation_handle :: proc(op: ^Operation) -> win.HANDLE
  // Handle poll completion for a pending nonblocking operation.
  poll_callback :: proc(op: ^Operation)
  // Handle poll completion for a pending nonblocking operation.
  poll_callback :: proc(op: ^Operation, res: i32)
  // Handle poll execution for a queued nonblocking operation.
  poll_exec :: proc(op: ^Operation)
  // Handle poll execution for a queued nonblocking operation.
  poll_exec :: proc(op: ^Operation) -> Op_Result
  // POSIX accept error for `nbio`. Delegates to `net._accept_error(freebsd.Errno(posix.errno()))`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_posix_freebsd.odin#L30)
  posix_accept_error :: proc() -> Accept_Error
  // POSIX dial error for `nbio`. Delegates to `net._dial_error(freebsd.Errno(posix.errno()))`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_posix_freebsd.odin#L34)
  posix_dial_error :: proc() -> Dial_Error
  // POSIX listen error for `nbio`. Delegates to `net._listen_error(freebsd.Errno(posix.errno()))`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_posix_freebsd.odin#L26)
  posix_listen_error :: proc() -> Listen_Error
  // POSIX sendfile for `nbio`. Usage: `nbio.posix_sendfile(fd, s, offset, nbytes)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_posix_darwin.odin#L9)
  posix_sendfile :: proc(fd: Handle, s: TCP_Socket, offset, nbytes: int) -> (sent: int, ok := true)
  // POSIX TCP recv error for `nbio`. Delegates to `net._tcp_recv_error(freebsd.Errno(posix.errno()))`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_posix_freebsd.odin#L46)
  posix_tcp_recv_error :: proc() -> TCP_Recv_Error
  // POSIX TCP send error for `nbio`. Delegates to `net._tcp_send_error(freebsd.Errno(posix.errno()))`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_posix_freebsd.odin#L38)
  posix_tcp_send_error :: proc() -> TCP_Send_Error
  // POSIX UDP recv error for `nbio`. Delegates to `net._udp_recv_error(freebsd.Errno(posix.errno()))`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_posix_freebsd.odin#L50)
  posix_udp_recv_error :: proc() -> UDP_Recv_Error
  // POSIX UDP send error for `nbio`. Delegates to `net._udp_send_error(freebsd.Errno(posix.errno()))`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_posix_freebsd.odin#L42)
  posix_udp_send_error :: proc() -> UDP_Send_Error
  // Push completed for `nbio`. Usage: `nbio.push_completed(l, op)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_epoll.odin#L251)
  push_completed :: proc(l: ^Event_Loop, op: ^Operation)
  // Handle read completion for a pending nonblocking operation.
  read_callback :: proc(op: ^Operation) -> Op_Result
  // Handle read completion for a pending nonblocking operation.
  read_callback :: proc(op: ^Operation, res: i32) -> bool

  // Combines multiple operations (open, stat, read, close) into one that reads an entire regular file.
  read_entire_file :: proc(path: string, user_data: rawptr, cb: Read_Entire_File_Callback, allocator := context.allocator, dir := CWD, l: ^Event_Loop = nil, loc := #caller_location)
  // Handle read execution for a queued nonblocking operation.
  read_exec :: proc(op: ^Operation)
  // Handle read execution for a queued nonblocking operation.
  read_exec :: proc(op: ^Operation) -> Op_Result

  // Reattach an operation to the package's lifetime management.
  reattach :: proc(op: ^Operation)
  // Handle recv completion for a pending nonblocking operation.
  recv_callback :: proc(op: ^Operation) -> Op_Result
  // Handle recv completion for a pending nonblocking operation.
  recv_callback :: proc(op: ^Operation, res: i32) -> bool
  // Handle recv execution for a queued nonblocking operation.
  recv_exec :: proc(op: ^Operation)
  // Handle recv execution for a queued nonblocking operation.
  recv_exec :: proc(op: ^Operation) -> Op_Result

  // Destroy or decrease the reference counted event loop for the current thread.
  release_thread_event_loop :: proc()

  // Remove the given operation from the event loop. The callback of it won't be called and resources are freed.
  remove :: proc(target: ^Operation)
  // Route oob for `nbio`. Usage: `nbio.route_oob(op)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_windows.odin#L239)
  route_oob :: proc(op: ^Operation)

  // Runs the event loop by ticking in a loop until there is no more work to be done.
  run :: proc() -> General_Error
  // Run ready list for `nbio`. Usage: `nbio.run_ready_list(l, fd, is_write)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_epoll.odin#L521)
  run_ready_list :: proc(l: ^Event_Loop, fd: linux.Fd, is_write: bool)

  // Runs the event loop by ticking in a loop until there is no more work to be done, or the flag `done` is `true`.
  run_until :: proc(done: ^bool) -> General_Error
  // Handle send completion for a pending nonblocking operation.
  send_callback :: proc(op: ^Operation) -> Op_Result
  // Handle send completion for a pending nonblocking operation.
  send_callback :: proc(op: ^Operation, res: i32) -> bool
  // Handle send execution for a queued nonblocking operation.
  send_exec :: proc(op: ^Operation)
  // Handle send execution for a queued nonblocking operation.
  send_exec :: proc(op: ^Operation) -> Op_Result
  // Handle sendfile completion for a pending nonblocking operation.
  sendfile_callback :: proc(op: ^Operation) -> Op_Result
  // Handle sendfile completion for a pending nonblocking operation.
  sendfile_callback :: proc(op: ^Operation, res: i32) -> bool
  // Sendfile cleanup for `nbio`. Requires `splice_op.type == ._Splice`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_uring.odin#L1092)
  sendfile_cleanup :: proc(op: ^Operation)
  // `sendfile` is implemented with 2 splices over a pipe.
  sendfile_exec :: proc(op: ^Operation) -> Op_Result
  // `sendfile` is implemented with 2 splices over a pipe.
  sendfile_exec :: proc(op: ^Operation, allow_progress_cb: bool) -> (result: Op_Result)
  // `sendfile` is implemented with 2 splices over a pipe.
  sendfile_exec :: proc(op: ^Operation, allow_progress_cb: bool) -> Op_Result

  // `sendfile` is implemented with 2 splices over a pipe.
  sendfile_exec :: proc(op: ^Operation, splice := true)
  // Set op errno for `nbio`.
  set_op_errno :: proc(op: ^Operation, errno: linux.Errno)
  // Convert sockaddr to endpoint.
  sockaddr_to_endpoint :: proc(addr: ^$T) -> (ep: Endpoint)
  // Convert sockaddr to endpoint.
  sockaddr_to_endpoint :: proc(native_addr: ^posix.sockaddr_storage) -> (ep: Endpoint)
  // Convert sockaddr to endpoint.
  sockaddr_to_endpoint :: proc(native_addr: ^win.SOCKADDR_STORAGE_LH) -> (ep: Endpoint)
  // Handle splice completion for a pending nonblocking operation.
  splice_callback :: proc(op: ^Operation, res: i32) -> bool
  // Read the file type, size and modification time for an open handle. Check the error before using those fields.
  stat :: proc(handle: Handle) -> (type: File_Type, size: i64, last_modified: time.Time, err: FS_Error)
  // Handle stat completion for a pending nonblocking operation.
  stat_callback :: proc(op: ^Operation, res: i32)
  // Handle stat execution for a queued nonblocking operation.
  stat_exec :: proc(op: ^Operation)

  // Each time you call this the implementation checks its state and calls any callbacks which are ready. You would typically call this in a loop.
  tick :: proc(timeout: time.Duration = NO_TIMEOUT) -> General_Error
  // Timeout and delete for `nbio`. Usage: `nbio.timeout_and_delete(target)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_posix.odin#L1369)
  timeout_and_delete :: proc(target: ^Operation)
  // Handle timeout cancel completion for a pending nonblocking operation.
  timeout_cancel_callback :: proc(res: i32)
  // Handle timeout execution for a queued nonblocking operation.
  timeout_exec :: proc(op: ^Operation)
  // Handle timeout execution for a queued nonblocking operation.
  timeout_exec :: proc(op: ^Operation) -> Op_Result
  // Timers destroy for `nbio`. Delegates to `delete(t.entries)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/timers.odin#L26)
  timers_destroy :: proc(t: ^Timers)
  // Timers init for `nbio`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/timers.odin#L22)
  timers_init :: proc(t: ^Timers, allocator: runtime.Allocator)

  // Clamps `user_timeout` (`< 0` means infinite) against the earliest armed timer relative to `l.now`.
  timers_next_timeout :: proc(l: ^Event_Loop, user_timeout: time.Duration) -> time.Duration

  // Pops the earliest timer that has expired (`expires <= l.now`). Safe to call in a loop whose callbacks mutate `l.timers`.
  timers_pop_expired :: proc(l: ^Event_Loop) -> (^Operation, bool)

  // Sets the `.Timeout` error/result field on `op` according to its `Operation_Type`.
  timers_set_op_timeout :: proc(op: ^Operation)
  // Unlink submitted for `nbio`. Requires `vp.head == target`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_posix.odin#L1291)
  unlink_submitted :: proc(target: ^Operation)
  // Unwatch op for `nbio`. Requires `ok`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_epoll.odin#L381)
  unwatch_op :: proc(l: ^Event_Loop, op: ^Operation)

  // Wake up an event loop which may be blocking for completed operations.
  wake_up :: proc(l: ^Event_Loop)
  // Warn for `nbio`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl.odin#L333)
  warn :: proc(text: string, location := #caller_location)
  // Watch fd for `nbio`. Usage: `nbio.watch_fd(l, fd, is_write, op, push_front)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/nbio/impl_linux_epoll.odin#L362)
  watch_fd :: proc(l: ^Event_Loop, fd: linux.Fd, is_write: bool, op: ^Operation, push_front := false)

  // Registers a unit of external (non-nbio) pending work on `l` (defaults to the current thread's event loop), keeping `num_waiting(l) > 0` so `run`, `run_until`, and blocking `tick` stay alive until a matching `work_release` is called.
  work_acquire :: proc(l: ^Event_Loop = nil)

  // Releases a unit of external work previously registered with `work_acquire`. If `l` is on another thread, wakes `l` (from a blocking `tick`, `run`, or `run_until`) when `trigger_wake_up` is true, or when the external work count reaches zero.
  work_release :: proc(l: ^Event_Loop = nil, trigger_wake_up := true)
  // Handle write completion for a pending nonblocking operation.
  write_callback :: proc(op: ^Operation) -> Op_Result
  // Handle write completion for a pending nonblocking operation.
  write_callback :: proc(op: ^Operation, res: i32) -> bool
  // Handle write execution for a queued nonblocking operation.
  write_exec :: proc(op: ^Operation)
  // Handle write execution for a queued nonblocking operation.
  write_exec :: proc(op: ^Operation) -> Op_Result

  // `get_result` above translates NT status codes to errors through RtlNtStatsToDosError, this is context free and can cause weird mappings, thus for sockets we want to call `WSAGetOverlappedResult` which does context based mapping of error codes. See https://stackoverflow.com/questions/28925003/calling-wsagetlasterror-from-an-iocp-thread-return-incorrect-result
  wsa_get_result :: proc(socket: win.SOCKET, over: win.OVERLAPPED) -> (n: int, err: win.System_Error)
