// `math.decimal` provides arbitrary-precision fixed-point decimal arithmetic. It stores values as an integer coefficient plus a decimal scale, so addition, subtraction, and multiplication stay exact.
module decimal

  // default_division_precision is the number of digits after the decimal point
  // used by the `/` operator.
  pub const default_division_precision

  // zero is the canonical zero value for Decimal.
  pub const zero

  // RoundingMode selects how `round` and `div` treat the digits they discard.
  pub enum RoundingMode

  // abs returns the absolute value of `d`.
  pub fn (s Decimal) abs() Decimal

  // coefficient returns the integer coefficient stored by `d`.
  pub fn (s Decimal) coefficient() big.Integer

  // div divides `dividend` by `divisor` and rounds the quotient to exactly
  // `precision` digits after the decimal point using `mode`.
  pub fn (s Decimal) div(divisor Decimal, precision int, mode RoundingMode) !Decimal

  // div_euclid returns the Euclidean quotient of `dividend` and `divisor`. With
  // `mod_euclid` it satisfies
  // `dividend == dividend.div_euclid(divisor) * divisor + dividend.mod_euclid(divisor)`.
  pub fn (s Decimal) div_euclid(divisor Decimal) !Decimal

  // div_prec divides `dividend` by `divisor` and rounds half up to exactly
  // `precision` digits after the decimal point.
  pub fn (s Decimal) div_prec(divisor Decimal, precision int) !Decimal

  // floor_div returns the quotient of `dividend` and `divisor` rounded towards
  // negative infinity. With `floor_mod` it satisfies
  // `dividend == dividend.floor_div(divisor) * divisor + dividend.floor_mod(divisor)`.
  pub fn (s Decimal) floor_div(divisor Decimal) !Decimal

  // floor_mod returns the remainder of dividing `dividend` by `divisor` with the
  // quotient rounded towards negative infinity. Like `math.floor_mod`, the result
  // takes the sign of `divisor`: `-7.5 floor_mod 2` is `0.5`.
  pub fn (s Decimal) floor_mod(divisor Decimal) !Decimal

  // from_json_number implements a custom decoder for json2.
  // It parses `raw_number` like `from_string`, so the digits after the decimal
  // point set the scale. A JSON5 hexadecimal integer such as `0x1F` or `-0x1F`
  // has scale 0.
  pub fn (s Decimal) from_json_number(raw_number string) !

  // from_json_string implements a custom decoder for json2, for values sent as
  // JSON strings such as `"19.99"`. `raw_string` must have the syntax of a JSON
  // number: no surrounding whitespace, no leading `+` sign, and digits on both sides of
  // a decimal point.
  pub fn (s Decimal) from_json_string(raw_string string) !

  // is_zero returns true when `d == 0`.
  pub fn (s Decimal) is_zero() bool

  // mod_euclid returns the Euclidean remainder of dividing `dividend` by
  // `divisor`. Like `big.Integer.mod_euclid`, the result is never negative and
  // is smaller than `|divisor|`: `-7.5 mod_euclid -2` is `0.5`.
  pub fn (s Decimal) mod_euclid(divisor Decimal) !Decimal

  // neg returns the negated value of `d`.
  pub fn (s Decimal) neg() Decimal

  // normalize returns `d` with trailing coefficient zeros removed and its scale
  // reduced accordingly. Its numeric value and string representation do not change.
  pub fn (s Decimal) normalize() Decimal

  // rem returns the remainder of dividing `dividend` by `divisor` with the
  // quotient truncated towards zero. Like `%` on V integers, the result takes
  // the sign of `dividend`: `-7.5 rem 2` is `-1.5`. Its scale is the larger of
  // the two scales.
  pub fn (s Decimal) rem(divisor Decimal) !Decimal

  // round returns `d` rounded to exactly `precision` digits after the decimal
  // point using `mode`. A value with fewer digits is padded in its stored
  // coefficient, so `1.5` rounded to 3 places has coefficient 1500 and scale 3.
  pub fn (s Decimal) round(precision int, mode RoundingMode) !Decimal

  // scale returns the number of decimal places stored by `d`.
  pub fn (s Decimal) scale() int

  // sign returns -1, 0 or 1 when `d` is negative, zero or positive.
  pub fn (s Decimal) sign() int

  // str returns `d` in plain decimal notation without trailing fractional zeros.
  // It does not change the stored coefficient or scale.
  pub fn (s Decimal) str() string

  // str_fixed returns `d` rounded half up (ties away from zero) with exactly
  // `precision` digits after the decimal point. Negative precision returns an error.
  pub fn (s Decimal) str_fixed(precision int) !string

  // to_json implements a custom encoder for json2. It writes `d` as a JSON number
  // in plain decimal notation and keeps the stored scale, so `10.50` encodes as
  // `10.50` and decodes back to the same coefficient and scale.
  pub fn (s Decimal) to_json() string

  // to_minor_units returns `d` as an amount in units of `10^-precision`, so
  // `19.99` with precision 2 is `1999`. It returns an error when `d` has more
  // than `precision` digits after the decimal point, not counting trailing
  // zeros (round it first), or when the amount does not fit in an i64.
  pub fn (s Decimal) to_minor_units(precision int) !i64

  // from_i64 creates a decimal from an i64.
  pub fn from_i64(value i64) Decimal

  // from_int creates a decimal from an int.
  pub fn from_int(value int) Decimal

  // from_minor_units creates a decimal from an amount in units of `10^-precision`,
  // so `from_minor_units(1999, 2)` is `19.99`. The stored scale is `precision`.
  pub fn from_minor_units(units i64, precision int) !Decimal

  // from_string parses a decimal string with an optional base-10 exponent.
  // Exponents from -100 to 100 are supported; larger magnitudes return an error.
  // The digits after the decimal point set the scale, so `5.00` keeps scale 2;
  // an exponent shifts it, so `1.50e1` stores coefficient 150 and scale 1.
  pub fn from_string(input string) !Decimal

  // from_u64 creates a decimal from a u64.
  pub fn from_u64(value u64) Decimal

  // max returns the larger of `a` and `b`, or `a` when they are equal.
  pub fn max(a Decimal, b Decimal) Decimal

  // min returns the smaller of `a` and `b`, or `a` when they are equal.
  pub fn min(a Decimal, b Decimal) Decimal

  // new creates a decimal from `coefficient * 10^-scale` and keeps `scale`, so
  // `new(500, 2)` stores coefficient 500 and scale 2.
  pub fn new(coefficient big.Integer, scale int) Decimal

  // Decimal represents an arbitrary-precision fixed-point decimal value.
  // Its numeric value is `coefficient * 10^-scale`.
  pub struct Decimal {
  }
