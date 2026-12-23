use net;

// Import `net` to use these exported functions.
export namespace net {

  // Accepts the next connection from a socket. Blocks until a new connection is
  // available. Optionally accepts NOCLOEXEC and NONBLOCK flags. If flags are
  // supplied, the `io::file` returned will have the supplied flags set.
  export fn accept(sock: socket, flags: sockflag = 0) (socket | error);

  // Sends a message to a socket. See `newmsg` for details.
  export fn sendmsg(sock: socket, msg: *msghdr) (size | error);

  // Receives a message from a socket. See `newmsg` for details.
  export fn recvmsg(sock: socket, msg: *msghdr) (size | error);

  // Closes a `socket`. No further operations against this socket are permitted
  // after calling this function. Closing a socket can fail only under certain
  // conditions (for example, closing a socket twice, or an interrupted syscall).
  // However, the user should not attempt to close the file again on failure - at
  // best the user should print a diagnostic message and move on. See close(2) for
  // details.
  //
  // On DragonFly, this function is an alias for `io::close`.
  export fn close(sock: socket) (void | error);

  // Shuts down part of a full-duplex connection.
  export fn shutdown(sock: socket, how: shut) (void | error);

  // Joins an IPv4 multicast group. "group" must be a valid multicast address, and
  // "iface" is the local interface address which shall join the group, or
  // `net::ip::ANY_V4` to allow the system to choose a suitable default.
  //
  // See also `leave_multicast_v4`.
  export fn join_multicast_v4(sock: socket, group: ip::addr4, iface: ip::addr4) (void | error);

  // Joins an IPv6 multicast group. "group" must be a valid multicast address, and
  // "iface" is the local interface index which shall join the group, or 0 to
  // allow the system to choose a suitable default.
  //
  // See also `leave_multicast_v6`.
  export fn join_multicast_v6(sock: socket, group: ip::addr6, iface: uint) (void | error);

  // Leaves an IPv4 multicast group. "group" must be a valid multicast address,
  // and "iface" is the local interface address which shall join the group, or
  // `net::ip::ANY_V4` to allow the system to choose a suitable default.
  //
  // See also `join_multicast_v4`.
  export fn leave_multicast_v4(sock: socket, group: ip::addr4, iface: ip::addr4) (void | error);

  // Leaves an IPv6 multicast group. "group" must be a valid multicast address,
  // and "iface" is the local interface index which shall join the group, or 0 to
  // allow the system to choose a suitable default.
  //
  // See also `join_multicast_v6`.
  export fn leave_multicast_v6(sock: socket, group: ip::addr6, iface: uint) (void | error);

  // Converts an `error` into a human-readable string.
  export fn strerror(err: error) const str;

  // Creates a new message header for advanced socket usage, with configurable I/O
  // vectors, control messages, and other details, for use with `sendmsg` and
  // `recvmsg`. One can populate the message with vectors (buffers of data to
  // send or receive) via `addvector`, and populate control messages via
  // `addcontrol`. Control messages are domain-specific, see e.g.
  // `net::unix::addfiles` for a higher-level, protocol-aware interface to
  // control messages.
  //
  // The user must call `finish` when they are done using this message for
  // sending or receiving. The same message may be used for multiple operations
  // before calling `finish`. `reset` may be used to "reset" a `msghdr` to
  // an empty list of I/O vectors and control messages without freeing the
  // underlying memory, which may be useful if future messages are expected to
  // have similar characteristics.
  export fn newmsg() msghdr;

  // Frees resources associated with a `msghdr`.
  export fn finish(msg: *msghdr) void;

  // Resets a message header, clearing out any I/O vectors or control messages,
  // without freeing the underlying memory. This allows the user to configure new
  // vectors or control messages without a re-allocation, which improves
  // performance if the new configuration fits into the same amount of memory.
  export fn reset(msg: *msghdr) void;

  // Adds an I/O vector to the message.
  export fn addvector(msg: *msghdr, vec: []u8) (void | nomem);

  // Sets flags for this message.
  export fn setflags(msg: *msghdr, flags: int) void;

  // Get flags for this message.
  export fn getflags(msg: *msghdr) int;

  // Sets name for this message.
  export fn setname(msg: *msghdr, name: *opaque, length: size) void;

  // Adds a control message of the desired length to a `msghdr`, returning a
  // buffer in which the ancillary data may be written in a domain-specific
  // format.
  //
  // This is a low-level interface, and is not generally used by users. More
  // often, users will call functions like `net::unix::addfiles` or
  // `net::unix::allocfiles`, which provide a high-level interface to this
  // function for domain-specific use-cases.
  export fn addcontrol(msg: *msghdr, length: size, level: int, ctype: int) ([]u8 | nomem);

  // Returns an iterator over the control messages in a `msghdr`.
  // The iterator is valid until the message is modified or reused.
  export fn controls(msg: *msghdr) control_iter;

  // Returns the next control message in an iterator.
  export fn nextcontrol(iter: *control_iter) (control | done | controlerror);

  // Retrieves the first control message matching the given level and type with
  // at least length bytes of data. Use `controls` to iterate over all control
  // messages.
  //
  // This is a low-level interface, and is not generally used by users. More
  // often, users will call functions like `net::unix::addfiles` or
  // `net::unix::allocfiles`, which provide a high-level interface to this
  // function for domain-specific use-cases.
  export fn getcontrol(msg: *msghdr, length: size, level: int, ctype: int) ([]u8 | void | controlerror);

}
