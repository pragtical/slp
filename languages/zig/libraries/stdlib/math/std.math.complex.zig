const std = @import("std");

/// Access `std.math.complex` after `const std = @import("std");`.
pub const complex = struct {

  /// Use `std.math.complex.abs` from `std.math.complex`. Defined as `@import("complex/abs.zig").abs`.
  pub const abs = @import("complex/abs.zig").abs;

  /// Use `std.math.complex.acosh` from `std.math.complex`. Defined as `@import("complex/acosh.zig").acosh`.
  pub const acosh = @import("complex/acosh.zig").acosh;

  /// Use `std.math.complex.acos` from `std.math.complex`. Defined as `@import("complex/acos.zig").acos`.
  pub const acos = @import("complex/acos.zig").acos;

  /// Use `std.math.complex.arg` from `std.math.complex`. Defined as `@import("complex/arg.zig").arg`.
  pub const arg = @import("complex/arg.zig").arg;

  /// Use `std.math.complex.asinh` from `std.math.complex`. Defined as `@import("complex/asinh.zig").asinh`.
  pub const asinh = @import("complex/asinh.zig").asinh;

  /// Use `std.math.complex.asin` from `std.math.complex`. Defined as `@import("complex/asin.zig").asin`.
  pub const asin = @import("complex/asin.zig").asin;

  /// Use `std.math.complex.atanh` from `std.math.complex`. Defined as `@import("complex/atanh.zig").atanh`.
  pub const atanh = @import("complex/atanh.zig").atanh;

  /// Use `std.math.complex.atan` from `std.math.complex`. Defined as `@import("complex/atan.zig").atan`.
  pub const atan = @import("complex/atan.zig").atan;

  /// Use `std.math.complex.conj` from `std.math.complex`. Defined as `@import("complex/conj.zig").conj`.
  pub const conj = @import("complex/conj.zig").conj;

  /// Use `std.math.complex.cosh` from `std.math.complex`. Defined as `@import("complex/cosh.zig").cosh`.
  pub const cosh = @import("complex/cosh.zig").cosh;

  /// Use `std.math.complex.cos` from `std.math.complex`. Defined as `@import("complex/cos.zig").cos`.
  pub const cos = @import("complex/cos.zig").cos;

  /// Use `std.math.complex.exp` from `std.math.complex`. Defined as `@import("complex/exp.zig").exp`.
  pub const exp = @import("complex/exp.zig").exp;

  /// Use `std.math.complex.log` from `std.math.complex`. Defined as `@import("complex/log.zig").log`.
  pub const log = @import("complex/log.zig").log;

  /// Use `std.math.complex.pow` from `std.math.complex`. Defined as `@import("complex/pow.zig").pow`.
  pub const pow = @import("complex/pow.zig").pow;

  /// Use `std.math.complex.proj` from `std.math.complex`. Defined as `@import("complex/proj.zig").proj`.
  pub const proj = @import("complex/proj.zig").proj;

  /// Use `std.math.complex.sinh` from `std.math.complex`. Defined as `@import("complex/sinh.zig").sinh`.
  pub const sinh = @import("complex/sinh.zig").sinh;

  /// Use `std.math.complex.sin` from `std.math.complex`. Defined as `@import("complex/sin.zig").sin`.
  pub const sin = @import("complex/sin.zig").sin;

  /// Use `std.math.complex.sqrt` from `std.math.complex`. Defined as `@import("complex/sqrt.zig").sqrt`.
  pub const sqrt = @import("complex/sqrt.zig").sqrt;

  /// Use `std.math.complex.tanh` from `std.math.complex`. Defined as `@import("complex/tanh.zig").tanh`.
  pub const tanh = @import("complex/tanh.zig").tanh;

  /// Use `std.math.complex.tan` from `std.math.complex`. Defined as `@import("complex/tan.zig").tan`.
  pub const tan = @import("complex/tan.zig").tan;

  /// A complex number consisting of a real an imaginary part. T must be a floating-point value.
  pub fn Complex(comptime T: type) type { unreachable; }
};
