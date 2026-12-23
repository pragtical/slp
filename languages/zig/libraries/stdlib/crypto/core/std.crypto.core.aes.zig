const std = @import("std");

/// Access `std.crypto.core.aes` after `const std = @import("std");`.
pub const aes = struct {

  /// `true` if AES is backed by hardware (AES-NI on x86_64, ARM Crypto Extensions on AArch64).
  /// Software implementations are much slower, and should be avoided if possible.
  pub const has_hardware_support = undefined;

  /// Use `std.crypto.core.aes.Block` from `std.crypto.core.aes`. Defined as `impl.Block`.
  pub const Block = impl.Block;

  /// Use `std.crypto.core.aes.BlockVec` from `std.crypto.core.aes`. Defined as `impl.BlockVec`.
  pub const BlockVec = impl.BlockVec;

  /// Use `std.crypto.core.aes.AesEncryptCtx` from `std.crypto.core.aes`. Defined as `impl.AesEncryptCtx`.
  pub const AesEncryptCtx = impl.AesEncryptCtx;

  /// Use `std.crypto.core.aes.AesDecryptCtx` from `std.crypto.core.aes`. Defined as `impl.AesDecryptCtx`.
  pub const AesDecryptCtx = impl.AesDecryptCtx;

  /// Use `std.crypto.core.aes.Aes128` from `std.crypto.core.aes`. Defined as `impl.Aes128`.
  pub const Aes128 = impl.Aes128;

  /// Use `std.crypto.core.aes.Aes256` from `std.crypto.core.aes`. Defined as `impl.Aes256`.
  pub const Aes256 = impl.Aes256;
};
