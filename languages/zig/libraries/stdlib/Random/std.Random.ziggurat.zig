const std = @import("std");

/// Implements [ZIGNOR][1] (Jurgen A. Doornik, 2005, Nuffield College, Oxford).
///
/// [1]: https://www.doornik.com/research/ziggurat.pdf
///
/// rust/rand used as a reference;
///
/// NOTE: This seems interesting but reference code is a bit hard to grok:
/// https://sbarral.github.io/etf.
pub const ziggurat = struct {

  /// Call `std.Random.ziggurat.next_f64(random: Random, comptime tables: ZigTable)`. The result type is `f64`.
  pub fn next_f64(random: Random, comptime tables: ZigTable) f64 { unreachable; }

  /// The `std.Random.ziggurat.ZigTable` struct in `std.Random.ziggurat`.
  pub const ZigTable = struct {

    /// Field of `std.Random.ziggurat.ZigTable` with type `f64`.
    r: f64,

    /// Field of `std.Random.ziggurat.ZigTable` with type `[257]f64`.
    x: [257]f64,

    /// Field of `std.Random.ziggurat.ZigTable` with type `[257]f64`.
    f: [257]f64,

    /// Field of `std.Random.ziggurat.ZigTable` with type `fn (f64) f64`.
    pdf: fn (f64) f64,

    /// Field of `std.Random.ziggurat.ZigTable` with type `bool`.
    is_symmetric: bool,

    /// Field of `std.Random.ziggurat.ZigTable` with type `fn (Random, f64) f64`.
    zero_case: fn (Random, f64) f64,
  };

  /// Call `std.Random.ziggurat.ZigTableGen(comptime is_symmetric: bool, comptime r: f64, comptime v: f64, comptime f: fn (f64) f64, comptime f_inv: fn (f64) f64, comptime zero_case: fn (Random, f64) f64)`. The result type is `ZigTable`.
  pub fn ZigTableGen(comptime is_symmetric: bool, comptime r: f64, comptime v: f64, comptime f: fn (f64) f64, comptime f_inv: fn (f64) f64, comptime zero_case: fn (Random, f64) f64) ZigTable { unreachable; }

  /// Use `std.Random.ziggurat.NormDist` from `std.Random.ziggurat`. See `ziggurat.zig` for the target-specific definition.
  pub const NormDist = undefined;

  /// Use `std.Random.ziggurat.norm_r` from `std.Random.ziggurat`. Defined as `3.6541528853610088`.
  pub const norm_r = 3.6541528853610088;

  /// Use `std.Random.ziggurat.norm_v` from `std.Random.ziggurat`. Defined as `0.00492867323399`.
  pub const norm_v = 0.00492867323399;

  /// Call `std.Random.ziggurat.norm_f(x: f64)`. The result type is `f64`.
  pub fn norm_f(x: f64) f64 { unreachable; }

  /// Call `std.Random.ziggurat.norm_f_inv(y: f64)`. The result type is `f64`.
  pub fn norm_f_inv(y: f64) f64 { unreachable; }

  /// Call `std.Random.ziggurat.norm_zero_case(random: Random, u: f64)`. The result type is `f64`.
  pub fn norm_zero_case(random: Random, u: f64) f64 { unreachable; }

  /// Use `std.Random.ziggurat.ExpDist` from `std.Random.ziggurat`. See `ziggurat.zig` for the target-specific definition.
  pub const ExpDist = undefined;

  /// Use `std.Random.ziggurat.exp_r` from `std.Random.ziggurat`. Defined as `7.69711747013104972`.
  pub const exp_r = 7.69711747013104972;

  /// Use `std.Random.ziggurat.exp_v` from `std.Random.ziggurat`. Defined as `0.0039496598225815571993`.
  pub const exp_v = 0.0039496598225815571993;

  /// Call `std.Random.ziggurat.exp_f(x: f64)`. The result type is `f64`.
  pub fn exp_f(x: f64) f64 { unreachable; }

  /// Call `std.Random.ziggurat.exp_f_inv(y: f64)`. The result type is `f64`.
  pub fn exp_f_inv(y: f64) f64 { unreachable; }

  /// Call `std.Random.ziggurat.exp_zero_case(random: Random, _: f64)`. The result type is `f64`.
  pub fn exp_zero_case(random: Random, _: f64) f64 { unreachable; }
};
