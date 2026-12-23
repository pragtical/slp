const std = @import("std");

/// Access `std.crypto.pwhash.scrypt` after `const std = @import("std");`.
pub const scrypt = struct {

  /// Use `std.crypto.pwhash.scrypt.default_salt_len` from `std.crypto.pwhash.scrypt`. Defined as `32`.
  pub const default_salt_len = 32;

  /// Scrypt parameters
  pub const Params = struct {

    /// The CPU/Memory cost parameter [ln] is log2(N).
    ln: u6,

    /// The [r]esource usage parameter specifies the block size.
    r: u30,

    /// The [p]arallelization parameter.
    /// A large value of [p] can be used to increase the computational cost of scrypt without
    /// increasing the memory usage.
    p: u30,

    /// Baseline parameters for interactive logins
    pub const interactive = Self.fromLimits(524288, 16777216);

    /// Baseline parameters for offline usage
    pub const sensitive = Self.fromLimits(33554432, 1073741824);

    /// Recommended parameters according to the
    /// [OWASP cheat sheet](https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html).
    pub const owasp = Self{ .ln = 17, .r = 8, .p = 1 };

    /// Create parameters from ops and mem limits, where mem_limit given in bytes
    pub fn fromLimits(ops_limit: u64, mem_limit: usize) Self { unreachable; }
  };

  /// Apply scrypt to generate a key from a password.
  ///
  /// scrypt is defined in RFC 7914.
  ///
  /// allocator: mem.Allocator.
  ///
  /// derived_key: Slice of appropriate size for generated key. Generally 16 or 32 bytes in length.
  ///              May be uninitialized. All bytes will be overwritten.
  ///              Maximum size is `derived_key.len / 32 == 0xffff_ffff`.
  ///
  /// password: Arbitrary sequence of bytes of any length.
  ///
  /// salt: Arbitrary sequence of bytes of any length.
  ///
  /// params: Params.
  pub fn kdf(allocator: mem.Allocator, derived_key: []u8, password: []const u8, salt: []const u8, params: Params) KdfError!void { unreachable; }

  /// Options for hashing a password.
  ///
  /// Allocator is required for scrypt.
  pub const HashOptions = struct {

    /// Field of `std.crypto.pwhash.scrypt.HashOptions` with type `?mem.Allocator`.
    allocator: ?mem.Allocator,

    /// Field of `std.crypto.pwhash.scrypt.HashOptions` with type `Params`.
    params: Params,

    /// Field of `std.crypto.pwhash.scrypt.HashOptions` with type `pwhash.Encoding`.
    encoding: pwhash.Encoding,
  };

  /// Compute a hash of a password using the scrypt key derivation function.
  /// The function returns a string that includes all the parameters required for verification.
  pub fn strHash(password: []const u8, options: HashOptions, out: []u8, io: std.Io) Error![]const u8 { unreachable; }

  /// Compute a deterministic hash of a password using the scrypt key derivation function.
  /// The function returns a string that includes all the parameters required for verification.
  /// Uses the provided salt instead of generating one randomly.
  pub fn strHashWithSalt(password: []const u8, options: HashOptions, out: []u8, salt: *const [default_salt_len]u8) Error![]const u8 { unreachable; }

  /// Options for hash verification.
  pub const VerifyOptions = struct {

    /// Field of `std.crypto.pwhash.scrypt.VerifyOptions` with type `mem.Allocator`.
    allocator: mem.Allocator,
  };

  /// Verify that a previously computed hash is valid for a given password.
  pub fn strVerify(str: []const u8, password: []const u8, options: VerifyOptions) Error!void { unreachable; }
};
