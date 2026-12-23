const std = @import("std");

/// Access `std.math.big` after `const std = @import("std");`.
pub const big = struct {

  /// Use `std.math.big.Limb` from `std.math.big`. Defined as `usize`.
  pub const Limb = usize;

  /// Use `std.math.big.SignedLimb` from `std.math.big`. Defined as `@Int(.signed, limb_info.bits)`.
  pub const SignedLimb = @Int(.signed, limb_info.bits);

  /// Use `std.math.big.DoubleLimb` from `std.math.big`. Defined as `@Int(.unsigned, 2 * limb_info.bits)`.
  pub const DoubleLimb = @Int(.unsigned, 2 * limb_info.bits);

  /// Use `std.math.big.HalfLimb` from `std.math.big`. Defined as `@Int(.unsigned, limb_info.bits / 2)`.
  pub const HalfLimb = @Int(.unsigned, limb_info.bits / 2);

  /// Use `std.math.big.SignedDoubleLimb` from `std.math.big`. Defined as `@Int(.signed, 2 * limb_info.bits)`.
  pub const SignedDoubleLimb = @Int(.signed, 2 * limb_info.bits);

  /// Use `std.math.big.Log2Limb` from `std.math.big`. Defined as `std.math.Log2Int(Limb)`.
  pub const Log2Limb = std.math.Log2Int(Limb);
};
