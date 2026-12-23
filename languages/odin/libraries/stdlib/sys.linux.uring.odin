import "core:sys/linux/uring"


// Wrapper/convenience package over the raw io_uring syscalls, providing help with setup, creation, and operating the ring.
package uring

  // Issue the equivalent of an accept4(2) system call.
  accept :: proc(ring: ^Ring, user_data: u64, sockfd: linux.Fd, addr: ^$T, addr_len: ^i32, flags: linux.Socket_FD_Flags, file_index: u32 = 0) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)

  // Attempt to cancel an already issued request.
  async_cancel :: proc(ring: ^Ring, orig_user_data: u64, user_data: u64) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)

  // Issues the equivalent of the bind(2) system call.
  bind :: proc(ring: ^Ring, user_data: u64, sock: linux.Fd, addr: ^$T) -> (sqe: linux.IO_Uring_SQE, ok: bool)

  // Issue the equivalent of a close(2) system call.
  close :: proc(ring: ^Ring, user_data: u64, fd: linux.Fd, file_index: u32 = 0) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)
  // Completion queue make for `sys.linux.uring`. Usage: `uring.completion_queue_make(fd, params, sq)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/uring.odin#L278)
  completion_queue_make :: proc(fd: linux.Fd, params: ^linux.IO_Uring_Params, sq: ^Submission_Queue) -> Completion_Queue

  // Issue the equivalent of a connect(2) system call.
  connect :: proc(ring: ^Ring, user_data: u64, sockfd: linux.Fd, addr: ^$T) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)

  // Copies as many CQEs as are ready, and that can fit into the destination `cqes` slice. If none are available, enters into the kernel to wait for at most `wait_nr` CQEs. Returns the number of CQEs copied, advancing the CQ ring. Provides all the wait/peek methods found in liburing, but with batching and a single method. TODO: allow for timeout.
  copy_cqes :: proc(ring: ^Ring, cqes: []linux.IO_Uring_CQE, wait_nr: u32) -> (n_copied: u32, err: linux.Errno)
  // Copy cqes ready for `sys.linux.uring`. Usage: `uring.copy_cqes_ready(ring, cqes)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/uring.odin#L175)
  copy_cqes_ready :: proc(ring: ^Ring, cqes: []linux.IO_Uring_CQE) -> (n_copied: u32)

  // For advanced use cases only that implement custom completion queue methods. Matches the implementation of cq_advance() in liburing.
  cq_advance :: proc(ring: ^Ring, count: u32)

  // Returns the number of completion queue entries in the completion queue (yet to consume).
  cq_ready :: proc(ring: ^Ring) -> (n_ready: u32)
  // Cq ring needs flush for `sys.linux.uring`. Usage: `uring.cq_ring_needs_flush(ring)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/uring.odin#L192)
  cq_ring_needs_flush :: proc(ring: ^Ring) -> bool

  // For advanced use cases only that implement custom completion queue methods. If you use copy_cqes() or copy_cqe() you must not call cqe_seen() or cq_advance(). Must be called exactly once after a zero-copy CQE has been processed by your application. Not idempotent, calling more than once will result in other CQEs being lost. Matches the implementation of cqe_seen() in liburing.
  cqe_seen :: proc(ring: ^Ring)
  // Release the resources held by this instance. Outstanding references to its internal storage become invalid.
  destroy :: proc(ring: ^Ring)

  // Add, remove or modify entries in the interest list of epoll(7).
  epoll_ctl :: proc(ring: ^Ring, user_data: u64, epfd: linux.Fd, op: linux.EPoll_Ctl_Opcode, fd: linux.Fd, event: ^linux.EPoll_Event) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)
  // Fadvise for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L491)
  fadvise :: proc()

  // Manipulate allocated disk space for a file, see also fallocate(2).
  fallocate :: proc(ring: ^Ring, user_data: u64, fd: linux.Fd, mode: linux.Fallocate_Mode, offset: u64, len: u64) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)
  // Fgetxattr for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L817)
  fgetxattr :: proc()

  // This command is an alternative to using IORING_REGISTER_FILES_UPDATE which then works in an async fashion, like the rest of the uring commands.
  files_update :: proc(ring: ^Ring, user_data: u64, fds: []linux.Fd, off: u64) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)
  // Fixed fd install for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L882)
  fixed_fd_install :: proc()
  // Fixed file for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L886)
  fixed_file :: proc()

  // Sync internal state with kernel ring state on the submission queue side. Returns the number of all pending events in the submission queue. Rationale is to determine that an enter call is needed.
  flush_sq :: proc(ring: ^Ring) -> (n_pending: u32)
  // Free space for `sys.linux.uring`. Requires `free >= 0`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/uring.odin#L81)
  free_space :: proc(ring: ^Ring) -> int
  // Fsetxattr for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L813)
  fsetxattr :: proc()

  // File sync. See also fsync(2).
  fsync :: proc(ring: ^Ring, user_data: u64, fd: linux.Fd, flags: linux.IO_Uring_Fsync_Flags) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)
  // Ftruncate for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L862)
  ftruncate :: proc()
  // Futex wait for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L870)
  futex_wait :: proc()
  // Futex waitv for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L878)
  futex_waitv :: proc()
  // Futex wake for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L874)
  futex_wake :: proc()

  // Returns a pointer to a vacant submission queue entry, or nil if the submission queue is full. NOTE: extra is so you can make sure there is space for related entries, defaults to 1 so a link timeout op can always be added after another.
  get_sqe :: proc(ring: ^Ring, extra: int = 1) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)
  // Getxattr for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L809)
  getxattr :: proc()

  // Initialize and setup an uring, `entries` must be a power of 2 between 1 and 4096.
  init :: proc(ring: ^Ring, params: ^linux.IO_Uring_Params, entries: u32 = DEFAULT_ENTRIES) -> (err: linux.Errno)

  // Adds a link timeout operation.
  link_timeout :: proc(ring: ^Ring, user_data: u64, ts: ^linux.Time_Spec, flags: linux.IO_Uring_Timeout_Flags) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)
  // Linkat for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L752)
  linkat :: proc()

  // Issues the equivalent of the listen(2) system call.
  listen :: proc(ring: ^Ring, user_data: u64, fd: linux.Fd, backlog: u64) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)

  // Issue the equivalent of a madvise(2) system call.
  madvise :: proc(ring: ^Ring, user_data: u64, addr: rawptr, size: u32, advise: linux.MAdvice) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)
  // Mkdirat for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L744)
  mkdirat :: proc()
  // Message ring for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L756)
  msg_ring :: proc()

  // Do not perform any I/O. This is useful for testing the performance of the uring implementation itself.
  nop :: proc(ring: ^Ring, user_data: u64) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)

  // Issue the equivalent of a openat(2) system call.
  openat :: proc(ring: ^Ring, user_data: u64, dirfd: linux.Fd, path: cstring, mode: linux.Mode, flags: linux.Open_Flags, file_index: u32 = 0) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)
  // Openat2 for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L545)
  openat2 :: proc()

  // Poll the fd specified in the submission queue entry for the events specified in the poll_events field.
  poll_add :: proc(ring: ^Ring, user_data: u64, fd: linux.Fd, events: linux.Fd_Poll_Events, flags: linux.IO_Uring_Poll_Add_Flags) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)

  // Remove an existing poll request.
  poll_remove :: proc(ring: ^Ring, user_data: u64, fd: linux.Fd, events: linux.Fd_Poll_Events) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)

  // Update the events of an existing poll request.
  poll_update_events :: proc(ring: ^Ring, user_data: u64, orig_user_data: u64, fd: linux.Fd, events: linux.Fd_Poll_Events) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)

  // Update the user data of an existing poll request.
  poll_update_user_data :: proc(ring: ^Ring, user_data: u64, orig_user_data: u64, new_user_data: u64, fd: linux.Fd) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)
  // Provide buffers for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L703)
  provide_buffers :: proc()

  // Issue the equivalent of a pread(2) system call.
  read :: proc(ring: ^Ring, user_data: u64, fd: linux.Fd, buf: []u8, offset: u64) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)

  // Read operation using a registered buffer, see also read(2) and io_uring_register(2).
  read_fixed :: proc(ring: ^Ring, user_data: u64, fd: linux.Fd, buf: []u8, offset: u64, buf_index: u16) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)
  // Read multishot from the input.
  read_multishot :: proc()

  // Vectored read operation, see also readv(2).
  readv :: proc(ring: ^Ring, user_data: u64, fd: linux.Fd, iovs: []linux.IO_Vec, off: u64) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)

  // Works just like send, but receives instead of sends.
  recv :: proc(ring: ^Ring, user_data: u64, sockfd: linux.Fd, buf: []byte, flags: linux.Socket_Msg, poll_first := false) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)

  // Works just like sendmsg, but receives instead of sends.
  recvmsg :: proc(ring: ^Ring, user_data: u64, fd: linux.Fd, msghdr: ^linux.Msg_Hdr, flags: linux.Socket_Msg, poll_first := false) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)
  // Remove buffers for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L707)
  remove_buffers :: proc()
  // Renameat for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L727)
  renameat :: proc()

  // Issue the equivalent of a send(2) system call.
  send :: proc(ring: ^Ring, user_data: u64, sockfd: linux.Fd, buf: []byte, flags: linux.Socket_Msg, poll_first := false) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)
  // Send zc for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L793)
  send_zc :: proc()

  // Issue the equivalent of a sendmsg(2) system call.
  sendmsg :: proc(ring: ^Ring, user_data: u64, fd: linux.Fd, msghdr: ^linux.Msg_Hdr, flags: linux.Socket_Msg, poll_first := false) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)
  // Sendmsg zc for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L797)
  sendmsg_zc :: proc()
  // Sendto for `sys.linux.uring`. Updates `sqe.addr2` and `sqe.addr_len`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L284)
  sendto :: proc(ring: ^Ring, user_data: u64, sockfd: linux.Fd, buf: []byte, flags: linux.Socket_Msg, dest: ^$T, poll_first := false) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)
  // Setxattr for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L805)
  setxattr :: proc()

  // Issue the equivalent of a shutdown(2) system call.
  shutdown :: proc(ring: ^Ring, user_data: u64, fd: linux.Fd, how: linux.Shutdown_How) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)

  // Issue the equivalent of a socket(2) system call.
  socket :: proc(ring: ^Ring, user_data: u64, domain: linux.Address_Family, socktype: linux.Socket_Type, protocol: linux.Protocol, file_index: u32 = 0) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)

  // Issue the equivalent of a splice(2) system call.
  splice :: proc(ring: ^Ring, user_data: u64, fd_in: linux.Fd, off_in: i64, fd_out: linux.Fd, off_out: i64, len: u32, flags: linux.IO_Uring_Splice_Flags) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)

  // Returns the number of submission queue entries in the submission queue.
  sq_ready :: proc(ring: ^Ring) -> u32

  // Returns true if we are not using an SQ thread (thus nobody submits but us), or if IORING_SQ_NEED_WAKEUP is set and the SQ thread must be explicitly awakened. For the latter case, we set the SQ thread wakeup flag. Matches the implementation of sq_ring_needs_enter() in liburing.
  sq_ring_needs_enter :: proc(ring: ^Ring, flags: ^linux.IO_Uring_Enter_Flags) -> bool

  // Issue the equivalent of a statx(2) system call.
  statx :: proc(ring: ^Ring, user_data: u64, dirfd: linux.Fd, pathname: cstring, flags: linux.FD_Flags, mask: linux.Statx_Mask, buf: ^linux.Statx) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)
  // Submission queue destroy for `sys.linux.uring`. Usage: `uring.submission_queue_destroy(sq)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/uring.odin#L263)
  submission_queue_destroy :: proc(sq: ^Submission_Queue) -> (err: linux.Errno)
  // Submission queue make for `sys.linux.uring`. Updates `sq.array`, `sq.dropped` and `sq.flags`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/uring.odin#L231)
  submission_queue_make :: proc(fd: linux.Fd, params: ^linux.IO_Uring_Params) -> (sq: Submission_Queue, err: linux.Errno)

  // Submits the submission queue entries acquired via get_sqe(). Returns the number of entries submitted. Optionally wait for a number of events by setting `wait_nr`, and/or set a maximum wait time by setting `timeout`.
  submit :: proc(ring: ^Ring, wait_nr: u32 = 0, timeout: ^linux.Time_Spec = nil) -> (n_submitted: u32, err: linux.Errno)
  // Symlinkat for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L748)
  symlinkat :: proc()
  // Sync file range for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L205)
  sync_file_range :: proc()

  // Issue the equivalent of a tee(2) system call.
  tee :: proc(ring: ^Ring, user_data: u64, fd_in: linux.Fd, fd_out: linux.Fd, len: u32, flags: linux.IO_Uring_Splice_Flags) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)

  // Register a timeout operation.
  timeout :: proc(ring: ^Ring, user_data: u64, ts: ^linux.Time_Spec, count: u32, flags: linux.IO_Uring_Timeout_Flags) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)

  // Rmove an existing timeout operation.
  timeout_remove :: proc(ring: ^Ring, user_data: u64, timeout_user_data: u64, flags: linux.IO_Uring_Timeout_Flags) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)

  // Remove a directory entry relative to a directory file descriptor see also unlinkat(2).
  unlinkat :: proc(ring: ^Ring, user_data: u64, dirfd: linux.Fd, path: cstring, flags: linux.FD_Flags) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)
  // Uring command for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L789)
  uring_cmd :: proc()
  // Waitid for `sys.linux.uring`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/uring/ops.odin#L801)
  waitid :: proc()

  // Issue the equivalent of a pwrite(2) system call.
  write :: proc(ring: ^Ring, user_data: u64, fd: linux.Fd, buf: []u8, offset: u64) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)

  // Write operation using a registered buffer, see also write(2) and io_uring_register(2).
  write_fixed :: proc(ring: ^Ring, user_data: u64, fd: linux.Fd, buf: []u8, offset: u64, buf_index: u16) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)

  // Vectored write operation, see also writev(2).
  writev :: proc(ring: ^Ring, user_data: u64, fd: linux.Fd, iovs: []linux.IO_Vec, off: u64) -> (sqe: ^linux.IO_Uring_SQE, ok: bool)
