const std = @import("std");

/// Finite-field arithmetic.
pub const ff = struct {

  /// Value is too large for the destination.
  pub const OverflowError = error{Overflow};

  /// Invalid modulus. Modulus must be odd.
  pub const InvalidModulusError = error{ EvenModulus, ModulusTooSmall };

  /// Exponentiation with a null exponent.
  /// Exponentiation in cryptographic protocols is almost always a sign of a bug which can lead to trivial attacks.
  /// Therefore, this module returns an error when a null exponent is encountered, encouraging applications to handle this case explicitly.
  pub const NullExponentError = error{NullExponent};

  /// Invalid field element for the given modulus.
  pub const FieldElementError = error{NonCanonical};

  /// Invalid representation (Montgomery vs non-Montgomery domain.)
  pub const RepresentationError = error{UnexpectedRepresentation};

  /// Use `std.crypto.ff.DivisionByZeroError` from `std.crypto.ff`. Defined as `error{DivisionByZero}`.
  pub const DivisionByZeroError = error{DivisionByZero};

  /// The set of all possible errors `std.crypto.ff` functions can return.
  pub const Error = OverflowError || InvalidModulusError || NullExponentError || FieldElementError || RepresentationError || DivisionByZeroError;

  /// An unsigned big integer with a fixed maximum size (`max_bits`), suitable for cryptographic operations.
  /// Storage rounds up to whole limbs and can hold up to `capacity_bits` bits.
  /// Unless side-channels mitigations are explicitly disabled, operations are designed to be constant-time.
  pub fn Uint(comptime max_bits: comptime_int) type { unreachable; }

  /// A modulus, defining a finite field.
  /// All operations within the field are performed modulo this modulus, without heap allocations.
  /// `max_bits` represents the number of bits in the maximum value the modulus can be set to.
  pub fn Modulus(comptime max_bits: comptime_int) type { unreachable; }
};
