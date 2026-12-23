const std = @import("std");

/// An already-validated host name. A valid host name:
/// * Has length less than or equal to `max_len`.
/// * Is valid UTF-8.
/// * Lacks ASCII characters other than alphanumeric, '-', and '.'.
pub const HostName = struct {

  /// The maximum number of bytes needed to store the text representation of
  /// a max length host name, where labels are separated by dots, including
  /// the trailing dot and the zero-length root label.
  ///
  /// The max length of a host name is determined by its packet representation,
  /// where each label has a length prefix of 1 octet, the root label has a
  /// length of 0, and the maximum total number of octets is 255.
  ///
  /// See [RFC 1035, Section 3.1](https://datatracker.ietf.org/doc/html/rfc1035#section-3.1)
  pub const max_len = 254;

  /// Use `std.Io.net.HostName.FromUriError` from `std.Io.net.HostName`. Defined as `error{UriMissingHost} || ValidateError`.
  pub const FromUriError = error{UriMissingHost} || ValidateError;

  /// Returned `HostName.bytes` may point into `buffer` or `uri.host`.
  pub fn fromUri(uri: std.Uri, buffer: *[HostName.max_len]u8) FromUriError!HostName { unreachable; }

  /// Use `std.Io.net.HostName.ValidateError` from `std.Io.net.HostName`. See `HostName.zig` for the target-specific definition.
  pub const ValidateError = undefined;

  /// Validates a hostname according to [RFC 1123](https://www.rfc-editor.org/rfc/rfc1123)
  pub fn validate(bytes: []const u8) ValidateError!void { unreachable; }

  /// Call `std.Io.net.HostName.init(bytes: []const u8)`. The result type is `ValidateError!HostName`.
  pub fn init(bytes: []const u8) ValidateError!HostName { unreachable; }

  /// Call `std.Io.net.HostName.sameParentDomain(parent_host: HostName, child_host: HostName)`. The result type is `bool`.
  pub fn sameParentDomain(parent_host: HostName, child_host: HostName) bool { unreachable; }

  /// Domain names are case-insensitive (RFC 5890, Section 2.3.2.4)
  pub fn eql(a: HostName, b: HostName) bool { unreachable; }

  /// The `std.Io.net.HostName.LookupOptions` struct in `std.Io.net.HostName`.
  pub const LookupOptions = struct {

    /// Field of `std.Io.net.HostName.LookupOptions` with type `u16`.
    port: u16,

    /// `null` means either.
    canonical_name_buffer: ?*[max_len]u8,

    /// Field of `std.Io.net.HostName.LookupOptions` with type `?IpAddress.Family`. Defaults to `null`.
    family: ?IpAddress.Family,
  };

  /// Use `std.Io.net.HostName.LookupError` from `std.Io.net.HostName`. See `HostName.zig` for the target-specific definition.
  pub const LookupError = undefined;

  /// The `std.Io.net.HostName.LookupResult` union in `std.Io.net.HostName`.
  pub const LookupResult = union {

    /// Use `.address` when a `std.Io.net.HostName.LookupResult` value is expected.
    address,

    /// Use `.canonical_name` when a `std.Io.net.HostName.LookupResult` value is expected.
    canonical_name,
  };

  /// Adds any number of `LookupResult.address` into `resolved`, and exactly one
  /// `LookupResult.canonical_name`.
  ///
  /// Guaranteed not to block if provided queue has capacity at least 16.
  ///
  /// Closes `resolved` before return, even on error.
  ///
  /// Asserts `resolved` is not closed until this call returns.
  pub fn lookup(host_name: HostName, io: Io, resolved: *Io.Queue(LookupResult), options: LookupOptions) LookupError!void { unreachable; }

  /// Use `std.Io.net.HostName.ExpandError` from `std.Io.net.HostName`. Defined as `error{InvalidDnsPacket} || ValidateError`.
  pub const ExpandError = error{InvalidDnsPacket} || ValidateError;

  /// Decompresses a DNS name.
  ///
  /// Returns number of bytes consumed from `packet` starting at `i`,
  /// along with the expanded `HostName`.
  ///
  /// Asserts `buffer` is has length at least `max_len`.
  pub fn expand(noalias packet: []const u8, start_i: usize, noalias dest_buffer: []u8) ExpandError!struct { usize, HostName } { unreachable; }

  /// The `std.Io.net.HostName.DnsRecord` enum in `std.Io.net.HostName`.
  pub const DnsRecord = enum {

    /// Use `.A` when a `std.Io.net.HostName.DnsRecord` value is expected.
    A,

    /// Use `.CNAME` when a `std.Io.net.HostName.DnsRecord` value is expected.
    CNAME,

    /// Use `.AAAA` when a `std.Io.net.HostName.DnsRecord` value is expected.
    AAAA,
  };

  /// The `std.Io.net.HostName.DnsResponse` struct in `std.Io.net.HostName`.
  pub const DnsResponse = struct {

    /// Field of `std.Io.net.HostName.DnsResponse` with type `[]const u8`.
    bytes: []const u8,

    /// Field of `std.Io.net.HostName.DnsResponse` with type `u32`.
    bytes_index: u32,

    /// Field of `std.Io.net.HostName.DnsResponse` with type `u16`.
    answers_remaining: u16,

    /// The `std.Io.net.HostName.DnsResponse.Answer` struct in `std.Io.net.HostName.DnsResponse`.
    pub const Answer = struct {

      /// Field of `std.Io.net.HostName.DnsResponse.Answer` with type `DnsRecord`.
      rr: DnsRecord,

      /// Field of `std.Io.net.HostName.DnsResponse.Answer` with type `[]const u8`.
      packet: []const u8,

      /// Field of `std.Io.net.HostName.DnsResponse.Answer` with type `u32`.
      data_off: u32,

      /// Field of `std.Io.net.HostName.DnsResponse.Answer` with type `u16`.
      data_len: u16,
    };

    /// Use `std.Io.net.HostName.DnsResponse.Error` from `std.Io.net.HostName.DnsResponse`. Defined as `error{InvalidDnsPacket}`.
    pub const Error = error{InvalidDnsPacket};

    /// Call `std.Io.net.HostName.DnsResponse.init(r: []const u8)`. The result type is `Error!DnsResponse`.
    pub fn init(r: []const u8) Error!DnsResponse { unreachable; }

    /// Call `std.Io.net.HostName.DnsResponse.next(dr: *DnsResponse)`. The result type is `Error!?Answer`.
    pub fn next(dr: *DnsResponse) Error!?Answer { unreachable; }
  };

  /// Use `std.Io.net.HostName.ConnectError` from `std.Io.net.HostName`. Defined as `LookupError || IpAddress.ConnectError`.
  pub const ConnectError = LookupError || IpAddress.ConnectError;

  /// Call `std.Io.net.HostName.connect(host_name: HostName, io: Io, port: u16, options: IpAddress.ConnectOptions)`. The result type is `ConnectError!Stream`.
  pub fn connect(host_name: HostName, io: Io, port: u16, options: IpAddress.ConnectOptions) ConnectError!Stream { unreachable; }

  /// Asynchronously establishes a connection to all IP addresses associated with
  /// a host name, adding them to a results queue upon completion.
  ///
  /// `error.Canceled` will never be added to the queue, but other errors may be.
  ///
  /// Closes `results` before return, even on error.
  ///
  /// Asserts `results` is not closed until this call returns.
  pub fn connectMany(host_name: HostName, io: Io, port: u16, results: *Io.Queue(IpAddress.ConnectError!Stream), options: IpAddress.ConnectOptions) LookupError!void { unreachable; }

  /// The `std.Io.net.HostName.ResolvConf` struct in `std.Io.net.HostName`.
  pub const ResolvConf = struct {

    /// Field of `std.Io.net.HostName.ResolvConf` with type `u32`.
    attempts: u32,

    /// Field of `std.Io.net.HostName.ResolvConf` with type `u32`.
    ndots: u32,

    /// Field of `std.Io.net.HostName.ResolvConf` with type `u32`.
    timeout_seconds: u32,

    /// Field of `std.Io.net.HostName.ResolvConf` with type `[max_nameservers]IpAddress`.
    nameservers_buffer: [max_nameservers]IpAddress,

    /// Field of `std.Io.net.HostName.ResolvConf` with type `usize`.
    nameservers_len: usize,

    /// Field of `std.Io.net.HostName.ResolvConf` with type `[max_len]u8`.
    search_buffer: [max_len]u8,

    /// Field of `std.Io.net.HostName.ResolvConf` with type `usize`.
    search_len: usize,

    /// According to resolv.conf(5) there is a maximum of 3 nameservers in this
    /// file.
    pub const max_nameservers = 3;

    /// Returns `error.StreamTooLong` if a line is longer than 512 bytes.
    pub fn init(io: Io) !ResolvConf { unreachable; }

    /// Call `std.Io.net.HostName.ResolvConf.parse(rc: *ResolvConf, io: Io, reader: *Io.Reader)`. The result type is `!void`.
    pub fn parse(rc: *ResolvConf, io: Io, reader: *Io.Reader) !void { unreachable; }

    /// Call `std.Io.net.HostName.ResolvConf.nameservers(rc: *const ResolvConf)`. The result type is `[]const IpAddress`.
    pub fn nameservers(rc: *const ResolvConf) []const IpAddress { unreachable; }
  };
};
