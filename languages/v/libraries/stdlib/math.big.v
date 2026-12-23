// The `math.big` module provides arbitrary-precision signed integers and arithmetic.
module big
  // C0 in `math.big`, defined as `zero_int`.
  pub const c0
  // C1 in `math.big`, defined as `positive_integer(1)`.
  pub const c1
  // C10 in `math.big`, defined as `positive_integer(10)`.
  pub const c10
  // C11 in `math.big`, defined as `positive_integer(11)`.
  pub const c11
  // C12 in `math.big`, defined as `positive_integer(12)`.
  pub const c12
  // C13 in `math.big`, defined as `positive_integer(13)`.
  pub const c13
  // C14 in `math.big`, defined as `positive_integer(14)`.
  pub const c14
  // C15 in `math.big`, defined as `positive_integer(15)`.
  pub const c15
  // C16 in `math.big`, defined as `positive_integer(16)`.
  pub const c16
  // C17 in `math.big`, defined as `positive_integer(17)`.
  pub const c17
  // C18 in `math.big`, defined as `positive_integer(18)`.
  pub const c18
  // C19 in `math.big`, defined as `positive_integer(19)`.
  pub const c19
  // C2 in `math.big`, defined as `positive_integer(2)`.
  pub const c2
  // C20 in `math.big`, defined as `positive_integer(20)`.
  pub const c20
  // C3 in `math.big`, defined as `positive_integer(3)`.
  pub const c3
  // C4 in `math.big`, defined as `positive_integer(4)`.
  pub const c4
  // C5 in `math.big`, defined as `positive_integer(5)`.
  pub const c5
  // C6 in `math.big`, defined as `positive_integer(6)`.
  pub const c6
  // C7 in `math.big`, defined as `positive_integer(7)`.
  pub const c7
  // C8 in `math.big`, defined as `positive_integer(8)`.
  pub const c8
  // C9 in `math.big`, defined as `positive_integer(9)`.
  pub const c9

  // vfmt on
  // 60bits
  pub const digit_bits
  // One int in `math.big`, defined as `positive_integer(1)`.
  pub const one_int
  // Three int in `math.big`, defined as `positive_integer(3)`.
  pub const three_int
  // Two int in `math.big`, defined as `positive_integer(2)`.
  pub const two_int
  // Zero int constant used by `math.big`. Refer to the named constant so the value follows the selected target.
  pub const zero_int

  // abs returns the absolute value of the integer `a`.
  pub fn (s Integer) abs() Integer

  // abs_cmp returns the result of comparing the magnitudes of the integers `a` and `b`.
  // It returns a negative int if `|a| < |b|`, 0 if `|a| == |b|`, and a positive int if `|a| > |b|`.
  pub fn (s Integer) abs_cmp(b Integer) int

  // big_mod_pow returns `base` raised to the non-negative `exponent`,
  // reduced into [0, |modulus|). A modulus of zero or absolute value one returns zero.
  pub fn (s Integer) big_mod_pow(exponent Integer, modulus Integer) !Integer

  // bin_str returns the binary string representation of the integer `a`.
  pub fn (s Integer) bin_str() string

  // bit_len returns the number of bits required to represent the integer `a`.
  pub fn (s Integer) bit_len() int

  // bitwise_and returns the "bitwise and" of the integers `|a|` and `|b|`.
  //
  // Note: both operands are treated as absolute values.
  pub fn (s Integer) bitwise_and(b Integer) Integer

  // bitwise_com returns "bitwise complement" of integer `a`.
  //
  // Note: this function consider the sign of the input.
  pub fn (s Integer) bitwise_com() Integer

  // bitwise_not returns the "bitwise not" of the integer `|a|`.
  //
  // Note: the integer is treated as an absolute value.
  pub fn (s Integer) bitwise_not() Integer

  // bitwise_or returns the "bitwise or" of the integers `|a|` and `|b|`.
  //
  // Note: both operands are treated as absolute values.
  pub fn (s Integer) bitwise_or(b Integer) Integer

  // bitwise_xor returns the "bitwise exclusive or" of the integers `|a|` and `|b|`.
  //
  // Note: both operands are treated as absolute values.
  pub fn (s Integer) bitwise_xor(b Integer) Integer

  // bytes returns the a byte representation of the integer a, along with the signum int.
  // NOTE: The byte array returned is in big endian order.
  pub fn (s Integer) bytes() ([]u8, int)

  // dec decrements `a` by 1 in place.
  pub fn (s Integer) dec()

  // div_checked returns the quotient of `dividend` divided by `divisor`
  // or an error if `divisor == 0`.
  pub fn (s Integer) div_checked(divisor Integer) !Integer

  // div_mod returns the quotient and remainder from the division of the integers `dividend`
  // divided by `divisor`.
  //
  // WARNING: this method will panic if `divisor == 0`. Refer to div_mod_checked for a safer version.
  pub fn (s Integer) div_mod(divisor Integer) (Integer, Integer)

  // div_mod_checked returns the quotient and remainder from the division of the integers `dividend`
  // divided by `divisor`. An error is returned if `divisor == 0`.
  pub fn (s Integer) div_mod_checked(divisor Integer) !(Integer, Integer)

  // factorial returns the factorial of the integer `a`.
  pub fn (s Integer) factorial() Integer

  // from_json_number implements a custom decoder for json2
  pub fn (s Integer) from_json_number(raw_number string) !

  // gcd returns the greatest common divisor of the two integers `a` and `b`.
  pub fn (s Integer) gcd(b Integer) Integer

  // gcd_binary returns the greatest common divisor of the two integers `a` and `b`.
  // Note that gcd_binary is faster than gcd_euclid, for large integers (over 8 bytes long).
  // Inspired by the 2013-christmas-special by D. Lemire & R. Corderoy https://en.algorithmica.org/hpc/analyzing-performance/gcd/
  // For more information, refer to the Wikipedia article: https://en.wikipedia.org/wiki/Binary_GCD_algorithm
  // Discussion and further information: https://lemire.me/blog/2013/12/26/fastest-way-to-compute-the-greatest-common-divisor/
  pub fn (s Integer) gcd_binary(b Integer) Integer

  // gcd_euclid returns the greatest common divisor of the two integers `a` and `b`.
  // Note that gcd_euclid is faster than gcd_binary, for very-small-integers up to 8-byte/u64.
  pub fn (s Integer) gcd_euclid(b Integer) Integer

  // get_bit checks whether the bit at the given index is set in the infinite
  // two's-complement representation. Negative integers have set bits above their magnitude.
  pub fn (s Integer) get_bit(i u32) bool

  // hex returns the hexadecimal string representation of the integer `a`.
  pub fn (s Integer) hex() string

  // inc increments `a` by 1 in place.
  pub fn (s Integer) inc()

  // int returns the integer value of the integer `a`.
  // NOTE: This may cause loss of precision.
  pub fn (s Integer) int() int

  // is_odd returns true if the integer `x` is odd, therefore an integer of the form `2k + 1`.
  // An input of 0 returns false.
  pub fn (s Integer) is_odd() bool

  // is_power_of_2 returns true when the integer `x` satisfies `2^n`, where `n >= 0`
  pub fn (s Integer) is_power_of_2() bool

  // is_probably_prime reports whether `x` is prime, with a probability of a
  // composite being misreported below `1 / 4^rounds`.
  //
  // The test is deterministic for `x` below 3317044064679887385961981, where a
  // fixed set of bases is provably sufficient, and probabilistic above it.
  // Passing `rounds <= 0` selects a sane default (40 rounds, the value used for
  // key generation in most cryptographic libraries).
  //
  // Note that a `true` result is a statement of probability, not certainty.
  // Do not use this to validate an attacker-supplied modulus without also
  // checking the surrounding protocol.
  // If the system entropy source fails, this form fails closed with `false`;
  // use `is_probably_prime_checked` when the caller must distinguish that error.
  pub fn (s Integer) is_probably_prime(rounds int) bool

  // is_probably_prime_checked is the fallible form of `is_probably_prime`. It
  // returns an error if the operating system cannot provide entropy for random
  // Miller-Rabin witnesses. Values inside the deterministic range need no entropy.
  pub fn (s Integer) is_probably_prime_checked(rounds int) !bool

  // isqrt returns the closest integer square root of the integer `a`.
  //
  // WARNING: this method will panic if `a < 0`. Refer to isqrt_checked for a safer version.
  pub fn (s Integer) isqrt() Integer

  // isqrt returns the closest integer square root of the integer `a`.
  // An error is returned if `a < 0`.
  pub fn (s Integer) isqrt_checked() !Integer

  // left_shift returns the integer `a` shifted left by `amount` bits.
  pub fn (s Integer) left_shift(amount u32) Integer

  // mod_checked returns the remainder of `dividend` divided by `divisor`
  // or an error if `divisor == 0`.
  pub fn (s Integer) mod_checked(divisor Integer) !Integer

  // modulo_euclid returns the result of mathematical modulus.
  // The result is always non-negative for positive `divisor`.
  //
  // WARNING: this method will panic if `divisor == 0`.
  pub fn (s Integer) mod_euclid(divisor Integer) Integer

  // mod_euclid_checked returns the result of mathematical modulus.
  // The result is always non-negative for positive `divisor`
  // or an error if `divisor == 0`.
  pub fn (s Integer) mod_euclid_checked(divisor Integer) !Integer

  // mod_inverse calculates the multiplicative inverse of the integer `a` in the ring `ℤ/nℤ`.
  // Therefore, the return value `x` satisfies `a * x == 1 (mod m)`.
  // An error is returned if `a` and `n` are not relatively prime, i.e. `gcd(a, n) != 1` or
  // if n <= 1. The inverse is reduced into [0, n), including for negative `a`.
  pub fn (s Integer) mod_inverse(n Integer) !Integer

  // mod_pow returns `base` raised to the u64 `exponent`, reduced into [0, |modulus|).
  // WARNING: this method will panic if `modulus == 0`.
  pub fn (s Integer) mod_pow(exponent u64, modulus Integer) Integer

  // neg returns the result of negation of the integer `a`.
  pub fn (s Integer) neg() Integer

  // pow returns the integer `base` raised to the power of the u32 `exponent`.
  pub fn (s Integer) pow(exponent u32) Integer

  // radix_str returns the string representation of the integer `a` in the specified radix.
  pub fn (s Integer) radix_str(radix u32) string

  // right_shift returns the integer `a` shifted right by `amount` bits.
  pub fn (s Integer) right_shift(amount u32) Integer

  // set_bit sets the bit at the given index to the given value.
  pub fn (s Integer) set_bit(i u32, value bool)

  // str returns the decimal string representation of the integer `a`.
  pub fn (s Integer) str() string

  // to_json implements a custom encoder for json2
  pub fn (s Integer) to_json() string

  // integer_from_bytes creates a new `big.Integer` from the given byte array.
  // By default, positive integers are assumed.
  // If you want a negative integer, use in the following manner:
  // `value := big.integer_from_bytes(bytes, signum: -1)`
  pub fn integer_from_bytes(oinput []u8, config IntegerConfig) Integer

  // integer_from_i64 creates a new `big.Integer` from the given i64 value.
  pub fn integer_from_i64(value i64) Integer

  // integer_from_int creates a new `big.Integer` from the given int value.
  pub fn integer_from_int(value int) Integer

  // integer_from_radix creates a new `big.Integer` from the given string and radix.
  // A leading sign is allowed, but at least one valid digit is required.
  pub fn integer_from_radix(all_characters string, radix u32) !Integer

  // integer_from_string creates a new `big.Integer` from the decimal digits specified in the given string.
  // For other bases, use `big.integer_from_radix` instead.
  // Empty strings and a sign without digits return an error.
  pub fn integer_from_string(characters string) !Integer

  // integer_from_u32 creates a new `big.Integer` from the given u32 value.
  pub fn integer_from_u32(value u32) Integer

  // integer_from_u64 creates a new `big.Integer` from the given u64 value.
  pub fn integer_from_u64(value u64) Integer

  // jacobi returns the Jacobi symbol `(a / n)`, which is +1, -1 or 0.
  // `n` must be positive and odd.
  pub fn jacobi(a Integer, n Integer) int

  // big.Integer
  // -----------
  // It has the following properties:
  // 1. Every "digit" is an integer in the range [0, 2^digit_bits-1).
  // 2. The signum can be one of three values: -1, 0, +1 for
  // 		negative, zero, and positive values, respectively.
  // 3. There should be no leading zeros in the digit array.
  // 4. The digits are stored in little endian format, that is,
  // 		the digits with a lower positional value (towards the right
  // 		when represented as a string) have a lower index, and vice versa.
  // 5. zero's signum is zero, digits.len = 0
  pub struct Integer {
  pub:
    // Whether `Integer` is const. Example initializer: `is_const: true`. Used by `big_mod_pow()`.
    is_const bool
    // Signum of `Integer`. Example initializer: `signum: 1`. Used by `abs()` and `neg()`.
    signum int
  }
  // Options for integer in `math.big`. Pass to `big.integer_from_bytes()`.
  pub struct IntegerConfig {
  pub:

    // Defaults to `1` when omitted from the `IntegerConfig` initializer.
    signum int
  }
