const std = @import("std");

/// Access `std.os.linux.IoUring` after `const std = @import("std");`.
pub const IoUring = struct {

  /// A friendly way to setup an io_uring, with default linux.io_uring_params.
  /// `entries` must be a power of two between 1 and 32768, although the kernel will make the final
  /// call on how many entries the submission and completion queues will ultimately have,
  /// see https://github.com/torvalds/linux/blob/v5.8/fs/io_uring.c#L8027-L8050.
  /// Matches the interface of io_uring_queue_init() in liburing.
  pub fn init(entries: u16, flags: u32) !IoUring { unreachable; }

  /// A powerful way to setup an io_uring, if you want to tweak linux.io_uring_params such as submission
  /// queue thread cpu affinity or thread idle timeout (the kernel and our default is 1 second).
  /// `params` is passed by reference because the kernel needs to modify the parameters.
  /// Matches the interface of io_uring_queue_init_params() in liburing.
  pub fn init_params(entries: u16, p: *linux.io_uring_params) !IoUring { unreachable; }

  /// Call `std.os.linux.IoUring.deinit(self: *IoUring)`. The result type is `void`.
  pub fn deinit(self: *IoUring) void { unreachable; }

  /// Returns a pointer to a vacant SQE, or an error if the submission queue is full.
  /// We follow the implementation (and atomics) of liburing's `io_uring_get_sqe()` exactly.
  /// However, instead of a null we return an error to force safe handling.
  /// Any situation where the submission queue is full tends more towards a control flow error,
  /// and the null return in liburing is more a C idiom than anything else, for lack of a better
  /// alternative. In Zig, we have first-class error handling... so let's use it.
  /// Matches the implementation of io_uring_get_sqe() in liburing.
  pub fn get_sqe(self: *IoUring) !*linux.io_uring_sqe { unreachable; }

  /// Submits the SQEs acquired via get_sqe() to the kernel. You can call this once after you have
  /// called get_sqe() multiple times to setup multiple I/O requests.
  /// Returns the number of SQEs submitted, if not used alongside IORING_SETUP_SQPOLL.
  /// If the io_uring instance is uses IORING_SETUP_SQPOLL, the value returned on success is not
  /// guaranteed to match the amount of actually submitted sqes during this call. A value higher
  /// or lower, including 0, may be returned.
  /// Matches the implementation of io_uring_submit() in liburing.
  pub fn submit(self: *IoUring) !u32 { unreachable; }

  /// Like submit(), but allows waiting for events as well.
  /// Returns the number of SQEs submitted.
  /// Matches the implementation of io_uring_submit_and_wait() in liburing.
  pub fn submit_and_wait(self: *IoUring, wait_nr: u32) !u32 { unreachable; }

  /// Tell the kernel we have submitted SQEs and/or want to wait for CQEs.
  /// Returns the number of SQEs submitted.
  pub fn enter(self: *IoUring, to_submit: u32, min_complete: u32, flags: u32) !u32 { unreachable; }

  /// Sync internal state with kernel ring state on the SQ side.
  /// Returns the number of all pending events in the SQ ring, for the shared ring.
  /// This return value includes previously flushed SQEs, as per liburing.
  /// The rationale is to suggest that an io_uring_enter() call is needed rather than not.
  /// Matches the implementation of __io_uring_flush_sq() in liburing.
  pub fn flush_sq(self: *IoUring) u32 { unreachable; }

  /// Returns true if we are not using an SQ thread (thus nobody submits but us),
  /// or if IORING_SQ_NEED_WAKEUP is set and the SQ thread must be explicitly awakened.
  /// For the latter case, we set the SQ thread wakeup flag.
  /// Matches the implementation of sq_ring_needs_enter() in liburing.
  pub fn sq_ring_needs_enter(self: *IoUring, flags: *u32) bool { unreachable; }

  /// Returns the number of flushed and unflushed SQEs pending in the submission queue.
  /// In other words, this is the number of SQEs in the submission queue, i.e. its length.
  /// These are SQEs that the kernel is yet to consume.
  /// Matches the implementation of io_uring_sq_ready in liburing.
  pub fn sq_ready(self: *IoUring) u32 { unreachable; }

  /// Returns the number of CQEs in the completion queue, i.e. its length.
  /// These are CQEs that the application is yet to consume.
  /// Matches the implementation of io_uring_cq_ready in liburing.
  pub fn cq_ready(self: *IoUring) u32 { unreachable; }

  /// Copies as many CQEs as are ready, and that can fit into the destination `cqes` slice.
  /// If none are available, enters into the kernel to wait for at least `wait_nr` CQEs.
  /// Returns the number of CQEs copied, advancing the CQ ring.
  /// Provides all the wait/peek methods found in liburing, but with batching and a single method.
  /// The rationale for copying CQEs rather than copying pointers is that pointers are 8 bytes
  /// whereas CQEs are not much more at only 16 bytes, and this provides a safer faster interface.
  /// Safer, because you no longer need to call cqe_seen(), avoiding idempotency bugs.
  /// Faster, because we can now amortize the atomic store release to `cq.head` across the batch.
  /// See https://github.com/axboe/liburing/issues/103#issuecomment-686665007.
  /// Matches the implementation of io_uring_peek_batch_cqe() in liburing, but supports waiting.
  pub fn copy_cqes(self: *IoUring, cqes: []linux.io_uring_cqe, wait_nr: u32) !u32 { unreachable; }

  /// Returns a copy of an I/O completion, waiting for it if necessary, and advancing the CQ ring.
  /// A convenience method for `copy_cqes()` for when you don't need to batch or peek.
  pub fn copy_cqe(ring: *IoUring) !linux.io_uring_cqe { unreachable; }

  /// Matches the implementation of cq_ring_needs_flush() in liburing.
  pub fn cq_ring_needs_flush(self: *IoUring) bool { unreachable; }

  /// For advanced use cases only that implement custom completion queue methods.
  /// If you use copy_cqes() or copy_cqe() you must not call cqe_seen() or cq_advance().
  /// Must be called exactly once after a zero-copy CQE has been processed by your application.
  /// Not idempotent, calling more than once will result in other CQEs being lost.
  /// Matches the implementation of cqe_seen() in liburing.
  pub fn cqe_seen(self: *IoUring, cqe: *linux.io_uring_cqe) void { unreachable; }

  /// For advanced use cases only that implement custom completion queue methods.
  /// Matches the implementation of cq_advance() in liburing.
  pub fn cq_advance(self: *IoUring, count: u32) void { unreachable; }

  /// Queues (but does not submit) an SQE to perform an `fsync(2)`.
  /// Returns a pointer to the SQE so that you can further modify the SQE for advanced use cases.
  /// For example, for `fdatasync()` you can set `IORING_FSYNC_DATASYNC` in the SQE's `rw_flags`.
  /// N.B. While SQEs are initiated in the order in which they appear in the submission queue,
  /// operations execute in parallel and completions are unordered. Therefore, an application that
  /// submits a write followed by an fsync in the submission queue cannot expect the fsync to
  /// apply to the write, since the fsync may complete before the write is issued to the disk.
  /// You should preferably use `link_with_next_sqe()` on a write's SQE to link it with an fsync,
  /// or else insert a full write barrier using `drain_previous_sqes()` when queueing an fsync.
  pub fn fsync(self: *IoUring, user_data: u64, fd: linux.fd_t, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform a no-op.
  /// Returns a pointer to the SQE so that you can further modify the SQE for advanced use cases.
  /// A no-op is more useful than may appear at first glance.
  /// For example, you could call `drain_previous_sqes()` on the returned SQE, to use the no-op to
  /// know when the ring is idle before acting on a kill signal.
  pub fn nop(self: *IoUring, user_data: u64) !*linux.io_uring_sqe { unreachable; }

  /// Used to select how the read should be handled.
  pub const ReadBuffer = union {

    /// io_uring will read directly into this buffer
    buffer,

    /// io_uring will read directly into these buffers using readv.
    iovecs,
  };

  /// Queues (but does not submit) an SQE to perform a `read(2)` or `preadv(2)` depending on the buffer type.
  /// * Reading into a `ReadBuffer.buffer` uses `read(2)`
  /// * Reading into a `ReadBuffer.iovecs` uses `preadv(2)`
  ///   If you want to do a `preadv2(2)` then set `rw_flags` on the returned SQE. See https://man7.org/linux/man-pages/man2/preadv2.2.html
  ///
  /// Returns a pointer to the SQE.
  pub fn read(self: *IoUring, user_data: u64, fd: linux.fd_t, buffer: ReadBuffer, offset: u64) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform a `write(2)`.
  /// Returns a pointer to the SQE.
  pub fn write(self: *IoUring, user_data: u64, fd: linux.fd_t, buffer: []const u8, offset: u64) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform a `splice(2)`
  /// Either `fd_in` or `fd_out` must be a pipe.
  /// If `fd_in` refers to a pipe, `off_in` is ignored and must be set to std.math.maxInt(u64).
  /// If `fd_in` does not refer to a pipe and `off_in` is maxInt(u64), then `len` are read
  /// from `fd_in` starting from the file offset, which is incremented by the number of bytes read.
  /// If `fd_in` does not refer to a pipe and `off_in` is not maxInt(u64), then the starting offset of `fd_in` will be `off_in`.
  /// This splice operation can be used to implement sendfile by splicing to an intermediate pipe first,
  /// then splice to the final destination. In fact, the implementation of sendfile in kernel uses splice internally.
  ///
  /// NOTE that even if fd_in or fd_out refers to a pipe, the splice operation can still fail with EINVAL if one of the
  /// fd doesn't explicitly support splice peration, e.g. reading from terminal is unsupported from kernel 5.7 to 5.11.
  /// See https://github.com/axboe/liburing/issues/291
  ///
  /// Returns a pointer to the SQE so that you can further modify the SQE for advanced use cases.
  pub fn splice(self: *IoUring, user_data: u64, fd_in: linux.fd_t, off_in: u64, fd_out: linux.fd_t, off_out: u64, len: usize) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform a IORING_OP_READ_FIXED.
  /// The `buffer` provided must be registered with the kernel by calling `register_buffers` first.
  /// The `buffer_index` must be the same as its index in the array provided to `register_buffers`.
  ///
  /// Returns a pointer to the SQE so that you can further modify the SQE for advanced use cases.
  pub fn read_fixed(self: *IoUring, user_data: u64, fd: linux.fd_t, buffer: *posix.iovec, offset: u64, buffer_index: u16) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform a `pwritev()`.
  /// Returns a pointer to the SQE so that you can further modify the SQE for advanced use cases.
  /// For example, if you want to do a `pwritev2()` then set `rw_flags` on the returned SQE.
  /// See https://linux.die.net/man/2/pwritev.
  pub fn writev(self: *IoUring, user_data: u64, fd: linux.fd_t, iovecs: []const posix.iovec_const, offset: u64) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform a IORING_OP_WRITE_FIXED.
  /// The `buffer` provided must be registered with the kernel by calling `register_buffers` first.
  /// The `buffer_index` must be the same as its index in the array provided to `register_buffers`.
  ///
  /// Returns a pointer to the SQE so that you can further modify the SQE for advanced use cases.
  pub fn write_fixed(self: *IoUring, user_data: u64, fd: linux.fd_t, buffer: *posix.iovec, offset: u64, buffer_index: u16) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform an `accept4(2)` on a socket.
  /// Returns a pointer to the SQE.
  /// Available since 5.5
  pub fn accept(self: *IoUring, user_data: u64, fd: linux.fd_t, addr: ?*posix.sockaddr, addrlen: ?*posix.socklen_t, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues an multishot accept on a socket.
  ///
  /// Multishot variant allows an application to issue a single accept request,
  /// which will repeatedly trigger a CQE when a connection request comes in.
  /// While IORING_CQE_F_MORE flag is set in CQE flags accept will generate
  /// further CQEs.
  ///
  /// Available since 5.19
  pub fn accept_multishot(self: *IoUring, user_data: u64, fd: linux.fd_t, addr: ?*posix.sockaddr, addrlen: ?*posix.socklen_t, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues an accept using direct (registered) file descriptors.
  ///
  /// To use an accept direct variant, the application must first have registered
  /// a file table (with register_files). An unused table index will be
  /// dynamically chosen and returned in the CQE res field.
  ///
  /// After creation, they can be used by setting IOSQE_FIXED_FILE in the SQE
  /// flags member, and setting the SQE fd field to the direct descriptor value
  /// rather than the regular file descriptor.
  ///
  /// Available since 5.19
  pub fn accept_direct(self: *IoUring, user_data: u64, fd: linux.fd_t, addr: ?*posix.sockaddr, addrlen: ?*posix.socklen_t, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues an multishot accept using direct (registered) file descriptors.
  /// Available since 5.19
  pub fn accept_multishot_direct(self: *IoUring, user_data: u64, fd: linux.fd_t, addr: ?*posix.sockaddr, addrlen: ?*posix.socklen_t, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queue (but does not submit) an SQE to perform a `connect(2)` on a socket.
  /// Returns a pointer to the SQE.
  pub fn connect(self: *IoUring, user_data: u64, fd: linux.fd_t, addr: *const posix.sockaddr, addrlen: posix.socklen_t) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform a `epoll_ctl(2)`.
  /// Returns a pointer to the SQE.
  pub fn epoll_ctl(self: *IoUring, user_data: u64, epfd: linux.fd_t, fd: linux.fd_t, op: u32, ev: ?*linux.epoll_event) !*linux.io_uring_sqe { unreachable; }

  /// Used to select how the recv call should be handled.
  pub const RecvBuffer = union {

    /// io_uring will recv directly into this buffer
    buffer,
  };

  /// Queues (but does not submit) an SQE to perform a `recv(2)`.
  /// Returns a pointer to the SQE.
  /// Available since 5.6
  pub fn recv(self: *IoUring, user_data: u64, fd: linux.fd_t, buffer: RecvBuffer, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform a `send(2)`.
  /// Returns a pointer to the SQE.
  /// Available since 5.6
  pub fn send(self: *IoUring, user_data: u64, fd: linux.fd_t, buffer: []const u8, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform an async zerocopy `send(2)`.
  ///
  /// This operation will most likely produce two CQEs. The flags field of the
  /// first cqe may likely contain IORING_CQE_F_MORE, which means that there will
  /// be a second cqe with the user_data field set to the same value. The user
  /// must not modify the data buffer until the notification is posted. The first
  /// cqe follows the usual rules and so its res field will contain the number of
  /// bytes sent or a negative error code. The notification's res field will be
  /// set to zero and the flags field will contain IORING_CQE_F_NOTIF. The two
  /// step model is needed because the kernel may hold on to buffers for a long
  /// time, e.g. waiting for a TCP ACK. Notifications responsible for controlling
  /// the lifetime of the buffers. Even errored requests may generate a
  /// notification.
  ///
  /// Available since 6.0
  pub fn send_zc(self: *IoUring, user_data: u64, fd: linux.fd_t, buffer: []const u8, send_flags: u32, zc_flags: u16) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform an async zerocopy `send(2)`.
  /// Returns a pointer to the SQE.
  /// Available since 6.0
  pub fn send_zc_fixed(self: *IoUring, user_data: u64, fd: linux.fd_t, buffer: []const u8, send_flags: u32, zc_flags: u16, buf_index: u16) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform a `recvmsg(2)`.
  /// Returns a pointer to the SQE.
  /// Available since 5.3
  pub fn recvmsg(self: *IoUring, user_data: u64, fd: linux.fd_t, msg: *linux.msghdr, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform a `sendmsg(2)`.
  /// Returns a pointer to the SQE.
  /// Available since 5.3
  pub fn sendmsg(self: *IoUring, user_data: u64, fd: linux.fd_t, msg: *const linux.msghdr_const, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform an async zerocopy `sendmsg(2)`.
  /// Returns a pointer to the SQE.
  /// Available since 6.1
  pub fn sendmsg_zc(self: *IoUring, user_data: u64, fd: linux.fd_t, msg: *const linux.msghdr_const, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform an `openat(2)`.
  /// Returns a pointer to the SQE.
  /// Available since 5.6.
  pub fn openat(self: *IoUring, user_data: u64, fd: linux.fd_t, path: [*:0]const u8, flags: linux.O, mode: posix.mode_t) !*linux.io_uring_sqe { unreachable; }

  /// Queues an openat using direct (registered) file descriptors.
  ///
  /// To use an accept direct variant, the application must first have registered
  /// a file table (with register_files). An unused table index will be
  /// dynamically chosen and returned in the CQE res field.
  ///
  /// After creation, they can be used by setting IOSQE_FIXED_FILE in the SQE
  /// flags member, and setting the SQE fd field to the direct descriptor value
  /// rather than the regular file descriptor.
  ///
  /// Available since 5.15
  pub fn openat_direct(self: *IoUring, user_data: u64, fd: linux.fd_t, path: [*:0]const u8, flags: linux.O, mode: posix.mode_t, file_index: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform a `close(2)`.
  /// Returns a pointer to the SQE.
  /// Available since 5.6.
  pub fn close(self: *IoUring, user_data: u64, fd: linux.fd_t) !*linux.io_uring_sqe { unreachable; }

  /// Queues close of registered file descriptor.
  /// Available since 5.15
  pub fn close_direct(self: *IoUring, user_data: u64, file_index: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to register a timeout operation.
  /// Returns a pointer to the SQE.
  ///
  /// The timeout will complete when either the timeout expires, or after the specified number of
  /// events complete (if `count` is greater than `0`).
  ///
  /// `flags` may be `0` for a relative timeout, or `IORING_TIMEOUT_ABS` for an absolute timeout.
  ///
  /// The completion event result will be `-ETIME` if the timeout completed through expiration,
  /// `0` if the timeout completed after the specified number of events, or `-ECANCELED` if the
  /// timeout was removed before it expired.
  ///
  /// io_uring timeouts use the `CLOCK.MONOTONIC` clock source.
  pub fn timeout(self: *IoUring, user_data: u64, ts: *const linux.kernel_timespec, count: u32, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to remove an existing timeout operation.
  /// Returns a pointer to the SQE.
  ///
  /// The timeout is identified by its `user_data`.
  ///
  /// The completion event result will be `0` if the timeout was found and canceled successfully,
  /// `-EBUSY` if the timeout was found but expiration was already in progress, or
  /// `-ENOENT` if the timeout was not found.
  pub fn timeout_remove(self: *IoUring, user_data: u64, timeout_user_data: u64, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to add a link timeout operation.
  /// Returns a pointer to the SQE.
  ///
  /// You need to set linux.IOSQE_IO_LINK to flags of the target operation
  /// and then call this method right after the target operation.
  /// See https://lwn.net/Articles/803932/ for detail.
  ///
  /// If the dependent request finishes before the linked timeout, the timeout
  /// is canceled. If the timeout finishes before the dependent request, the
  /// dependent request will be canceled.
  ///
  /// The completion event result of the link_timeout will be
  /// `-ETIME` if the timeout finishes before the dependent request
  /// (in this case, the completion event result of the dependent request will
  /// be `-ECANCELED`), or
  /// `-EALREADY` if the dependent request finishes before the linked timeout.
  pub fn link_timeout(self: *IoUring, user_data: u64, ts: *const linux.kernel_timespec, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform a `poll(2)`.
  /// Returns a pointer to the SQE.
  pub fn poll_add(self: *IoUring, user_data: u64, fd: linux.fd_t, poll_mask: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to remove an existing poll operation.
  /// Returns a pointer to the SQE.
  pub fn poll_remove(self: *IoUring, user_data: u64, target_user_data: u64) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to update the user data of an existing poll
  /// operation. Returns a pointer to the SQE.
  pub fn poll_update(self: *IoUring, user_data: u64, old_user_data: u64, new_user_data: u64, poll_mask: u32, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform an `fallocate(2)`.
  /// Returns a pointer to the SQE.
  pub fn fallocate(self: *IoUring, user_data: u64, fd: linux.fd_t, mode: i32, offset: u64, len: u64) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform an `statx(2)`.
  /// Returns a pointer to the SQE.
  pub fn statx(self: *IoUring, user_data: u64, fd: linux.fd_t, path: [:0]const u8, flags: u32, mask: linux.STATX, buf: *linux.Statx) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to remove an existing operation.
  /// Returns a pointer to the SQE.
  ///
  /// The operation is identified by its `user_data`.
  ///
  /// The completion event result will be `0` if the operation was found and canceled successfully,
  /// `-EALREADY` if the operation was found but was already in progress, or
  /// `-ENOENT` if the operation was not found.
  pub fn cancel(self: *IoUring, user_data: u64, cancel_user_data: u64, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform a `shutdown(2)`.
  /// Returns a pointer to the SQE.
  ///
  /// The operation is identified by its `user_data`.
  pub fn shutdown(self: *IoUring, user_data: u64, sockfd: posix.socket_t, how: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform a `renameat2(2)`.
  /// Returns a pointer to the SQE.
  pub fn renameat(self: *IoUring, user_data: u64, old_dir_fd: linux.fd_t, old_path: [*:0]const u8, new_dir_fd: linux.fd_t, new_path: [*:0]const u8, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform a `unlinkat(2)`.
  /// Returns a pointer to the SQE.
  pub fn unlinkat(self: *IoUring, user_data: u64, dir_fd: linux.fd_t, path: [*:0]const u8, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform a `mkdirat(2)`.
  /// Returns a pointer to the SQE.
  pub fn mkdirat(self: *IoUring, user_data: u64, dir_fd: linux.fd_t, path: [*:0]const u8, mode: posix.mode_t) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform a `symlinkat(2)`.
  /// Returns a pointer to the SQE.
  pub fn symlinkat(self: *IoUring, user_data: u64, target: [*:0]const u8, new_dir_fd: linux.fd_t, link_path: [*:0]const u8) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform a `linkat(2)`.
  /// Returns a pointer to the SQE.
  pub fn linkat(self: *IoUring, user_data: u64, old_dir_fd: linux.fd_t, old_path: [*:0]const u8, new_dir_fd: linux.fd_t, new_path: [*:0]const u8, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to provide a group of buffers used for commands that read/receive data.
  /// Returns a pointer to the SQE.
  ///
  /// Provided buffers can be used in `read`, `recv` or `recvmsg` commands via .buffer_selection.
  ///
  /// The kernel expects a contiguous block of memory of size (buffers_count * buffer_size).
  pub fn provide_buffers(self: *IoUring, user_data: u64, buffers: [*]u8, buffer_size: usize, buffers_count: usize, group_id: usize, buffer_id: usize) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to remove a group of provided buffers.
  /// Returns a pointer to the SQE.
  pub fn remove_buffers(self: *IoUring, user_data: u64, buffers_count: usize, group_id: usize) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform a `waitid(2)`.
  /// Returns a pointer to the SQE.
  pub fn waitid(self: *IoUring, user_data: u64, id_type: linux.P, id: i32, infop: *linux.siginfo_t, options: u32, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Registers an array of file descriptors.
  /// Every time a file descriptor is put in an SQE and submitted to the kernel, the kernel must
  /// retrieve a reference to the file, and once I/O has completed the file reference must be
  /// dropped. The atomic nature of this file reference can be a slowdown for high IOPS workloads.
  /// This slowdown can be avoided by pre-registering file descriptors.
  /// To refer to a registered file descriptor, IOSQE_FIXED_FILE must be set in the SQE's flags,
  /// and the SQE's fd must be set to the index of the file descriptor in the registered array.
  /// Registering file descriptors will wait for the ring to idle.
  /// Files are automatically unregistered by the kernel when the ring is torn down.
  /// An application need unregister only if it wants to register a new array of file descriptors.
  pub fn register_files(self: *IoUring, fds: []const linux.fd_t) !void { unreachable; }

  /// Updates registered file descriptors.
  ///
  /// Updates are applied starting at the provided offset in the original file descriptors slice.
  /// There are three kind of updates:
  /// * turning a sparse entry (where the fd is -1) into a real one
  /// * removing an existing entry (set the fd to -1)
  /// * replacing an existing entry with a new fd
  /// Adding new file descriptors must be done with `register_files`.
  pub fn register_files_update(self: *IoUring, offset: u32, fds: []const linux.fd_t) !void { unreachable; }

  /// Registers an empty (-1) file table of `nr_files` number of file descriptors.
  pub fn register_files_sparse(self: *IoUring, nr_files: u32) !void { unreachable; }

  /// Call `std.os.linux.IoUring.register_file_alloc_range(self: *IoUring, offset: u32, len: u32)`. The result type is `!void`.
  pub fn register_file_alloc_range(self: *IoUring, offset: u32, len: u32) !void { unreachable; }

  /// Registers the file descriptor for an eventfd that will be notified of completion events on
  ///  an io_uring instance.
  /// Only a single a eventfd can be registered at any given point in time.
  pub fn register_eventfd(self: *IoUring, fd: linux.fd_t) !void { unreachable; }

  /// Registers the file descriptor for an eventfd that will be notified of completion events on
  /// an io_uring instance. Notifications are only posted for events that complete in an async manner.
  /// This means that events that complete inline while being submitted do not trigger a notification event.
  /// Only a single eventfd can be registered at any given point in time.
  pub fn register_eventfd_async(self: *IoUring, fd: linux.fd_t) !void { unreachable; }

  /// Unregister the registered eventfd file descriptor.
  pub fn unregister_eventfd(self: *IoUring) !void { unreachable; }

  /// Call `std.os.linux.IoUring.register_napi(self: *IoUring, napi: *linux.io_uring_napi)`. The result type is `!void`.
  pub fn register_napi(self: *IoUring, napi: *linux.io_uring_napi) !void { unreachable; }

  /// Call `std.os.linux.IoUring.unregister_napi(self: *IoUring, napi: *linux.io_uring_napi)`. The result type is `!void`.
  pub fn unregister_napi(self: *IoUring, napi: *linux.io_uring_napi) !void { unreachable; }

  /// Registers an array of buffers for use with `read_fixed` and `write_fixed`.
  pub fn register_buffers(self: *IoUring, buffers: []const posix.iovec) !void { unreachable; }

  /// Unregister the registered buffers.
  pub fn unregister_buffers(self: *IoUring) !void { unreachable; }

  /// Returns a io_uring_probe which is used to probe the capabilities of the
  /// io_uring subsystem of the running kernel. The io_uring_probe contains the
  /// list of supported operations.
  pub fn get_probe(self: *IoUring) !linux.io_uring_probe { unreachable; }

  /// Unregisters all registered file descriptors previously associated with the ring.
  pub fn unregister_files(self: *IoUring) !void { unreachable; }

  /// Prepares a socket creation request.
  /// New socket fd will be returned in completion result.
  /// Available since 5.19
  pub fn socket(self: *IoUring, user_data: u64, domain: u32, socket_type: u32, protocol: u32, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Prepares a socket creation request for registered file at index `file_index`.
  /// Available since 5.19
  pub fn socket_direct(self: *IoUring, user_data: u64, domain: u32, socket_type: u32, protocol: u32, flags: u32, file_index: u32) !*linux.io_uring_sqe { unreachable; }

  /// Prepares a socket creation request for registered file, index chosen by kernel (file index alloc).
  /// File index will be returned in CQE res field.
  /// Available since 5.19
  pub fn socket_direct_alloc(self: *IoUring, user_data: u64, domain: u32, socket_type: u32, protocol: u32, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform an `bind(2)` on a socket.
  /// Returns a pointer to the SQE.
  /// Available since 6.11
  pub fn bind(self: *IoUring, user_data: u64, fd: linux.fd_t, addr: *const posix.sockaddr, addrlen: posix.socklen_t, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Queues (but does not submit) an SQE to perform an `listen(2)` on a socket.
  /// Returns a pointer to the SQE.
  /// Available since 6.11
  pub fn listen(self: *IoUring, user_data: u64, fd: linux.fd_t, backlog: usize, flags: u32) !*linux.io_uring_sqe { unreachable; }

  /// Prepares an cmd request for a socket.
  /// See: https://man7.org/linux/man-pages/man3/io_uring_prep_cmd.3.html
  /// Available since 6.7.
  pub fn cmd_sock(self: *IoUring, user_data: u64, cmd_op: linux.IO_URING_SOCKET_OP, fd: linux.fd_t, level: u32, optname: u32, optval: u64, optlen: u32) !*linux.io_uring_sqe { unreachable; }

  /// Prepares set socket option for the optname argument, at the protocol
  /// level specified by the level argument.
  /// Available since 6.7.n
  pub fn setsockopt(self: *IoUring, user_data: u64, fd: linux.fd_t, level: u32, optname: u32, opt: []const u8) !*linux.io_uring_sqe { unreachable; }

  /// Prepares get socket option to retrieve the value for the option specified by
  /// the option_name argument for the socket specified by the fd argument.
  /// Available since 6.7.
  pub fn getsockopt(self: *IoUring, user_data: u64, fd: linux.fd_t, level: u32, optname: u32, opt: []u8) !*linux.io_uring_sqe { unreachable; }

  /// The `std.os.linux.IoUring.SubmissionQueue` struct in `std.os.linux.IoUring`.
  pub const SubmissionQueue = struct {

    /// Field of `std.os.linux.IoUring.SubmissionQueue` with type `*u32`.
    head: *u32,

    /// Field of `std.os.linux.IoUring.SubmissionQueue` with type `*u32`.
    tail: *u32,

    /// Field of `std.os.linux.IoUring.SubmissionQueue` with type `u32`.
    mask: u32,

    /// Field of `std.os.linux.IoUring.SubmissionQueue` with type `*u32`.
    flags: *u32,

    /// Field of `std.os.linux.IoUring.SubmissionQueue` with type `*u32`.
    dropped: *u32,

    /// Field of `std.os.linux.IoUring.SubmissionQueue` with type `[]u32`.
    array: []u32,

    /// Field of `std.os.linux.IoUring.SubmissionQueue` with type `[]linux.io_uring_sqe`.
    sqes: []linux.io_uring_sqe,

    /// Field of `std.os.linux.IoUring.SubmissionQueue` with type `[]align(page_size_min) u8`.
    mmap: []align(page_size_min) u8,

    /// Field of `std.os.linux.IoUring.SubmissionQueue` with type `[]align(page_size_min) u8`.
    mmap_sqes: []align(page_size_min) u8,

    /// Field of `std.os.linux.IoUring.SubmissionQueue` with type `u32`. Defaults to `0`.
    sqe_head: u32,

    /// Field of `std.os.linux.IoUring.SubmissionQueue` with type `u32`. Defaults to `0`.
    sqe_tail: u32,

    /// Call `std.os.linux.IoUring.SubmissionQueue.init(fd: linux.fd_t, p: linux.io_uring_params)`. The result type is `!SubmissionQueue`.
    pub fn init(fd: linux.fd_t, p: linux.io_uring_params) !SubmissionQueue { unreachable; }

    /// Call `std.os.linux.IoUring.SubmissionQueue.deinit(self: *SubmissionQueue)`. The result type is `void`.
    pub fn deinit(self: *SubmissionQueue) void { unreachable; }
  };

  /// The `std.os.linux.IoUring.CompletionQueue` struct in `std.os.linux.IoUring`.
  pub const CompletionQueue = struct {

    /// Field of `std.os.linux.IoUring.CompletionQueue` with type `*u32`.
    head: *u32,

    /// Field of `std.os.linux.IoUring.CompletionQueue` with type `*u32`.
    tail: *u32,

    /// Field of `std.os.linux.IoUring.CompletionQueue` with type `u32`.
    mask: u32,

    /// Field of `std.os.linux.IoUring.CompletionQueue` with type `*u32`.
    overflow: *u32,

    /// Field of `std.os.linux.IoUring.CompletionQueue` with type `[]linux.io_uring_cqe`.
    cqes: []linux.io_uring_cqe,

    /// Call `std.os.linux.IoUring.CompletionQueue.init(fd: linux.fd_t, p: linux.io_uring_params, sq: SubmissionQueue)`. The result type is `!CompletionQueue`.
    pub fn init(fd: linux.fd_t, p: linux.io_uring_params, sq: SubmissionQueue) !CompletionQueue { unreachable; }

    /// Call `std.os.linux.IoUring.CompletionQueue.deinit(self: *CompletionQueue)`. The result type is `void`.
    pub fn deinit(self: *CompletionQueue) void { unreachable; }
  };

  /// Group of application provided buffers. Uses newer type, called ring mapped
  /// buffers, supported since kernel 5.19. Buffers are identified by a buffer
  /// group ID, and within that group, a buffer ID. IO_Uring can have multiple
  /// buffer groups, each with unique group ID.
  ///
  /// In `init` application provides contiguous block of memory `buffers` for
  /// `buffers_count` buffers of size `buffers_size`. Application can then submit
  /// `recv` operation without providing buffer upfront. Once the operation is
  /// ready to receive data, a buffer is picked automatically and the resulting
  /// CQE will contain the buffer ID in `cqe.buffer_id()`. Use `get` method to get
  /// buffer for buffer ID identified by CQE. Once the application has processed
  /// the buffer, it may hand ownership back to the kernel, by calling `put`
  /// allowing the cycle to repeat.
  ///
  /// Depending on the rate of arrival of data, it is possible that a given buffer
  /// group will run out of buffers before those in CQEs can be put back to the
  /// kernel. If this happens, a `cqe.err()` will have ENOBUFS as the error value.
  pub const BufferGroup = struct {

    /// Parent ring for which this group is registered.
    ring: *IoUring,

    /// Pointer to the memory shared by the kernel.
    /// `buffers_count` of `io_uring_buf` structures are shared by the kernel.
    /// First `io_uring_buf` is overlaid by `io_uring_buf_ring` struct.
    br: *align(page_size_min) linux.io_uring_buf_ring,

    /// Contiguous block of memory of size (buffers_count * buffer_size).
    buffers: []u8,

    /// Size of each buffer in buffers.
    buffer_size: u32,

    /// Number of buffers in `buffers`, number of `io_uring_buf structures` in br.
    buffers_count: u16,

    /// Head of unconsumed part of each buffer, if incremental consumption is enabled
    heads: []u32,

    /// ID of this group, must be unique in ring.
    group_id: u16,

    /// Call `std.os.linux.IoUring.BufferGroup.init(ring: *IoUring, allocator: Allocator, group_id: u16, buffer_size: u32, buffers_count: u16)`. The result type is `!BufferGroup`.
    pub fn init(ring: *IoUring, allocator: Allocator, group_id: u16, buffer_size: u32, buffers_count: u16) !BufferGroup { unreachable; }

    /// Call `std.os.linux.IoUring.BufferGroup.deinit(self: *BufferGroup, allocator: Allocator)`. The result type is `void`.
    pub fn deinit(self: *BufferGroup, allocator: Allocator) void { unreachable; }

    /// Call `std.os.linux.IoUring.BufferGroup.recv(self: *BufferGroup, user_data: u64, fd: linux.fd_t, flags: u32)`. The result type is `!*linux.io_uring_sqe`.
    pub fn recv(self: *BufferGroup, user_data: u64, fd: linux.fd_t, flags: u32) !*linux.io_uring_sqe { unreachable; }

    /// Call `std.os.linux.IoUring.BufferGroup.recv_multishot(self: *BufferGroup, user_data: u64, fd: linux.fd_t, flags: u32)`. The result type is `!*linux.io_uring_sqe`.
    pub fn recv_multishot(self: *BufferGroup, user_data: u64, fd: linux.fd_t, flags: u32) !*linux.io_uring_sqe { unreachable; }

    /// Call `std.os.linux.IoUring.BufferGroup.get_by_id(self: *BufferGroup, buffer_id: u16)`. The result type is `[]u8`.
    pub fn get_by_id(self: *BufferGroup, buffer_id: u16) []u8 { unreachable; }

    /// Call `std.os.linux.IoUring.BufferGroup.get(self: *BufferGroup, cqe: linux.io_uring_cqe)`. The result type is `![]u8`.
    pub fn get(self: *BufferGroup, cqe: linux.io_uring_cqe) ![]u8 { unreachable; }

    /// Call `std.os.linux.IoUring.BufferGroup.put(self: *BufferGroup, cqe: linux.io_uring_cqe)`. The result type is `!void`.
    pub fn put(self: *BufferGroup, cqe: linux.io_uring_cqe) !void { unreachable; }
  };

  /// Registers a shared buffer ring to be used with provided buffers.
  /// `entries` number of `io_uring_buf` structures is mem mapped and shared by kernel.
  /// `fd` is IO_Uring.fd for which the provided buffer ring is being registered.
  /// `entries` is the number of entries requested in the buffer ring, must be power of 2.
  /// `group_id` is the chosen buffer group ID, unique in IO_Uring.
  pub fn setup_buf_ring(fd: linux.fd_t, entries: u16, group_id: u16, flags: linux.io_uring_buf_reg.Flags) !*align(page_size_min) linux.io_uring_buf_ring { unreachable; }

  /// Call `std.os.linux.IoUring.free_buf_ring(fd: linux.fd_t, br: *align(page_size_min) linux.io_uring_buf_ring, entries: u32, group_id: u16)`. The result type is `void`.
  pub fn free_buf_ring(fd: linux.fd_t, br: *align(page_size_min) linux.io_uring_buf_ring, entries: u32, group_id: u16) void { unreachable; }

  /// Initialises `br` so that it is ready to be used.
  pub fn buf_ring_init(br: *linux.io_uring_buf_ring) void { unreachable; }

  /// Calculates the appropriate size mask for a buffer ring.
  /// `entries` is the ring entries as specified in io_uring_register_buf_ring.
  pub fn buf_ring_mask(entries: u16) u16 { unreachable; }

  /// Assigns `buffer` with the `br` buffer ring.
  /// `buffer_id` is identifier which will be returned in the CQE.
  /// `buffer_offset` is the offset to insert at from the current tail.
  /// If just one buffer is provided before the ring tail is committed with advance then offset should be 0.
  /// If buffers are provided in a loop before being committed, the offset must be incremented by one for each buffer added.
  pub fn buf_ring_add(br: *linux.io_uring_buf_ring, buffer: []u8, buffer_id: u16, mask: u16, buffer_offset: u16) void { unreachable; }

  /// Make `count` new buffers visible to the kernel. Called after
  /// `io_uring_buf_ring_add` has been called `count` times to fill in new buffers.
  pub fn buf_ring_advance(br: *linux.io_uring_buf_ring, count: u16) void { unreachable; }
};
