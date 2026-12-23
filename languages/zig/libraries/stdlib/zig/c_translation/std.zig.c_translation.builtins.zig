const std = @import("std");

/// Access `std.zig.c_translation.builtins` after `const std = @import("std");`.
pub const builtins = struct {

  /// Standard C Library bug: The absolute value of the most negative integer remains negative.
  pub fn abs(val: c_int) c_int { unreachable; }

  /// Call `std.zig.c_translation.builtins.add_overflow(a: anytype, b: anytype, result: *@TypeOf(a, b))`. The result type is `bool`.
  pub fn add_overflow(a: anytype, b: anytype, result: *@TypeOf(a, b)) bool { unreachable; }

  /// Call `std.zig.c_translation.builtins.assume(cond: bool)`. The result type is `void`.
  pub fn assume(cond: bool) void { unreachable; }

  /// Call `std.zig.c_translation.builtins.bswap16(val: u16)`. The result type is `u16`.
  pub fn bswap16(val: u16) u16 { unreachable; }

  /// Call `std.zig.c_translation.builtins.bswap32(val: u32)`. The result type is `u32`.
  pub fn bswap32(val: u32) u32 { unreachable; }

  /// Call `std.zig.c_translation.builtins.bswap64(val: u64)`. The result type is `u64`.
  pub fn bswap64(val: u64) u64 { unreachable; }

  /// Call `std.zig.c_translation.builtins.ceilf(val: f32)`. The result type is `f32`.
  pub fn ceilf(val: f32) f32 { unreachable; }

  /// Call `std.zig.c_translation.builtins.ceil(val: f64)`. The result type is `f64`.
  pub fn ceil(val: f64) f64 { unreachable; }

  /// Returns the number of leading 0-bits in x, starting at the most significant bit position.
  /// In C if `val` is 0, the result is undefined; in zig it's the number of bits in a c_uint
  pub fn clz(val: c_uint) c_int { unreachable; }

  /// Call `std.zig.c_translation.builtins.constant_p(expr: anytype)`. The result type is `c_int`.
  pub fn constant_p(expr: anytype) c_int { unreachable; }

  /// Call `std.zig.c_translation.builtins.cosf(val: f32)`. The result type is `f32`.
  pub fn cosf(val: f32) f32 { unreachable; }

  /// Call `std.zig.c_translation.builtins.cos(val: f64)`. The result type is `f64`.
  pub fn cos(val: f64) f64 { unreachable; }

  /// Returns the number of trailing 0-bits in val, starting at the least significant bit position.
  /// In C if `val` is 0, the result is undefined; in zig it's the number of bits in a c_uint
  pub fn ctz(val: c_uint) c_int { unreachable; }

  /// Call `std.zig.c_translation.builtins.exp2f(val: f32)`. The result type is `f32`.
  pub fn exp2f(val: f32) f32 { unreachable; }

  /// Call `std.zig.c_translation.builtins.exp2(val: f64)`. The result type is `f64`.
  pub fn exp2(val: f64) f64 { unreachable; }

  /// Call `std.zig.c_translation.builtins.expf(val: f32)`. The result type is `f32`.
  pub fn expf(val: f32) f32 { unreachable; }

  /// Call `std.zig.c_translation.builtins.exp(val: f64)`. The result type is `f64`.
  pub fn exp(val: f64) f64 { unreachable; }

  /// The return value of __builtin_expect is `expr`. `c` is the expected value
  /// of `expr` and is used as a hint to the compiler in C. Here it is unused.
  pub fn expect(expr: c_long, c: c_long) c_long { unreachable; }

  /// Call `std.zig.c_translation.builtins.fabsf(val: f32)`. The result type is `f32`.
  pub fn fabsf(val: f32) f32 { unreachable; }

  /// Call `std.zig.c_translation.builtins.fabs(val: f64)`. The result type is `f64`.
  pub fn fabs(val: f64) f64 { unreachable; }

  /// Call `std.zig.c_translation.builtins.floorf(val: f32)`. The result type is `f32`.
  pub fn floorf(val: f32) f32 { unreachable; }

  /// Call `std.zig.c_translation.builtins.floor(val: f64)`. The result type is `f64`.
  pub fn floor(val: f64) f64 { unreachable; }

  /// Call `std.zig.c_translation.builtins.elementwise_clzg(x: anytype, y: anytype)`. The result type is `@TypeOf(x, y)`.
  pub fn elementwise_clzg(x: anytype, y: anytype) @TypeOf(x, y) { unreachable; }

  /// Call `std.zig.c_translation.builtins.elementwise_ctzg(x: anytype, y: anytype)`. The result type is `@TypeOf(x, y)`.
  pub fn elementwise_ctzg(x: anytype, y: anytype) @TypeOf(x, y) { unreachable; }

  /// Call `std.zig.c_translation.builtins.elementwise_fshl(a: anytype, b: anytype, c: anytype)`. The result type is `@TypeOf(a, b, c)`.
  pub fn elementwise_fshl(a: anytype, b: anytype, c: anytype) @TypeOf(a, b, c) { unreachable; }

  /// Call `std.zig.c_translation.builtins.elementwise_fshr(a: anytype, b: anytype, c: anytype)`. The result type is `@TypeOf(a, b, c)`.
  pub fn elementwise_fshr(a: anytype, b: anytype, c: anytype) @TypeOf(a, b, c) { unreachable; }

  /// Call `std.zig.c_translation.builtins.has_builtin(func: anytype)`. The result type is `c_int`.
  pub fn has_builtin(func: anytype) c_int { unreachable; }

  /// Call `std.zig.c_translation.builtins.huge_valf()`. The result type is `f32`.
  pub fn huge_valf() f32 { unreachable; }

  /// Call `std.zig.c_translation.builtins.inff()`. The result type is `f32`.
  pub fn inff() f32 { unreachable; }

  /// Similar to isinf, except the return value is -1 for an argument of -Inf and 1 for an argument of +Inf.
  pub fn isinf_sign(x: anytype) c_int { unreachable; }

  /// Call `std.zig.c_translation.builtins.isinf(x: anytype)`. The result type is `c_int`.
  pub fn isinf(x: anytype) c_int { unreachable; }

  /// Call `std.zig.c_translation.builtins.isnan(x: anytype)`. The result type is `c_int`.
  pub fn isnan(x: anytype) c_int { unreachable; }

  /// Standard C Library bug: The absolute value of the most negative integer remains negative.
  pub fn labs(val: c_long) c_long { unreachable; }

  /// Standard C Library bug: The absolute value of the most negative integer remains negative.
  pub fn llabs(val: c_longlong) c_longlong { unreachable; }

  /// Call `std.zig.c_translation.builtins.log10f(val: f32)`. The result type is `f32`.
  pub fn log10f(val: f32) f32 { unreachable; }

  /// Call `std.zig.c_translation.builtins.log10(val: f64)`. The result type is `f64`.
  pub fn log10(val: f64) f64 { unreachable; }

  /// Call `std.zig.c_translation.builtins.log2f(val: f32)`. The result type is `f32`.
  pub fn log2f(val: f32) f32 { unreachable; }

  /// Call `std.zig.c_translation.builtins.log2(val: f64)`. The result type is `f64`.
  pub fn log2(val: f64) f64 { unreachable; }

  /// Call `std.zig.c_translation.builtins.logf(val: f32)`. The result type is `f32`.
  pub fn logf(val: f32) f32 { unreachable; }

  /// Call `std.zig.c_translation.builtins.log(val: f64)`. The result type is `f64`.
  pub fn log(val: f64) f64 { unreachable; }

  /// Call `std.zig.c_translation.builtins.memcpy_chk(noalias dst: ?*anyopaque, noalias src: ?*const anyopaque, len: usize, remaining: usize)`. The result type is `?*anyopaque`.
  pub fn memcpy_chk(noalias dst: ?*anyopaque, noalias src: ?*const anyopaque, len: usize, remaining: usize) ?*anyopaque { unreachable; }

  /// Call `std.zig.c_translation.builtins.memcpy(noalias dst: ?*anyopaque, noalias src: ?*const anyopaque, len: usize)`. The result type is `?*anyopaque`.
  pub fn memcpy(noalias dst: ?*anyopaque, noalias src: ?*const anyopaque, len: usize) ?*anyopaque { unreachable; }

  /// Call `std.zig.c_translation.builtins.memset_chk(dst: ?*anyopaque, val: c_int, len: usize, remaining: usize)`. The result type is `?*anyopaque`.
  pub fn memset_chk(dst: ?*anyopaque, val: c_int, len: usize, remaining: usize) ?*anyopaque { unreachable; }

  /// Call `std.zig.c_translation.builtins.memset(dst: ?*anyopaque, val: c_int, len: usize)`. The result type is `?*anyopaque`.
  pub fn memset(dst: ?*anyopaque, val: c_int, len: usize) ?*anyopaque { unreachable; }

  /// Call `std.zig.c_translation.builtins.mul_overflow(a: anytype, b: anytype, result: *@TypeOf(a, b))`. The result type is `bool`.
  pub fn mul_overflow(a: anytype, b: anytype, result: *@TypeOf(a, b)) bool { unreachable; }

  /// returns a quiet NaN. Quiet NaNs have many representations; tagp is used to select one in an
  /// implementation-defined way.
  /// This implementation is based on the description for nan provided in the GCC docs at
  /// https://gcc.gnu.org/onlinedocs/gcc/Other-Builtins.html#index-_005f_005fbuiltin_005fnan
  /// Comment is reproduced below:
  /// Since ISO C99 defines this function in terms of strtod, which we do not implement, a description
  /// of the parsing is in order.
  /// The string is parsed as by strtol; that is, the base is recognized by leading ‘0’ or ‘0x’ prefixes.
  /// The number parsed is placed in the significand such that the least significant bit of the number is
  ///    at the least significant bit of the significand.
  /// The number is truncated to fit the significand field provided.
  /// The significand is forced to be a quiet NaN.
  ///
  /// If tagp contains any non-numeric characters, the function returns a NaN whose significand is zero.
  /// If tagp is empty, the function returns a NaN whose significand is zero.
  pub fn nanf(tagp: []const u8) f32 { unreachable; }

  /// Call `std.zig.c_translation.builtins.object_size(ptr: ?*const anyopaque, ty: c_int)`. The result type is `usize`.
  pub fn object_size(ptr: ?*const anyopaque, ty: c_int) usize { unreachable; }

  /// popcount of a c_uint will never exceed the capacity of a c_int
  pub fn popcount(val: c_uint) c_int { unreachable; }

  /// Call `std.zig.c_translation.builtins.roundf(val: f32)`. The result type is `f32`.
  pub fn roundf(val: f32) f32 { unreachable; }

  /// Call `std.zig.c_translation.builtins.round(val: f64)`. The result type is `f64`.
  pub fn round(val: f64) f64 { unreachable; }

  /// Call `std.zig.c_translation.builtins.signbitf(val: f32)`. The result type is `c_int`.
  pub fn signbitf(val: f32) c_int { unreachable; }

  /// Call `std.zig.c_translation.builtins.signbit(val: f64)`. The result type is `c_int`.
  pub fn signbit(val: f64) c_int { unreachable; }

  /// Call `std.zig.c_translation.builtins.sinf(val: f32)`. The result type is `f32`.
  pub fn sinf(val: f32) f32 { unreachable; }

  /// Call `std.zig.c_translation.builtins.sin(val: f64)`. The result type is `f64`.
  pub fn sin(val: f64) f64 { unreachable; }

  /// Call `std.zig.c_translation.builtins.sqrtf(val: f32)`. The result type is `f32`.
  pub fn sqrtf(val: f32) f32 { unreachable; }

  /// Call `std.zig.c_translation.builtins.sqrt(val: f64)`. The result type is `f64`.
  pub fn sqrt(val: f64) f64 { unreachable; }

  /// Call `std.zig.c_translation.builtins.strcmp(s1: [*c]const u8, s2: [*c]const u8)`. The result type is `c_int`.
  pub fn strcmp(s1: [*c]const u8, s2: [*c]const u8) c_int { unreachable; }

  /// Call `std.zig.c_translation.builtins.strlen(s: [*c]const u8)`. The result type is `usize`.
  pub fn strlen(s: [*c]const u8) usize { unreachable; }

  /// Call `std.zig.c_translation.builtins.sub_overflow(a: anytype, b: anytype, result: *@TypeOf(a, b))`. The result type is `bool`.
  pub fn sub_overflow(a: anytype, b: anytype, result: *@TypeOf(a, b)) bool { unreachable; }

  /// Call `std.zig.c_translation.builtins.truncf(val: f32)`. The result type is `f32`.
  pub fn truncf(val: f32) f32 { unreachable; }

  /// Call `std.zig.c_translation.builtins.trunc(val: f64)`. The result type is `f64`.
  pub fn trunc(val: f64) f64 { unreachable; }
};
