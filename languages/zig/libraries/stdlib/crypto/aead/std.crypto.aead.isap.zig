const std = @import("std");

/// Access `std.crypto.aead.isap` after `const std = @import("std");`.
pub const isap = struct {

  /// ISAPv2 is an authenticated encryption system hardened against side channels and fault attacks.
  /// https://csrc.nist.gov/CSRC/media/Projects/lightweight-cryptography/documents/round-2/spec-doc-rnd2/isap-spec-round2.pdf
  ///
  /// Note that ISAP is not suitable for high-performance applications.
  ///
  /// However:
  /// - if allowing physical access to the device is part of your threat model,
  /// - or if you need resistance against microcode/hardware-level side channel attacks,
  /// - or if software-induced fault attacks such as rowhammer are a concern,
  ///
  /// then you may consider ISAP for highly sensitive data.
  pub const IsapA128A = struct {

    /// Use `std.crypto.aead.isap.IsapA128A.key_length` from `std.crypto.aead.isap.IsapA128A`. Defined as `16`.
    pub const key_length = 16;

    /// Use `std.crypto.aead.isap.IsapA128A.nonce_length` from `std.crypto.aead.isap.IsapA128A`. Defined as `16`.
    pub const nonce_length = 16;

    /// Use `std.crypto.aead.isap.IsapA128A.tag_length` from `std.crypto.aead.isap.IsapA128A`. Defined as `16`.
    pub const tag_length: usize = 16;

    /// Field of `std.crypto.aead.isap.IsapA128A` with type `Ascon`.
    st: Ascon,

    /// Call `std.crypto.aead.isap.IsapA128A.encrypt(c: []u8, tag: *[tag_length]u8, m: []const u8, ad: []const u8, npub: [nonce_length]u8, key: [key_length]u8)`. The result type is `void`.
    pub fn encrypt(c: []u8, tag: *[tag_length]u8, m: []const u8, ad: []const u8, npub: [nonce_length]u8, key: [key_length]u8) void { unreachable; }

    /// `m`: Message
    /// `c`: Ciphertext
    /// `tag`: Authentication tag
    /// `ad`: Associated data
    /// `npub`: Public nonce
    /// `k`: Private key
    /// Asserts `c.len == m.len`.
    ///
    /// Contents of `m` are undefined if an error is returned.
    pub fn decrypt(m: []u8, c: []const u8, tag: [tag_length]u8, ad: []const u8, npub: [nonce_length]u8, key: [key_length]u8) AuthenticationError!void { unreachable; }
  };
};
