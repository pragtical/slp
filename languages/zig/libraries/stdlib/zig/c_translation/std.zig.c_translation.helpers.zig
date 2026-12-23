const std = @import("std");

/// Access `std.zig.c_translation.helpers` after `const std = @import("std");`.
pub const helpers = struct {

  /// "Usual arithmetic conversions" from C11 standard 6.3.1.8
  pub fn ArithmeticConversion(comptime A: type, comptime B: type) type { unreachable; }

  /// Constructs a [*c] pointer with the const and volatile annotations
  /// from SelfType for pointing to a C flexible array of ElementType.
  pub fn FlexibleArrayType(comptime SelfType: type, comptime ElementType: type) type { unreachable; }

  /// Promote the type of an integer literal until it fits as C would.
  pub fn promoteIntLiteral(comptime SuffixType: type, comptime number: comptime_int, comptime base: CIntLiteralBase) PromoteIntLiteralReturnType(SuffixType, number, base) { unreachable; }

  /// Convert from clang __builtin_shufflevector index to Zig @shuffle index
  /// clang requires __builtin_shufflevector index arguments to be integer constants.
  /// negative values for `this_index` indicate "don't care".
  /// clang enforces that `this_index` is less than the total number of vector elements
  /// See https://ziglang.org/documentation/master/#shuffle
  /// See https://clang.llvm.org/docs/LanguageExtensions.html#langext-builtin-shufflevector
  pub fn shuffleVectorIndex(comptime this_index: c_int, comptime source_vector_len: usize) i32 { unreachable; }

  /// C `%` operator for signed integers
  /// C standard states: "If the quotient a/b is representable, the expression (a/b)*b + a%b shall equal a"
  /// The quotient is not representable if denominator is zero, or if numerator is the minimum integer for
  /// the type and denominator is -1. C has undefined behavior for those two cases; this function has safety
  /// checked undefined behavior
  pub fn signedRemainder(numerator: anytype, denominator: anytype) @TypeOf(numerator, denominator) { unreachable; }

  /// Given a type and value, cast the value to the type as c would.
  pub fn cast(comptime DestType: type, target: anytype) DestType { unreachable; }

  /// Given a value returns its size as C's sizeof operator would.
  pub fn sizeof(target: anytype) usize { unreachable; }

  /// Call `std.zig.c_translation.helpers.div(a: anytype, b: anytype)`. The result type is `ArithmeticConversion(@TypeOf(a), @TypeOf(b))`.
  pub fn div(a: anytype, b: anytype) ArithmeticConversion(@TypeOf(a), @TypeOf(b)) { unreachable; }

  /// Call `std.zig.c_translation.helpers.rem(a: anytype, b: anytype)`. The result type is `ArithmeticConversion(@TypeOf(a), @TypeOf(b))`.
  pub fn rem(a: anytype, b: anytype) ArithmeticConversion(@TypeOf(a), @TypeOf(b)) { unreachable; }

  /// A 2-argument function-like macro defined as #define FOO(A, B) (A)(B)
  /// could be either: cast B to A, or call A with the value B.
  pub fn CAST_OR_CALL(a: anytype, b: anytype) switch (@typeInfo(@TypeOf(a))) { unreachable; }

  /// Call `std.zig.c_translation.helpers.DISCARD(x: anytype)`. The result type is `void`.
  pub fn DISCARD(x: anytype) void { unreachable; }

  /// Call `std.zig.c_translation.helpers.F_SUFFIX(comptime f: comptime_float)`. The result type is `f32`.
  pub fn F_SUFFIX(comptime f: comptime_float) f32 { unreachable; }

  /// Call `std.zig.c_translation.helpers.L_SUFFIX(comptime number: anytype)`. The result type is `L_SUFFIX_ReturnType(number)`.
  pub fn L_SUFFIX(comptime number: anytype) L_SUFFIX_ReturnType(number) { unreachable; }

  /// Call `std.zig.c_translation.helpers.LL_SUFFIX(comptime n: comptime_int)`. The result type is `@TypeOf(promoteIntLiteral(c_longlong, n, .decimal))`.
  pub fn LL_SUFFIX(comptime n: comptime_int) @TypeOf(promoteIntLiteral(c_longlong, n, .decimal)) { unreachable; }

  /// Call `std.zig.c_translation.helpers.U_SUFFIX(comptime n: comptime_int)`. The result type is `@TypeOf(promoteIntLiteral(c_uint, n, .decimal))`.
  pub fn U_SUFFIX(comptime n: comptime_int) @TypeOf(promoteIntLiteral(c_uint, n, .decimal)) { unreachable; }

  /// Call `std.zig.c_translation.helpers.UL_SUFFIX(comptime n: comptime_int)`. The result type is `@TypeOf(promoteIntLiteral(c_ulong, n, .decimal))`.
  pub fn UL_SUFFIX(comptime n: comptime_int) @TypeOf(promoteIntLiteral(c_ulong, n, .decimal)) { unreachable; }

  /// Call `std.zig.c_translation.helpers.ULL_SUFFIX(comptime n: comptime_int)`. The result type is `@TypeOf(promoteIntLiteral(c_ulonglong, n, .decimal))`.
  pub fn ULL_SUFFIX(comptime n: comptime_int) @TypeOf(promoteIntLiteral(c_ulonglong, n, .decimal)) { unreachable; }

  /// Call `std.zig.c_translation.helpers.WL_CONTAINER_OF(ptr: anytype, sample: anytype, comptime member: []const u8)`. The result type is `@TypeOf(sample)`.
  pub fn WL_CONTAINER_OF(ptr: anytype, sample: anytype, comptime member: []const u8) @TypeOf(sample) { unreachable; }
};
