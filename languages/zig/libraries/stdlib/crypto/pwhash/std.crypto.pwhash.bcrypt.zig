const std = @import("std");

/// Access `std.crypto.pwhash.bcrypt` after `const std = @import("std");`.
pub const bcrypt = struct {

  /// Use `std.crypto.pwhash.bcrypt.salt_length` from `std.crypto.pwhash.bcrypt`. Defined as `16`.
  pub const salt_length: usize = 16;

  /// Length (in bytes) of a password hash in crypt encoding
  pub const hash_length: usize = 60;

  /// The `std.crypto.pwhash.bcrypt.State` struct in `std.crypto.pwhash.bcrypt`.
  pub const State = struct {
  };

  /// bcrypt parameters
  pub const Params = struct {

    /// log2 of the number of rounds
    rounds_log: u6,

    /// As originally defined, bcrypt silently truncates passwords to 72 bytes.
    /// In order to overcome this limitation, if `silently_truncate_password` is set to `false`,
    /// long passwords will be automatically pre-hashed using HMAC-SHA512 before being passed to bcrypt.
    /// Only set `silently_truncate_password` to `true` for compatibility with traditional bcrypt implementations,
    /// or if you want to handle the truncation yourself.
    silently_truncate_password: bool,

    /// Minimum recommended parameters according to the
    /// [OWASP cheat sheet](https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html).
    pub const owasp = Self{ .rounds_log = 10, .silently_truncate_password = false };
  };

  /// Compute a hash of a password using 2^rounds_log rounds of the bcrypt key stretching function.
  /// bcrypt is a computationally expensive and cache-hard function, explicitly designed to slow down exhaustive searches.
  ///
  /// The function returns the hash as a `dk_length` byte array, that doesn't include anything besides the hash output.
  ///
  /// This function was designed for password storage, not for key derivation.
  /// For key derivation, use `bcrypt.pbkdf()` or `bcrypt.opensshKdf()` instead.
  pub fn bcrypt(password: []const u8, salt: *const [salt_length]u8, params: Params) [dk_length]u8 { unreachable; }

  /// bcrypt-pbkdf is a key derivation function based on bcrypt.
  ///
  /// Unlike the password hashing function `bcrypt`, this function doesn't silently truncate passwords longer than 72 bytes.
  pub fn pbkdf(pass: []const u8, salt: []const u8, key: []u8, rounds: u32) !void { unreachable; }

  /// The function used in OpenSSH to derive encryption keys from passphrases.
  ///
  /// This implementation is compatible with the OpenBSD implementation (https://github.com/openbsd/src/blob/master/lib/libutil/bcrypt_pbkdf.c).
  pub fn opensshKdf(pass: []const u8, salt: []const u8, key: []u8, rounds: u32) !void { unreachable; }

  /// Options for hashing a password.
  pub const HashOptions = struct {

    /// For `bcrypt`, that can be left to `null`.
    allocator: ?mem.Allocator,

    /// Internal bcrypt parameters.
    params: Params,

    /// Encoding to use for the output of the hash function.
    encoding: pwhash.Encoding,
  };

  /// Compute a hash of a password using 2^rounds_log rounds of the bcrypt key
  /// stretching function.
  ///
  /// bcrypt is a computationally expensive and cache-hard function, explicitly
  /// designed to slow down exhaustive searches.
  ///
  /// The function returns a string that includes all the parameters required for
  /// verification.
  ///
  /// By design, bcrypt silently truncates passwords to 72 bytes. If this is an
  /// issue for your application, set the `silently_truncate_password` option to
  /// `false`.
  pub fn strHash(password: []const u8, options: HashOptions, out: []u8, io: std.Io) Error![]const u8 { unreachable; }

  /// Compute a deterministic hash of a password using the bcrypt key derivation function.
  /// The function returns a string that includes all the parameters required for verification.
  /// Uses the provided salt instead of generating one randomly.
  pub fn strHashWithSalt(password: []const u8, options: HashOptions, out: []u8, salt: [salt_length]u8) Error![]const u8 { unreachable; }

  /// Options for hash verification.
  pub const VerifyOptions = struct {

    /// For `bcrypt`, that can be left to `null`.
    allocator: ?mem.Allocator,

    /// Whether to silently truncate the password to 72 bytes, or pre-hash the password when it is longer.
    silently_truncate_password: bool,
  };

  /// Verify that a previously computed hash is valid for a given password.
  pub fn strVerify(str: []const u8, password: []const u8, options: VerifyOptions) Error!void { unreachable; }
};
