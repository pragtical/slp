const std = @import("std");

/// The engines provided here should be initialized from an external source.
/// Be sure to use a CSPRNG when required, otherwise using a normal PRNG will
/// be faster and use substantially less stack space.
pub const Random = struct {

  /// Fast unbiased random numbers.
  pub const DefaultPrng = Xoshiro256;

  /// Cryptographically secure random numbers.
  pub const DefaultCsprng = ChaCha;

  /// The `std.Random.IoSource` struct in `std.Random`.
  pub const IoSource = struct {

    /// Field of `std.Random.IoSource` with type `std.Io`.
    io: std.Io,

    /// Call `std.Random.IoSource.interface(this: *const @This())`. The result type is `std.Random`.
    pub fn interface(this: *const @This()) std.Random { unreachable; }
  };

  /// Call `std.Random.init(pointer: anytype, comptime fillFn: fn (ptr: @TypeOf(pointer), buf: []u8) void)`. The result type is `Random`.
  pub fn init(pointer: anytype, comptime fillFn: fn (ptr: @TypeOf(pointer), buf: []u8) void) Random { unreachable; }

  /// Read random bytes into the specified buffer until full.
  pub fn bytes(r: Random, buf: []u8) void { unreachable; }

  /// Call `std.Random.array(r: Random, comptime E: type, comptime N: usize)`. The result type is `[N]E`.
  pub fn array(r: Random, comptime E: type, comptime N: usize) [N]E { unreachable; }

  /// Call `std.Random.boolean(r: Random)`. The result type is `bool`.
  pub fn boolean(r: Random) bool { unreachable; }

  /// Returns a random value from an enum, evenly distributed.
  ///
  /// Note that this will not yield consistent results across all targets
  /// due to dependence on the representation of `usize` as an index.
  /// See `enumValueWithIndex` for further commentary.
  pub fn enumValue(r: Random, comptime EnumType: type) EnumType { unreachable; }

  /// Returns a random value from an enum, evenly distributed.
  ///
  /// An index into an array of all named values is generated using the
  /// specified `Index` type to determine the return value.
  /// This allows for results to be independent of `usize` representation.
  ///
  /// Prefer `enumValue` if this isn't important.
  ///
  /// See `uintLessThan`, which this function uses in most cases,
  /// for commentary on the runtime of this function.
  pub fn enumValueWithIndex(r: Random, comptime EnumType: type, comptime Index: type) EnumType { unreachable; }

  /// Returns a random int `i` such that `minInt(T) <= i <= maxInt(T)`.
  /// `i` is evenly distributed.
  pub fn int(r: Random, comptime T: type) T { unreachable; }

  /// Constant-time implementation off `uintLessThan`.
  /// The results of this function may be biased.
  pub fn uintLessThanBiased(r: Random, comptime T: type, less_than: T) T { unreachable; }

  /// Returns an evenly distributed random unsigned integer `0 <= i < less_than`.
  /// This function assumes that the underlying `fillFn` produces evenly distributed values.
  /// Within this assumption, the runtime of this function is exponentially distributed.
  /// If `fillFn` were backed by a true random generator,
  /// the runtime of this function would technically be unbounded.
  /// However, if `fillFn` is backed by any evenly distributed pseudo random number generator,
  /// this function is guaranteed to return.
  /// If you need deterministic runtime bounds, use `uintLessThanBiased`.
  pub fn uintLessThan(r: Random, comptime T: type, less_than: T) T { unreachable; }

  /// Constant-time implementation off `uintAtMost`.
  /// The results of this function may be biased.
  pub fn uintAtMostBiased(r: Random, comptime T: type, at_most: T) T { unreachable; }

  /// Returns an evenly distributed random unsigned integer `0 <= i <= at_most`.
  /// See `uintLessThan`, which this function uses in most cases,
  /// for commentary on the runtime of this function.
  pub fn uintAtMost(r: Random, comptime T: type, at_most: T) T { unreachable; }

  /// Constant-time implementation off `intRangeLessThan`.
  /// The results of this function may be biased.
  pub fn intRangeLessThanBiased(r: Random, comptime T: type, at_least: T, less_than: T) T { unreachable; }

  /// Returns an evenly distributed random integer `at_least <= i < less_than`.
  /// See `uintLessThan`, which this function uses in most cases,
  /// for commentary on the runtime of this function.
  pub fn intRangeLessThan(r: Random, comptime T: type, at_least: T, less_than: T) T { unreachable; }

  /// Constant-time implementation off `intRangeAtMostBiased`.
  /// The results of this function may be biased.
  pub fn intRangeAtMostBiased(r: Random, comptime T: type, at_least: T, at_most: T) T { unreachable; }

  /// Returns an evenly distributed random integer `at_least <= i <= at_most`.
  /// See `uintLessThan`, which this function uses in most cases,
  /// for commentary on the runtime of this function.
  pub fn intRangeAtMost(r: Random, comptime T: type, at_least: T, at_most: T) T { unreachable; }

  /// Return a floating point value evenly distributed in the range [0, 1).
  pub fn float(r: Random, comptime T: type) T { unreachable; }

  /// Return a floating point value normally distributed with mean = 0, stddev = 1.
  ///
  /// To use different parameters, use: floatNorm(...) * desiredStddev + desiredMean.
  pub fn floatNorm(r: Random, comptime T: type) T { unreachable; }

  /// Return an exponentially distributed float with a rate parameter of 1.
  ///
  /// To use a different rate parameter, use: floatExp(...) / desiredRate.
  pub fn floatExp(r: Random, comptime T: type) T { unreachable; }

  /// Shuffle a slice into a random order.
  ///
  /// Note that this will not yield consistent results across all targets
  /// due to dependence on the representation of `usize` as an index.
  /// See `shuffleWithIndex` for further commentary.
  pub fn shuffle(r: Random, comptime T: type, buf: []T) void { unreachable; }

  /// Shuffle a slice into a random order, using an index of a
  /// specified type to maintain distribution across targets.
  /// Asserts the index type can represent `buf.len`.
  ///
  /// Indexes into the slice are generated using the specified `Index`
  /// type, which determines distribution properties. This allows for
  /// results to be independent of `usize` representation.
  ///
  /// Prefer `shuffle` if this isn't important.
  ///
  /// See `intRangeLessThan`, which this function uses,
  /// for commentary on the runtime of this function.
  pub fn shuffleWithIndex(r: Random, comptime T: type, buf: []T, comptime Index: type) void { unreachable; }

  /// Randomly selects an index into `proportions`, where the likelihood of each
  /// index is weighted by that proportion.
  /// It is more likely for the index of the last proportion to be returned
  /// than the index of the first proportion in the slice, and vice versa.
  ///
  /// This is useful for selecting an item from a slice where weights are not equal.
  /// `T` must be a numeric type capable of holding the sum of `proportions`.
  pub fn weightedIndex(r: Random, comptime T: type, proportions: []const T) usize { unreachable; }

  /// Convert a random integer 0 <= random_int <= maxValue(T),
  /// into an integer 0 <= result < less_than.
  /// This function introduces a minor bias.
  pub fn limitRangeBiased(comptime T: type, random_int: T, less_than: T) T { unreachable; }
};
