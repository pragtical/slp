const std = @import("std");

/// Access `std.crypto.pwhash.argon2` after `const std = @import("std");`.
pub const argon2 = struct {

  /// Argon2 type
  pub const Mode = enum {

    /// Argon2d is faster and uses data-depending memory access, which makes it highly resistant
    /// against GPU cracking attacks and suitable for applications with no threats from side-channel
    /// timing attacks (eg. cryptocurrencies).
    argon2d,

    /// Argon2i instead uses data-independent memory access, which is preferred for password
    /// hashing and password-based key derivation, but it is slower as it makes more passes over
    /// the memory to protect from tradeoff attacks.
    argon2i,

    /// Argon2id is a hybrid of Argon2i and Argon2d, using a combination of data-depending and
    /// data-independent memory accesses, which gives some of Argon2i's resistance to side-channel
    /// cache timing attacks and much of Argon2d's resistance to GPU cracking attacks.
    argon2id,
  };

  /// Argon2 parameters
  pub const Params = struct {

    /// Time cost, which defines the amount of computation realized and therefore the execution
    /// time, given in number of iterations.
    t: u32,

    /// Memory cost, which defines the memory usage, given in kibibytes.
    m: u32,

    /// Parallelism degree, which defines the number of independent tasks,
    /// to be multiplexed onto threads when possible.
    p: u24,

    /// The secret parameter, which is used for keyed hashing. This allows a secret key to be input
    /// at hashing time (from some external location) and be folded into the value of the hash. This
    /// means that even if your salts and hashes are compromised, an attacker cannot brute-force to
    /// find the password without the key.
    secret: ?[]const u8,

    /// The ad parameter, which is used to fold any additional data into the hash value. Functionally,
    /// this behaves almost exactly like the secret or salt parameters; the ad parameter is folding
    /// into the value of the hash. However, this parameter is used for different data. The salt
    /// should be a random string stored alongside your password. The secret should be a random key
    /// only usable at hashing time. The ad is for any other data.
    ad: ?[]const u8,

    /// Baseline parameters for interactive logins using argon2i type
    pub const interactive_2i = Self.fromLimits(4, 33554432);

    /// Baseline parameters for normal usage using argon2i type
    pub const moderate_2i = Self.fromLimits(6, 134217728);

    /// Baseline parameters for offline usage using argon2i type
    pub const sensitive_2i = Self.fromLimits(8, 536870912);

    /// Baseline parameters for interactive logins using argon2id type
    pub const interactive_2id = Self.fromLimits(2, 67108864);

    /// Baseline parameters for normal usage using argon2id type
    pub const moderate_2id = Self.fromLimits(3, 268435456);

    /// Baseline parameters for offline usage using argon2id type
    pub const sensitive_2id = Self.fromLimits(4, 1073741824);

    /// Recommended parameters for argon2id type according to the
    /// [OWASP cheat sheet](https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html).
    pub const owasp_2id = Self{ .t = 2, .m = 19 * 1024, .p = 1 };

    /// Create parameters from ops and mem limits, where mem_limit given in bytes
    pub fn fromLimits(ops_limit: u32, mem_limit: usize) Self { unreachable; }
  };

  /// Compute the number of bytes of scratch memory `kdf` needs for `params`.
  pub fn calcSize(params: Params) usize { unreachable; }

  /// Derives a key from the password, salt, and argon2 parameters.
  ///
  /// Derived key has to be at least 4 bytes length.
  ///
  /// Salt has to be at least 8 bytes length.
  pub fn kdf(allocator: mem.Allocator, derived_key: []u8, password: []const u8, salt: []const u8, params: Params, mode: Mode, io: Io) KdfError!void { unreachable; }

  /// Options for hashing a password.
  ///
  /// Allocator is required for argon2.
  ///
  /// Only phc encoding is supported.
  pub const HashOptions = struct {

    /// Field of `std.crypto.pwhash.argon2.HashOptions` with type `?mem.Allocator`.
    allocator: ?mem.Allocator,

    /// Field of `std.crypto.pwhash.argon2.HashOptions` with type `Params`.
    params: Params,

    /// Field of `std.crypto.pwhash.argon2.HashOptions` with type `Mode`. Defaults to `.argon2id`.
    mode: Mode,

    /// Field of `std.crypto.pwhash.argon2.HashOptions` with type `pwhash.Encoding`. Defaults to `.phc`.
    encoding: pwhash.Encoding,
  };

  /// Compute a hash of a password using the argon2 key derivation function.
  /// The function returns a string that includes all the parameters required for verification.
  pub fn strHash(password: []const u8, options: HashOptions, out: []u8, io: Io) Error![]const u8 { unreachable; }

  /// Options for hash verification.
  pub const VerifyOptions = struct {

    /// Field of `std.crypto.pwhash.argon2.VerifyOptions` with type `mem.Allocator`.
    allocator: mem.Allocator,
  };

  /// Verify that a previously computed hash is valid for a given password.
  pub fn strVerify(str: []const u8, password: []const u8, options: VerifyOptions, io: Io) Error!void { unreachable; }
};
