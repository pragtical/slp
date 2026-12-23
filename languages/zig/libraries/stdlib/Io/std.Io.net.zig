const std = @import("std");

/// Access `std.Io.net` after `const std = @import("std");`.
pub const net = struct {

  /// Source of truth: Internet Assigned Numbers Authority (IANA)
  pub const Protocol = enum {

    /// Use `.hopopts` when a `std.Io.net.Protocol` value is expected.
    hopopts,

    /// Use `.icmp` when a `std.Io.net.Protocol` value is expected.
    icmp,

    /// Use `.igmp` when a `std.Io.net.Protocol` value is expected.
    igmp,

    /// Use `.ipip` when a `std.Io.net.Protocol` value is expected.
    ipip,

    /// Use `.tcp` when a `std.Io.net.Protocol` value is expected.
    tcp,

    /// Use `.egp` when a `std.Io.net.Protocol` value is expected.
    egp,

    /// Use `.pup` when a `std.Io.net.Protocol` value is expected.
    pup,

    /// Use `.udp` when a `std.Io.net.Protocol` value is expected.
    udp,

    /// Use `.idp` when a `std.Io.net.Protocol` value is expected.
    idp,

    /// Use `.tp` when a `std.Io.net.Protocol` value is expected.
    tp,

    /// Use `.dccp` when a `std.Io.net.Protocol` value is expected.
    dccp,

    /// Use `.ipv6` when a `std.Io.net.Protocol` value is expected.
    ipv6,

    /// Use `.routing` when a `std.Io.net.Protocol` value is expected.
    routing,

    /// Use `.fragment` when a `std.Io.net.Protocol` value is expected.
    fragment,

    /// Use `.rsvp` when a `std.Io.net.Protocol` value is expected.
    rsvp,

    /// Use `.gre` when a `std.Io.net.Protocol` value is expected.
    gre,

    /// Use `.esp` when a `std.Io.net.Protocol` value is expected.
    esp,

    /// Use `.ah` when a `std.Io.net.Protocol` value is expected.
    ah,

    /// Use `.icmpv6` when a `std.Io.net.Protocol` value is expected.
    icmpv6,

    /// Use `.none` when a `std.Io.net.Protocol` value is expected.
    none,

    /// Use `.dstopts` when a `std.Io.net.Protocol` value is expected.
    dstopts,

    /// Use `.mtp` when a `std.Io.net.Protocol` value is expected.
    mtp,

    /// Use `.beetph` when a `std.Io.net.Protocol` value is expected.
    beetph,

    /// Use `.encap` when a `std.Io.net.Protocol` value is expected.
    encap,

    /// Use `.pim` when a `std.Io.net.Protocol` value is expected.
    pim,

    /// Use `.comp` when a `std.Io.net.Protocol` value is expected.
    comp,

    /// Use `.sctp` when a `std.Io.net.Protocol` value is expected.
    sctp,

    /// Use `.mh` when a `std.Io.net.Protocol` value is expected.
    mh,

    /// Use `.udplite` when a `std.Io.net.Protocol` value is expected.
    udplite,

    /// Use `.mpls` when a `std.Io.net.Protocol` value is expected.
    mpls,

    /// Use `.ethernet` when a `std.Io.net.Protocol` value is expected.
    ethernet,

    /// Use `.raw` when a `std.Io.net.Protocol` value is expected.
    raw,

    /// Use `.mptcp` when a `std.Io.net.Protocol` value is expected.
    mptcp,
  };

  /// Windows 10 added support for unix sockets in build 17063, redstone 4 is the
  /// first release to support them.
  pub const has_unix_sockets = undefined;

  /// Use `std.Io.net.default_kernel_backlog` from `std.Io.net`. Defined as `128`.
  pub const default_kernel_backlog = 128;

  /// The `std.Io.net.IpAddress` union in `std.Io.net`.
  pub const IpAddress = union {

    /// Use `.ip4` when a `std.Io.net.IpAddress` value is expected.
    ip4,

    /// Use `.ip6` when a `std.Io.net.IpAddress` value is expected.
    ip6,

    /// Use `std.Io.net.IpAddress.Family` from `std.Io.net.IpAddress`. Defined as `@typeInfo(IpAddress).@"union".tag_type.?`.
    pub const Family = @typeInfo(IpAddress).@"union".tag_type.?;

    /// Use `std.Io.net.IpAddress.ParseLiteralError` from `std.Io.net.IpAddress`. Defined as `error{ InvalidAddress, InvalidPort }`.
    pub const ParseLiteralError = error{ InvalidAddress, InvalidPort };

    /// Parse an IP address which may include a port.
    ///
    /// For IPv4, this is written `address:port`.
    ///
    /// For IPv6, RFC 3986 defines this as an "IP literal", and the port is
    /// differentiated from the address by surrounding the address part in
    /// brackets "[addr]:port". Even if the port is not given, the brackets are
    /// mandatory.
    pub fn parseLiteral(text: []const u8) ParseLiteralError!IpAddress { unreachable; }

    /// Parse the given IP address string into an `IpAddress` value.
    ///
    /// This is a pure function but it cannot handle IPv6 addresses that have
    /// scope ids ("%foo" at the end). To also handle those, `resolve` must be
    /// called instead.
    pub fn parse(text: []const u8, port: u16) !IpAddress { unreachable; }

    /// Call `std.Io.net.IpAddress.parseIp4(text: []const u8, port: u16)`. The result type is `Ip4Address.ParseError!IpAddress`.
    pub fn parseIp4(text: []const u8, port: u16) Ip4Address.ParseError!IpAddress { unreachable; }

    /// This is a pure function but it cannot handle IPv6 addresses that have
    /// scope ids ("%foo" at the end). To also handle those, `resolveIp6` must be
    /// called instead.
    pub fn parseIp6(text: []const u8, port: u16) Ip6Address.ParseError!IpAddress { unreachable; }

    /// This function requires an `Io` parameter because it must query the operating
    /// system to convert interface name to index. For example, in
    /// "fe80::e0e:76ff:fed4:cf22%eno1", "eno1" must be resolved to an index by
    /// creating a socket and then using an `ioctl` syscall.
    ///
    /// For a pure function that cannot handle scopes, see `parse`.
    pub fn resolve(io: Io, text: []const u8, port: u16) !IpAddress { unreachable; }

    /// Call `std.Io.net.IpAddress.resolveIp6(io: Io, text: []const u8, port: u16)`. The result type is `Ip6Address.ResolveError!IpAddress`.
    pub fn resolveIp6(io: Io, text: []const u8, port: u16) Ip6Address.ResolveError!IpAddress { unreachable; }

    /// Returns the port in native endian.
    pub fn getPort(a: IpAddress) u16 { unreachable; }

    /// `port` is native-endian.
    pub fn setPort(a: *IpAddress, port: u16) void { unreachable; }

    /// Converts from an IPv4-mapped IPv6 address, or returns the IPv6 address directly.
    pub fn fromIp6(ip6: Ip6Address) IpAddress { unreachable; }

    /// Includes the optional scope ("%foo" at the end) in IPv6 addresses.
    ///
    /// See `format` for an alternative that omits scopes and does
    /// not require an `Io` parameter.
    pub fn formatResolved(a: IpAddress, io: Io, w: *Io.Writer) Ip6Address.FormatError!void { unreachable; }

    /// See `formatResolved` for an alternative that additionally prints the optional
    /// scope at the end of IPv6 addresses and requires an `Io` parameter.
    pub fn format(a: IpAddress, w: *Io.Writer) Io.Writer.Error!void { unreachable; }

    /// Call `std.Io.net.IpAddress.eql(a: *const IpAddress, b: *const IpAddress)`. The result type is `bool`.
    pub fn eql(a: *const IpAddress, b: *const IpAddress) bool { unreachable; }

    /// Use `std.Io.net.IpAddress.ListenError` from `std.Io.net.IpAddress`. See `net.zig` for the target-specific definition.
    pub const ListenError = undefined;

    /// The `std.Io.net.IpAddress.ListenOptions` struct in `std.Io.net.IpAddress`.
    pub const ListenOptions = struct {

      /// How many connections the kernel will accept on the application's behalf.
      /// If more than this many connections pool in the kernel, clients will start
      /// seeing "Connection refused".
      kernel_backlog: u31,

      /// Sets SO_REUSEADDR and SO_REUSEPORT on POSIX.
      /// Sets SO_REUSEADDR on Windows, which is roughly equivalent.
      reuse_address: bool,

      /// Only connection-oriented modes may be used here, which includes:
      /// * `Socket.Mode.stream`
      /// * `Socket.Mode.seqpacket`
      mode: Socket.Mode,

      /// Only connection-oriented protocols may be used here, which includes:
      /// * `Protocol.tcp`
      /// * `Protocol.tp`
      /// * `Protocol.dccp`
      /// * `Protocol.sctp`
      protocol: Protocol,
    };

    /// Waits for a TCP connection. When using this API, `bind` does not need
    /// to be called. The returned `Server` has an open `stream`.
    pub fn listen(address: *const IpAddress, io: Io, options: ListenOptions) ListenError!Server { unreachable; }

    /// Use `std.Io.net.IpAddress.BindError` from `std.Io.net.IpAddress`. See `net.zig` for the target-specific definition.
    pub const BindError = undefined;

    /// The `std.Io.net.IpAddress.BindOptions` struct in `std.Io.net.IpAddress`.
    pub const BindOptions = struct {

      /// The socket is restricted to sending and receiving IPv6 packets only.
      /// In this case, an IPv4 and an IPv6 application can bind to a single port
      /// at the same time.
      ///
      /// The default is determined by system configuration.
      ip6_only: ?bool,

      /// Allow the socket to send datagrams to broadcast addresses.
      /// When not enabled any attempt to send datagrams to a broadcast address
      /// will fail with `error.AccessDenied`
      allow_broadcast: bool,

      /// Field of `std.Io.net.IpAddress.BindOptions` with type `Socket.Mode`.
      mode: Socket.Mode,

      /// Field of `std.Io.net.IpAddress.BindOptions` with type `?Protocol`. Defaults to `null`.
      protocol: ?Protocol,
    };

    /// Associates an address with a `Socket` which can be used to receive UDP
    /// packets and other kinds of non-streaming messages. See `listen` for a
    /// streaming alternative.
    ///
    /// One bound `Socket` can be used to receive messages from multiple
    /// different addresses.
    pub fn bind(address: *const IpAddress, io: Io, options: BindOptions) BindError!Socket { unreachable; }

    /// Use `std.Io.net.IpAddress.ConnectError` from `std.Io.net.IpAddress`. See `net.zig` for the target-specific definition.
    pub const ConnectError = undefined;

    /// The `std.Io.net.IpAddress.ConnectOptions` struct in `std.Io.net.IpAddress`.
    pub const ConnectOptions = struct {

      /// Field of `std.Io.net.IpAddress.ConnectOptions` with type `Socket.Mode`.
      mode: Socket.Mode,

      /// Field of `std.Io.net.IpAddress.ConnectOptions` with type `?Protocol`. Defaults to `null`.
      protocol: ?Protocol,

      /// Field of `std.Io.net.IpAddress.ConnectOptions` with type `Io.Timeout`. Defaults to `.none`.
      timeout: Io.Timeout,
    };

    /// Initiates a connection-oriented network stream.
    pub fn connect(address: *const IpAddress, io: Io, options: ConnectOptions) ConnectError!Stream { unreachable; }
  };

  /// An IPv4 address in binary memory layout.
  pub const Ip4Address = struct {

    /// Field of `std.Io.net.Ip4Address` with type `[4]u8`.
    bytes: [4]u8,

    /// Field of `std.Io.net.Ip4Address` with type `u16`.
    port: u16,

    /// Call `std.Io.net.Ip4Address.loopback(port: u16)`. The result type is `Ip4Address`.
    pub fn loopback(port: u16) Ip4Address { unreachable; }

    /// Call `std.Io.net.Ip4Address.unspecified(port: u16)`. The result type is `Ip4Address`.
    pub fn unspecified(port: u16) Ip4Address { unreachable; }

    /// Converts from an IPv4-mapped IPv6 address, or returns `null`.
    pub fn fromIp6(ip6: Ip6Address) ?Ip4Address { unreachable; }

    /// Given an `IpAddress`, converts it to an `Ip4Address` directly, or from
    /// an IPv4-mapped IPv6 address, or returns `null`.
    pub fn fromAny(addr: IpAddress) ?Ip4Address { unreachable; }

    /// Use `std.Io.net.Ip4Address.ParseError` from `std.Io.net.Ip4Address`. See `net.zig` for the target-specific definition.
    pub const ParseError = undefined;

    /// Call `std.Io.net.Ip4Address.parse(buffer: []const u8, port: u16)`. The result type is `ParseError!Ip4Address`.
    pub fn parse(buffer: []const u8, port: u16) ParseError!Ip4Address { unreachable; }

    /// Call `std.Io.net.Ip4Address.format(a: Ip4Address, w: *Io.Writer)`. The result type is `Io.Writer.Error!void`.
    pub fn format(a: Ip4Address, w: *Io.Writer) Io.Writer.Error!void { unreachable; }

    /// Call `std.Io.net.Ip4Address.eql(a: Ip4Address, b: Ip4Address)`. The result type is `bool`.
    pub fn eql(a: Ip4Address, b: Ip4Address) bool { unreachable; }
  };

  /// An IPv6 address in binary memory layout.
  pub const Ip6Address = struct {

    /// Native endian
    port: u16,

    /// Big endian
    bytes: [16]u8,

    /// Field of `std.Io.net.Ip6Address` with type `u32`. Defaults to `0`.
    flow: u32,

    /// Field of `std.Io.net.Ip6Address` with type `Interface`. Defaults to `.none`.
    interface: Interface,

    /// The `std.Io.net.Ip6Address.Policy` struct in `std.Io.net.Ip6Address`.
    pub const Policy = struct {

      /// Field of `std.Io.net.Ip6Address.Policy` with type `[16]u8`.
      addr: [16]u8,

      /// Field of `std.Io.net.Ip6Address.Policy` with type `u8`.
      len: u8,

      /// Field of `std.Io.net.Ip6Address.Policy` with type `u8`.
      mask: u8,

      /// Field of `std.Io.net.Ip6Address.Policy` with type `u8`.
      prec: u8,

      /// Field of `std.Io.net.Ip6Address.Policy` with type `u8`.
      label: u8,
    };

    /// Call `std.Io.net.Ip6Address.loopback(port: u16)`. The result type is `Ip6Address`.
    pub fn loopback(port: u16) Ip6Address { unreachable; }

    /// Call `std.Io.net.Ip6Address.unspecified(port: u16)`. The result type is `Ip6Address`.
    pub fn unspecified(port: u16) Ip6Address { unreachable; }

    /// Constructs an IPv4-mapped IPv6 address.
    pub fn fromIp4(ip4: Ip4Address) Ip6Address { unreachable; }

    /// Given an `IpAddress`, converts it to an `Ip6Address` directly, or via
    /// constructing an IPv4-mapped IPv6 address.
    pub fn fromAny(addr: IpAddress) Ip6Address { unreachable; }

    /// An IPv6 address but with `Interface` as a name rather than index.
    pub const Unresolved = struct {

      /// Big endian
      bytes: [16]u8,

      /// Has not been checked to be a valid native interface name.
      /// Externally managed memory.
      interface_name: ?[]const u8,

      /// The `std.Io.net.Ip6Address.Unresolved.Parsed` union in `std.Io.net.Ip6Address.Unresolved`.
      pub const Parsed = union {

        /// Use `.success` when a `std.Io.net.Ip6Address.Unresolved.Parsed` value is expected.
        success,

        /// Use `.invalid_byte` when a `std.Io.net.Ip6Address.Unresolved.Parsed` value is expected.
        invalid_byte,

        /// Use `.incomplete` when a `std.Io.net.Ip6Address.Unresolved.Parsed` value is expected.
        incomplete,

        /// Use `.junk_after_end` when a `std.Io.net.Ip6Address.Unresolved.Parsed` value is expected.
        junk_after_end,

        /// Use `.interface_name_oversized` when a `std.Io.net.Ip6Address.Unresolved.Parsed` value is expected.
        interface_name_oversized,

        /// Use `.invalid_ip4_mapping` when a `std.Io.net.Ip6Address.Unresolved.Parsed` value is expected.
        invalid_ip4_mapping,

        /// Use `.overflow` when a `std.Io.net.Ip6Address.Unresolved.Parsed` value is expected.
        overflow,
      };

      /// Call `std.Io.net.Ip6Address.Unresolved.parse(text_in: []const u8)`. The result type is `Parsed`.
      pub fn parse(text_in: []const u8) Parsed { unreachable; }

      /// Call `std.Io.net.Ip6Address.Unresolved.format(u: *const Unresolved, w: *Io.Writer)`. The result type is `Io.Writer.Error!void`.
      pub fn format(u: *const Unresolved, w: *Io.Writer) Io.Writer.Error!void { unreachable; }
    };

    /// Use `std.Io.net.Ip6Address.ParseError` from `std.Io.net.Ip6Address`. See `net.zig` for the target-specific definition.
    pub const ParseError = undefined;

    /// This is a pure function but it cannot handle IPv6 addresses that have
    /// scope ids ("%foo" at the end). To also handle those, `resolve` must be
    /// called instead, or the lower level `Unresolved` API may be used.
    pub fn parse(buffer: []const u8, port: u16) ParseError!Ip6Address { unreachable; }

    /// Use `std.Io.net.Ip6Address.ResolveError` from `std.Io.net.Ip6Address`. See `net.zig` for the target-specific definition.
    pub const ResolveError = undefined;

    /// This function requires an `Io` parameter because it must query the operating
    /// system to convert interface name to index. For example, in
    /// "fe80::e0e:76ff:fed4:cf22%eno1", "eno1" must be resolved to an index by
    /// creating a socket and then using an `ioctl` syscall.
    pub fn resolve(io: Io, buffer: []const u8, port: u16) ResolveError!Ip6Address { unreachable; }

    /// Use `std.Io.net.Ip6Address.FormatError` from `std.Io.net.Ip6Address`. Defined as `Io.Writer.Error || Interface.NameError`.
    pub const FormatError = Io.Writer.Error || Interface.NameError;

    /// Includes the optional scope ("%foo" at the end).
    ///
    /// See `format` for an alternative that omits scopes and does
    /// not require an `Io` parameter.
    pub fn formatResolved(a: *const Ip6Address, io: Io, w: *Io.Writer) FormatError!void { unreachable; }

    /// See `formatResolved` for an alternative that additionally prints the optional
    /// scope at the end of addresses and requires an `Io` parameter.
    pub fn format(a: *const Ip6Address, w: *Io.Writer) Io.Writer.Error!void { unreachable; }

    /// Call `std.Io.net.Ip6Address.eql(a: Ip6Address, b: Ip6Address)`. The result type is `bool`.
    pub fn eql(a: Ip6Address, b: Ip6Address) bool { unreachable; }

    /// Call `std.Io.net.Ip6Address.isMultiCast(a: Ip6Address)`. The result type is `bool`.
    pub fn isMultiCast(a: Ip6Address) bool { unreachable; }

    /// Call `std.Io.net.Ip6Address.isLinkLocal(a: Ip6Address)`. The result type is `bool`.
    pub fn isLinkLocal(a: Ip6Address) bool { unreachable; }

    /// Call `std.Io.net.Ip6Address.isLoopBack(a: Ip6Address)`. The result type is `bool`.
    pub fn isLoopBack(a: Ip6Address) bool { unreachable; }

    /// Call `std.Io.net.Ip6Address.isSiteLocal(a: Ip6Address)`. The result type is `bool`.
    pub fn isSiteLocal(a: Ip6Address) bool { unreachable; }

    /// Call `std.Io.net.Ip6Address.policy(a: Ip6Address)`. The result type is `*const Policy`.
    pub fn policy(a: Ip6Address) *const Policy { unreachable; }

    /// Call `std.Io.net.Ip6Address.scope(a: Ip6Address)`. The result type is `u8`.
    pub fn scope(a: Ip6Address) u8 { unreachable; }
  };

  /// The `std.Io.net.UnixAddress` struct in `std.Io.net`.
  pub const UnixAddress = struct {

    /// Field of `std.Io.net.UnixAddress` with type `[]const u8`.
    path: []const u8,

    /// Use `std.Io.net.UnixAddress.max_len` from `std.Io.net.UnixAddress`. See `net.zig` for the target-specific definition.
    pub const max_len = undefined;

    /// Use `std.Io.net.UnixAddress.InitError` from `std.Io.net.UnixAddress`. Defined as `error{NameTooLong}`.
    pub const InitError = error{NameTooLong};

    /// Call `std.Io.net.UnixAddress.init(p: []const u8)`. The result type is `InitError!UnixAddress`.
    pub fn init(p: []const u8) InitError!UnixAddress { unreachable; }

    /// Call `std.Io.net.UnixAddress.isAbstract(ua: *const UnixAddress)`. The result type is `bool`.
    pub fn isAbstract(ua: *const UnixAddress) bool { unreachable; }

    /// Use `std.Io.net.UnixAddress.ListenError` from `std.Io.net.UnixAddress`. See `net.zig` for the target-specific definition.
    pub const ListenError = undefined;

    /// The `std.Io.net.UnixAddress.ListenOptions` struct in `std.Io.net.UnixAddress`.
    pub const ListenOptions = struct {

      /// How many connections the kernel will accept on the application's behalf.
      /// If more than this many connections pool in the kernel, clients will start
      /// seeing "Connection refused".
      kernel_backlog: u31,
    };

    /// Call `std.Io.net.UnixAddress.listen(ua: *const UnixAddress, io: Io, options: ListenOptions)`. The result type is `ListenError!Server`.
    pub fn listen(ua: *const UnixAddress, io: Io, options: ListenOptions) ListenError!Server { unreachable; }

    /// Use `std.Io.net.UnixAddress.ConnectError` from `std.Io.net.UnixAddress`. See `net.zig` for the target-specific definition.
    pub const ConnectError = undefined;

    /// Call `std.Io.net.UnixAddress.connect(ua: *const UnixAddress, io: Io)`. The result type is `ConnectError!Stream`.
    pub fn connect(ua: *const UnixAddress, io: Io) ConnectError!Stream { unreachable; }
  };

  /// The `std.Io.net.ReceiveFlags` struct in `std.Io.net`.
  pub const ReceiveFlags = struct {

    /// Field of `std.Io.net.ReceiveFlags` with type `bool`. Defaults to `false`.
    oob: bool,

    /// Field of `std.Io.net.ReceiveFlags` with type `bool`. Defaults to `false`.
    peek: bool,

    /// Field of `std.Io.net.ReceiveFlags` with type `bool`. Defaults to `false`.
    trunc: bool,

    /// Field of `std.Io.net.ReceiveFlags` with type `u5`. Defaults to `0`.
    _: u5,
  };

  /// The `std.Io.net.IncomingMessage` struct in `std.Io.net`.
  pub const IncomingMessage = struct {

    /// Populated by receive functions.
    from: IpAddress,

    /// Populated by receive functions, points into the caller-supplied buffer.
    data: []u8,

    /// Supplied by caller before calling receive functions; mutated by receive
    /// functions.
    control: []u8,

    /// Populated by receive functions.
    flags: Flags,

    /// Useful for initializing before calling `receiveManyTimeout`.
    pub const init: IncomingMessage = undefined;

    /// The `std.Io.net.IncomingMessage.Flags` struct in `std.Io.net.IncomingMessage`.
    pub const Flags = struct {

      /// indicates end-of-record; the data returned completed a record
      /// (generally used with sockets of type SOCK_SEQPACKET).
      eor: bool,

      /// indicates that the trailing portion of a datagram was discarded
      /// because the datagram was larger than the buffer supplied.
      trunc: bool,

      /// indicates that some control data was discarded due to lack of
      /// space in the buffer for ancil‐ lary data.
      ctrunc: bool,

      /// indicates expedited or out-of-band data was received.
      oob: bool,

      /// indicates that no data was received but an extended error from the
      /// socket error queue.
      errqueue: bool,

      /// Field of `std.Io.net.IncomingMessage.Flags` with type `u3`. Defaults to `0`.
      _: u3,
    };
  };

  /// The `std.Io.net.OutgoingMessage` struct in `std.Io.net`.
  pub const OutgoingMessage = struct {

    /// Field of `std.Io.net.OutgoingMessage` with type `*const IpAddress`.
    address: *const IpAddress,

    /// Field of `std.Io.net.OutgoingMessage` with type `[*]const u8`.
    data_ptr: [*]const u8,

    /// Initialized with how many bytes of `data_ptr` to send. After sending
    /// succeeds, replaced with how many bytes were actually sent.
    data_len: usize,

    /// Field of `std.Io.net.OutgoingMessage` with type `[]const u8`. Defaults to `&.{}`.
    control: []const u8,
  };

  /// The `std.Io.net.SendFlags` struct in `std.Io.net`.
  pub const SendFlags = struct {

    /// Field of `std.Io.net.SendFlags` with type `bool`. Defaults to `false`.
    confirm: bool,

    /// Field of `std.Io.net.SendFlags` with type `bool`. Defaults to `false`.
    dont_route: bool,

    /// Field of `std.Io.net.SendFlags` with type `bool`. Defaults to `false`.
    eor: bool,

    /// Field of `std.Io.net.SendFlags` with type `bool`. Defaults to `false`.
    oob: bool,

    /// Field of `std.Io.net.SendFlags` with type `bool`. Defaults to `false`.
    fastopen: bool,

    /// Field of `std.Io.net.SendFlags` with type `u3`. Defaults to `0`.
    _: u3,
  };

  /// Use `std.Io.net.ShutdownHow` from `std.Io.net`. Defined as `enum { recv, send, both }`.
  pub const ShutdownHow = enum { recv, send, both };

  /// Use `std.Io.net.ShutdownError` from `std.Io.net`. See `net.zig` for the target-specific definition.
  pub const ShutdownError = undefined;

  /// The `std.Io.net.Interface` struct in `std.Io.net`.
  pub const Interface = struct {

    /// Value 0 indicates `none`.
    index: u32,

    /// Use `std.Io.net.Interface.none` from `std.Io.net.Interface`. Defined as `.{ .index = 0 }`.
    pub const none: Interface = .{ .index = 0 };

    /// The `std.Io.net.Interface.Name` struct in `std.Io.net.Interface`.
    pub const Name = struct {

      /// Field of `std.Io.net.Interface.Name` with type `[max_len:0]u8`.
      bytes: [max_len:0]u8,

      /// Use `std.Io.net.Interface.Name.max_len` from `std.Io.net.Interface.Name`. Defined as `if (@TypeOf(std.posix.IFNAMESIZE) == void) 0 else std.posix.IFNAMESIZE - 1`.
      pub const max_len = if (@TypeOf(std.posix.IFNAMESIZE) == void) 0 else std.posix.IFNAMESIZE - 1;

      /// Call `std.Io.net.Interface.Name.toSlice(n: *const Name)`. The result type is `[]const u8`.
      pub fn toSlice(n: *const Name) []const u8 { unreachable; }

      /// Call `std.Io.net.Interface.Name.fromSlice(bytes: []const u8)`. The result type is `error{NameTooLong}!Name`.
      pub fn fromSlice(bytes: []const u8) error{NameTooLong}!Name { unreachable; }

      /// Asserts bytes.len fits in `max_len`.
      pub fn fromSliceUnchecked(bytes: []const u8) Name { unreachable; }

      /// Use `std.Io.net.Interface.Name.ResolveError` from `std.Io.net.Interface.Name`. See `net.zig` for the target-specific definition.
      pub const ResolveError = undefined;

      /// Corresponds to "if_nametoindex" in libc.
      pub fn resolve(n: *const Name, io: Io) ResolveError!Interface { unreachable; }
    };

    /// Use `std.Io.net.Interface.NameError` from `std.Io.net.Interface`. See `net.zig` for the target-specific definition.
    pub const NameError = undefined;

    /// Asserts not `none`.
    ///
    /// Corresponds to "if_indextoname" in libc.
    pub fn name(i: Interface, io: Io) NameError!Name { unreachable; }

    /// Call `std.Io.net.Interface.isNone(i: Interface)`. The result type is `bool`.
    pub fn isNone(i: Interface) bool { unreachable; }
  };

  /// An open port with unspecified protocol.
  pub const Socket = struct {

    /// Field of `std.Io.net.Socket` with type `Handle`.
    handle: Handle,

    /// Contains the resolved ephemeral port number if requested.
    address: IpAddress,

    /// The `std.Io.net.Socket.Mode` enum in `std.Io.net.Socket`.
    pub const Mode = enum {

      /// Provides sequenced, reliable, two-way, connection-based byte
      /// streams. An out-of-band data transmission mechanism may be
      /// supported.
      stream,

      /// Supports datagrams (connectionless, unreliable messages of a fixed
      /// maximum length).
      dgram,

      /// Provides  a  sequenced,  reliable,  two-way connection-based data
      /// transmission path for datagrams of fixed maximum length; a consumer
      /// is required to read an entire packet with each input system call.
      seqpacket,

      /// Provides raw network protocol access.
      raw,

      /// Provides a reliable datagram layer that does not guarantee ordering.
      rdm,
    };

    /// Underlying platform-defined type which may or may not be
    /// interchangeable with a file system file descriptor.
    pub const Handle = std.posix.fd_t;

    /// Leaves `address` in a valid state.
    pub fn close(s: *const Socket, io: Io) void { unreachable; }

    /// Call `std.Io.net.Socket.closeMany(io: Io, sockets: []const Socket)`. The result type is `void`.
    pub fn closeMany(io: Io, sockets: []const Socket) void { unreachable; }

    /// Use `std.Io.net.Socket.SendError` from `std.Io.net.Socket`. Defined as `Io.Operation.NetSend.Error || Io.Cancelable`.
    pub const SendError = Io.Operation.NetSend.Error || Io.Cancelable;

    /// Transfers `data` to `dest`, connectionless, in one packet.
    pub fn send(s: *const Socket, io: Io, dest: *const IpAddress, data: []const u8) SendError!void { unreachable; }

    /// Use `std.Io.net.Socket.SendTimeoutError` from `std.Io.net.Socket`. Defined as `SendError || Io.Timeout.Error || Io.ConcurrentError`.
    pub const SendTimeoutError = SendError || Io.Timeout.Error || Io.ConcurrentError;

    /// Call `std.Io.net.Socket.sendTimeout(s: *const Socket, io: Io, dest: *const IpAddress, data: []const u8, timeout: Io.Timeout)`. The result type is `SendTimeoutError!void`.
    pub fn sendTimeout(s: *const Socket, io: Io, dest: *const IpAddress, data: []const u8, timeout: Io.Timeout) SendTimeoutError!void { unreachable; }

    /// Deprecated; use `sendManyTimeout` with a timeout of `.none`.
    ///
    /// If this function returns an error, some (but not all) of `messages` may
    /// still have been sent. This condition is not reported by this function,
    /// but is reported by `sendManyTimeout`.
    pub fn sendMany(s: *const Socket, io: Io, messages: []OutgoingMessage, flags: SendFlags) SendError!void { unreachable; }

    /// Call `std.Io.net.Socket.sendManyTimeout(s: *const Socket, io: Io, messages: []OutgoingMessage, flags: SendFlags, timeout: Io.Timeout)`. The result type is `struct { ?SendTimeoutError, usize }`.
    pub fn sendManyTimeout(s: *const Socket, io: Io, messages: []OutgoingMessage, flags: SendFlags, timeout: Io.Timeout) struct { ?SendTimeoutError, usize } { unreachable; }

    /// Use `std.Io.net.Socket.ReceiveError` from `std.Io.net.Socket`. Defined as `Io.Operation.NetReceive.Error || Io.Cancelable`.
    pub const ReceiveError = Io.Operation.NetReceive.Error || Io.Cancelable;

    /// Waits for data. Connectionless.
    ///
    /// See also:
    /// * `receiveTimeout`
    pub fn receive(s: *const Socket, io: Io, buffer: []u8) ReceiveError!IncomingMessage { unreachable; }

    /// Use `std.Io.net.Socket.ReceiveTimeoutError` from `std.Io.net.Socket`. Defined as `ReceiveError || Io.Timeout.Error || Io.ConcurrentError`.
    pub const ReceiveTimeoutError = ReceiveError || Io.Timeout.Error || Io.ConcurrentError;

    /// Waits for data. Connectionless.
    ///
    /// Returns `error.Timeout` if no message arrives early enough.
    ///
    /// See also:
    /// * `receive`
    /// * `receiveManyTimeout`
    pub fn receiveTimeout(s: *const Socket, io: Io, buffer: []u8, timeout: Io.Timeout) ReceiveTimeoutError!IncomingMessage { unreachable; }

    /// Waits until at least one message is delivered, possibly returning more
    /// than one message. Connectionless.
    ///
    /// Returns number of messages received, or `error.Timeout` if no message
    /// arrives early enough.
    ///
    /// See also:
    /// * `receive`
    /// * `receiveTimeout`
    pub fn receiveManyTimeout(s: *const Socket, io: Io, message_buffer: []IncomingMessage, data_buffer: []u8, flags: ReceiveFlags, timeout: Io.Timeout) struct { ?ReceiveTimeoutError, usize } { unreachable; }

    /// Use `std.Io.net.Socket.CreatePairError` from `std.Io.net.Socket`. See `net.zig` for the target-specific definition.
    pub const CreatePairError = undefined;

    /// The `std.Io.net.Socket.CreatePairOptions` struct in `std.Io.net.Socket`.
    pub const CreatePairOptions = struct {

      /// Field of `std.Io.net.Socket.CreatePairOptions` with type `IpAddress.Family`. Defaults to `.ip4`.
      family: IpAddress.Family,

      /// Field of `std.Io.net.Socket.CreatePairOptions` with type `Mode`. Defaults to `.stream`.
      mode: Mode,

      /// Field of `std.Io.net.Socket.CreatePairOptions` with type `?Protocol`. Defaults to `null`.
      protocol: ?Protocol,
    };

    /// Create a set of two sockets that are connected to each other.
    ///
    /// Also known as "socketpair".
    pub fn createPair(io: Io, options: CreatePairOptions) CreatePairError![2]Socket { unreachable; }
  };

  /// An open socket connection with a network protocol that guarantees
  /// sequencing, delivery, and prevents repetition. Typically TCP or UNIX domain
  /// socket.
  pub const Stream = struct {

    /// Field of `std.Io.net.Stream` with type `Socket`.
    socket: Socket,

    /// The `std.Io.net.Stream.ReadResult` struct in `std.Io.net.Stream`.
    pub const ReadResult = struct {

      /// Field of `std.Io.net.Stream.ReadResult` with type `usize`.
      data_len: usize,

      /// Field of `std.Io.net.Stream.ReadResult` with type `usize`. Defaults to `0`.
      control_len: usize,

      /// Whether only some of the control data was received.
      ///
      /// When control data is truncated, the extra data essentially
      /// disappears into the ether. This is indicative of a design problem,
      /// such as the control buffer being too small.
      control_truncated: bool,
    };

    /// This is a low-level API that calls the `Io` interface function directly.
    /// For a higher level API, see `reader`.
    pub fn read(s: *const Stream, io: Io, data: [][]u8) Reader.Error!usize { unreachable; }

    /// Read with control data.
    ///
    /// This is a low-level API that calls the `Io` interface function directly.
    /// For a higher level API, see `reader`.
    pub fn readWithControl(s: *const Stream, io: Io, data: [][]u8, control: []u8) Reader.Error!ReadResult { unreachable; }

    /// Call `std.Io.net.Stream.close(s: *const Stream, io: Io)`. The result type is `void`.
    pub fn close(s: *const Stream, io: Io) void { unreachable; }

    /// Call `std.Io.net.Stream.shutdown(s: *const Stream, io: Io, how: ShutdownHow)`. The result type is `ShutdownError!void`.
    pub fn shutdown(s: *const Stream, io: Io, how: ShutdownHow) ShutdownError!void { unreachable; }

    /// The `std.Io.net.Stream.Reader` struct in `std.Io.net.Stream`.
    pub const Reader = struct {

      /// Field of `std.Io.net.Stream.Reader` with type `Io`.
      io: Io,

      /// Field of `std.Io.net.Stream.Reader` with type `Io.Reader`.
      interface: Io.Reader,

      /// Field of `std.Io.net.Stream.Reader` with type `[]align(cmsg_align) u8`.
      control_buffer: []align(cmsg_align) u8,

      /// Field of `std.Io.net.Stream.Reader` with type `usize`.
      control_len: usize,

      /// Field of `std.Io.net.Stream.Reader` with type `bool`.
      control_truncated: bool,

      /// Field of `std.Io.net.Stream.Reader` with type `Stream`.
      stream: Stream,

      /// Field of `std.Io.net.Stream.Reader` with type `?Error`.
      err: ?Error,

      /// Use `std.Io.net.Stream.Reader.Error` from `std.Io.net.Stream.Reader`. Defined as `Io.Operation.NetRead.Error || Io.Cancelable`.
      pub const Error = Io.Operation.NetRead.Error || Io.Cancelable;

      /// Call `std.Io.net.Stream.Reader.init(stream: Stream, io: Io, buffer: []u8)`. The result type is `Reader`.
      pub fn init(stream: Stream, io: Io, buffer: []u8) Reader { unreachable; }

      /// Same as `init`, but also provides a buffer for storing control data.
      pub fn initWithControl(stream: Stream, io: Io, buffer: []u8, control_buffer: []align(cmsg_align) u8) Reader { unreachable; }

      /// Access raw buffered control data.
      pub fn controlSlice(r: *const Reader) []align(cmsg_align) u8 { unreachable; }

      /// Iterate over buffered control messages.
      pub fn controlIterator(r: *const Reader) cmsg.Iterator { unreachable; }

      /// Clear buffered control data.
      pub fn clearControl(r: *Reader) void { unreachable; }
    };

    /// The `std.Io.net.Stream.Writer` struct in `std.Io.net.Stream`.
    pub const Writer = struct {

      /// Field of `std.Io.net.Stream.Writer` with type `Io`.
      io: Io,

      /// Field of `std.Io.net.Stream.Writer` with type `Io.Writer`.
      interface: Io.Writer,

      /// Will be sent on next drain, then set back to an empty slice.
      control: []const u8,

      /// Field of `std.Io.net.Stream.Writer` with type `Stream`.
      stream: Stream,

      /// Field of `std.Io.net.Stream.Writer` with type `?Error`. Defaults to `null`.
      err: ?Error,

      /// Field of `std.Io.net.Stream.Writer` with type `?WriteFileError`. Defaults to `null`.
      write_file_err: ?WriteFileError,

      /// Use `std.Io.net.Stream.Writer.Error` from `std.Io.net.Stream.Writer`. Defined as `Io.Operation.NetWrite.Error || Io.Cancelable`.
      pub const Error = Io.Operation.NetWrite.Error || Io.Cancelable;

      /// Use `std.Io.net.Stream.Writer.WriteFileError` from `std.Io.net.Stream.Writer`. See `net.zig` for the target-specific definition.
      pub const WriteFileError = undefined;

      /// Call `std.Io.net.Stream.Writer.init(stream: Stream, io: Io, buffer: []u8)`. The result type is `Writer`.
      pub fn init(stream: Stream, io: Io, buffer: []u8) Writer { unreachable; }
    };

    /// Call `std.Io.net.Stream.reader(stream: Stream, io: Io, buffer: []u8)`. The result type is `Reader`.
    pub fn reader(stream: Stream, io: Io, buffer: []u8) Reader { unreachable; }

    /// Same as `reader`, but also provides a buffer for storing control data.
    pub fn readerWithControl(stream: Stream, io: Io, buffer: []u8, control_buffer: []align(cmsg_align) u8) Reader { unreachable; }

    /// Call `std.Io.net.Stream.writer(stream: Stream, io: Io, buffer: []u8)`. The result type is `Writer`.
    pub fn writer(stream: Stream, io: Io, buffer: []u8) Writer { unreachable; }
  };

  /// Use `std.Io.net.cmsg_align` from `std.Io.net`. Defined as `if (@TypeOf(std.posix.cmsg_align) == void) 1 else std.posix.cmsg_align`.
  pub const cmsg_align = if (@TypeOf(std.posix.cmsg_align) == void) 1 else std.posix.cmsg_align;

  /// Utility Functions for interacting with POSIX socket control messages.
  /// See also https://pubs.opengroup.org/onlinepubs/9799919799/basedefs/sys_socket.h.html
  pub const cmsg = struct {

    /// Equivalent to `CMSG_SPACE` in C.
    pub fn space(data_len: usize) usize { unreachable; }

    /// Equivalent to `CMSG_LEN` in C.
    pub fn len(data_len: @FieldType(cmsghdr, "len")) @TypeOf(data_len) { unreachable; }

    /// Equivalent to `CMSG_DATA` in C.
    pub fn data(header: *align(cmsg_align) cmsghdr) []align(cmsg_align) u8 { unreachable; }

    /// Equivalent to `CMSG_FIRSTHDR` and `CMSG_NXTHDR` in C.
    pub const Iterator = struct {

      /// Field of `std.Io.net.cmsg.Iterator` with type `[]align(cmsg_align) u8`.
      control: []align(cmsg_align) u8,

      /// The `std.Io.net.cmsg.Iterator.Message` struct in `std.Io.net.cmsg.Iterator`.
      pub const Message = struct {

        /// Field of `std.Io.net.cmsg.Iterator.Message` with type `*align(cmsg_align) cmsghdr`.
        header: *align(cmsg_align) cmsghdr,

        /// Field of `std.Io.net.cmsg.Iterator.Message` with type `[]align(cmsg_align) u8`.
        data: []align(cmsg_align) u8,
      };

      /// Call `std.Io.net.cmsg.Iterator.next(it: *Iterator)`. The result type is `?Message`.
      pub fn next(it: *Iterator) ?Message { unreachable; }
    };
  };

  /// The `std.Io.net.Server` struct in `std.Io.net`.
  pub const Server = struct {

    /// Field of `std.Io.net.Server` with type `Socket`.
    socket: Socket,

    /// Field of `std.Io.net.Server` with type `AcceptOptions`.
    options: AcceptOptions,

    /// Call `std.Io.net.Server.deinit(s: *Server, io: Io)`. The result type is `void`.
    pub fn deinit(s: *Server, io: Io) void { unreachable; }

    /// Use `std.Io.net.Server.AcceptError` from `std.Io.net.Server`. See `net.zig` for the target-specific definition.
    pub const AcceptError = undefined;

    /// Use `std.Io.net.Server.AcceptOptions` from `std.Io.net.Server`. See `net.zig` for the target-specific definition.
    pub const AcceptOptions = undefined;

    /// Blocks until a client connects to the server.
    pub fn accept(s: *Server, io: Io) AcceptError!Stream { unreachable; }
  };
};
