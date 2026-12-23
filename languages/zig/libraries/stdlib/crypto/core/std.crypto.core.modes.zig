const std = @import("std");

/// Modes are generic compositions to construct encryption/decryption functions from block ciphers and permutations.
///
/// These modes are designed to be building blocks for higher-level constructions, and should generally not be used directly by applications, as they may not provide the expected properties and security guarantees.
///
/// Most applications may want to use AEADs instead.
pub const modes = struct {

  /// Counter mode.
  ///
  /// This mode creates a key stream by encrypting an incrementing counter using a block cipher, and adding it to the source material.
  ///
  /// Important: the counter mode doesn't provide authenticated encryption: the ciphertext can be trivially modified without this being detected.
  /// As a result, applications should generally never use it directly, but only in a construction that includes a MAC.
  pub fn ctr(comptime BlockCipher: anytype, block_cipher: BlockCipher, dst: []u8, src: []const u8, iv: [BlockCipher.block_length]u8, endian: std.builtin.Endian) void { unreachable; }

  /// Counter mode with configurable counter position and size.
  ///
  /// This extended version allows specifying where the counter is located within the IV block
  /// and how many bytes it occupies. This is useful for modes like AES-GCM-SIV which use a
  /// 32-bit counter at the beginning of the block.
  ///
  /// @param counter_offset: Byte offset where the counter starts
  /// @param counter_size: Size of the counter in bytes
  pub fn ctrSlice(comptime BlockCipher: anytype, block_cipher: BlockCipher, dst: []u8, src: []const u8, iv: [BlockCipher.block_length]u8, endian: std.builtin.Endian, comptime counter_offset: usize, comptime counter_size: usize) void { unreachable; }
};
