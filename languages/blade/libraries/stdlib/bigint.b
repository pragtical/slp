import bigint

/**
 * BigInt class represent integer values which are too high or too low
 * to be represented by the number primitive. They behave just like
 * numbers and implement all numeric operators except the unsigned right
 * shift (>>>). For this reason, they work in all contexts that numbers
 * can be used. For example, the following code is completely valid:
 *
 * ```blade-repl
 * %> import bigint
 * %>
 * %> abs(bigint('-450'))
 * '<BigInt v=450>'
 * ```
 *
 * As said earlier, BigInt defines arithemetic operations.
 *
 * ```blade-repl
 * %> bigint('72672676789679863767863976783') * bigint('3679687870387890379')
 * '<BigInt v=267412767291604568032754996823951848184805070757>'
 * ```
 *
 * Even bitwise operations
 *
 * ```blade-repl
 * %> bigint('72672676789679863767863976783') & bigint('3679687870387890379')
 * '<BigInt v=72128620998467659>'
 * ```
 *
 * While this class exports a lot of functions, it is preferred that the
 * arithemetic operators be used more as they mask the underlying naunces and
 * will feel and look more natural.
 *
 * @printable
 * @serializable
 * @numeric
 */
class BigInt {

  /**
   * Import `bigint` and use `bigint.wordSize`.
   */
  var wordSize

  /**
   * Import `bigint` and use `instance.BigInt(number, base, endian)`.
   * @constructor
   */
  BigInt(number, base, endian) {}

  /**
   * Import `bigint` and use `instance.isBigInt(num)`.
   */
  static isBigInt(num) {}

  /**
   * Import `bigint` and use `instance.max(left, right)`.
   */
  static max(left, right) {}

  /**
   * Import `bigint` and use `instance.min(left, right)`.
   */
  static min(left, right) {}

  /**
   * Import `bigint` and use `instance.copy(dest)`.
   */
  copy(dest) {}

  /**
   * Clones the BigInt into a new instance
   *
   * @returns [[bigint.BigInt]]
   */
  clone() {}

  /**
   * Import `bigint` and use `instance.strip()`.
   */
  strip() {}

  /**
   * Import `bigint` and use `instance.normSign()`.
   */
  normSign() {}

  /**
   * Convert the number to a string in the given base padded with
   * the given number of zeroes. If the base is omitted or nil, a
   * default value of `10` will be set and if the padding is
   * omitted or nil, it will be ignored altogether.
   *
   * @param {number} base: Default = `10`
   * @param {number} padding: Default = `1`
   * @returns string
   */
  toString(base, padding) {}

  /**
   * Converts the BigInt to a standard Blade number which has a
   * precision of up to limited to 53 bits.
   *
   * @return number
   */
  toNumber() {}

  /**
   * Converts to number to a Json compatible hex string.
   *
   * @returns string
   */
  toJSON() {}

  /**
   * Converts the number to a byte list and optionally zero pad
   * to length; throwing if already exceeding.
   *
   * @param {string} endian: One of `le` or `be`
   * @param {number} length
   * @returns list
   */
  toList(endian, length) {}

  /**
   * Returns the number of bits occupied by the bigint
   *
   * @returns number
   */
  bitLength() {}

  /**
   * Returns number of less-significant consequent zero bits
   * (example: 1010000 has 4 zero bits)
   *
   * @returns number
   */
  zeroBits() {}

  /**
   * Returns the number of bytes occupied by the bigint
   *
   * @returns number
   */
  byteLength() {}

  /**
   * Converts the number to two's complement representation of the given bit _width_.
   *
   * @param number width
   * @returns [[bigint.BigInt]]
   */
  toTwos(width) {}

  /**
   * Convert from two's complement representation in the give _width_ to a BigInt number.
   *
   * @param number width
   * @returns [[bigint.BigInt]]
   */
  fromTwos(width) {}

  /**
   * Returns `true` if the number is negative, returns `false` otherwise.
   *
   * @returns bool
   */
  isNeg() {}

  /**
   * Negates the sign on the number.
   *
   * @returns [[bigint.BigInt]]
   */
  neg() {}

  /**
   * The in-place version of [[bigint.BigInt.neg]]
   */
  ineg() {}

  /**
   * The in-place and unsigned version of [[bigint.BigInt.or_]]
   *
   * @returns self
   */
  iuor(num) {}

  /**
   * The in-place version of [[bigint.BigInt.or_]]
   *
   * @returns self
   */
  ior(num) {}

  /**
   * Performs a bitwise OR operation on the number and the given one.
   *
   * @param [[bigint.BigInt]] num
   * @returns [[bigint.BigInt]]
   */
  or_(num) {}

  /**
   * The unsigned version of [[bigint.BigInt.or_]]
   */
  uor(num) {}

  /**
   * The in-place and unsigned version of [[bigint.BigInt.and_]]
   *
   * @returns self
   */
  iuand(num) {}

  /**
   * The in-place version of [[bigint.BigInt.and_]]
   *
   * @returns self
   */
  iand(num) {}

  /**
   * Performs a bitwise AND operation on the number and the given one.
   *
   * @param [[bigint.BigInt]] num
   * @returns [[bigint.BigInt]]
   */
  and_(num) {}

  /**
   * The unsigned version of [[bigint.BigInt.and_]]
   */
  uand(num) {}

  /**
   * The in-place and unsigned version of [[bigint.BigInt.xor]]
   *
   * @returns self
   */
  iuxor(num) {}

  /**
   * The in-place version of [[bigint.BigInt.xor]]
   *
   * @returns self
   */
  ixor(num) {}

  /**
   * Performs a bitwise XOR operation on the number and the given one.
   *
   * @param [[bigint.BigInt]] num
   * @returns [[bigint.BigInt]]
   */
  xor(num) {}

  /**
   * The unsigned version of [[bigint.BigInt.xor]]
   */
  uxor(num) {}

  /**
   * The in-place version of [[bigint.BigInt.notn]]
   *
   * @returns self
   */
  inotn(width) {}

  /**
   * Performs a bitwise NOT operation on the BigInt and the given one number.
   *
   * @param number width
   * @returns [[bigint.BigInt]]
   */
  notn(width) {}

  /**
   * Sets the specified bit in the number to the given value
   *
   * @param number bit
   * @param {number|bool} val
   * @returns [[bigint.BigInt]]
   */
  setn(bit, val) {}

  /**
   * The in-place version of [[bigint.BigInt.and]]
   *
   * @returns self
   */
  iadd(num) {}

  /**
   * Adds the given number to the current one.
   *
   * @param [[bigint.BigInt]] num
   * @returns [[bigint.BigInt]]
   */
  add(num) {}

  /**
   * The in-place version of [[bigint.BigInt.sub]]
   *
   * @returns self
   */
  isub(num) {}

  /**
   * Subracts the given number from the current one.
   *
   * @param [[bigint.BigInt]] num
   * @returns [[bigint.BigInt]]
   */
  sub(num) {}

  /**
   * Import `bigint` and use `instance.mulTo(num, out)`.
   */
  mulTo(num, out) {}

  /**
   * Multiplies the given number by the current one.
   *
   * @param [[bigint.BigInt]] num
   * @returns [[bigint.BigInt]]
   */
  mul(num) {}

  /**
   * The in-place version of [[bigint.BigInt.mul]]
   *
   * @returns self
   */
  imul(num) {}

  /**
   * The in-place version of [[bigint.BigInt.muln]]
   *
   * @returns self
   */
  imuln(num) {}

  /**
   * Multiplies the given BigInt by the given number.
   *
   * @param number num
   * @returns [[bigint.BigInt]]
   */
  muln(num) {}

  /**
   * Returns a number which is equal to the square of the current number.
   *
   * @returns [[bigint.BigInt]]
   */
  sqr() {}

  /**
   * The in-place version of [[bigint.BigInt.sqr]]
   *
   * @returns self
   */
  isqr() {}

  /**
   * Returns a number which is equal to the current number raise to the power
   * of the given number.
   *
   * @param [[bigint.BigInt]] num
   * @returns [[bigint.BigInt]]
   */
  pow(num) {}

  /**
   * The in-place and unsigned version of [[bigint.BigInt.shln]]
   *
   * @returns self
   */
  iushln(bits) {}

  /**
   * The in-place version of [[bigint.BigInt.shln]]
   *
   * @returns self
   */
  ishln(bits) {}

  /**
   * The in-place and unsigned version of [[bigint.BigInt.shrn]]
   *
   * @returns self
   */
  iushrn(bits, hint, extended) {}

  /**
   * The in-place version of [[bigint.BigInt.shrn]]
   *
   * @returns self
   */
  ishrn(bits, hint, extended) {}

  /**
   * Performs a bitwise left shift operation on the BigInt and the given number.
   *
   * @param number bits
   * @returns [[bigint.BigInt]]
   */
  shln(bits) {}

  /**
   * The unsigned version of [[bigint.BigInt.shln]]
   */
  ushln(bits) {}

  /**
   * Performs a bitwise right shift operation on the number and the given one.
   *
   * @param number bits
   * @returns [[bigint.BigInt]]
   */
  shrn(bits) {}

  /**
   * The unsigned version of [[bigint.BigInt.shrn]]
   */
  ushrn(bits) {}

  /**
   * Tests the number to see if the specified bit is set.
   *
   * @param number bit
   * @returns bool
   */
  testn(bit) {}

  /**
   * The in-place version of [[bigint.BigInt.maskn]]
   *
   * @returns self
   */
  imaskn(bits) {}

  /**
   * Clears all bits higher than or equal to the given bit in the number.
   *
   * @param number bit
   * @returns [[bigint.BigInt]]
   */
  maskn(bit) {}

  /**
   * The in-place version of [[bigint.BigInt.addn]]
   *
   * @returns self
   */
  iaddn(num) {}

  /**
   * The in-place version of [[bigint.BigInt.subn]]
   *
   * @returns self
   */
  isubn(num) {}

  /**
   * Adds the given number _num_ to the current BigInt
   *
   * @param number num
   * @returns [[bigint.BigInt]]
   */
  addn(num) {}

  /**
   * Subracts the given number _num_ from the current BigInt
   *
   * @param number num
   * @returns [[bigint.BigInt]]
   */
  subn(num) {}

  /**
   * The in-place version of [[bigint.BigInt.abs]]
   *
   * @returns self
   */
  iabs() {}

  /**
   * Returns the absolute value of the current number.
   *
   * @returns [[bigint.BigInt]]
   */
  abs() {}

  /**
   * Import `bigint` and use `instance.ishlnsubmul(num, mul, shift)`.
   */
  ishlnsubmul(num, mul, shift) {}

  /**
   * Returns the quotient and modulus obtained when the current number is divided by
   * the given number as a dictionary containg the keys `mod` (modulus) and `div`
   * (quotient).
   *
   * The second paramter of the function (`mode`) allows the customization of the
   * computation and accepts the values listed below to achive different results.
   *
   * - `mod` to request mod only,
   * - `div` to request div only, or be absent to
   *
   * It also accept a third argument `positive` causes the function to return the
   * unsigned mod if `true`.
   *
   * @param [[bigint.BigInt]] num
   * @param string? mode: `''` (default) | `'mod'` | `'div'`
   * @param bool? positive
   * @returns dict
   */
  divmod(num, mode, positive) {}

  /**
   * Divides the current number by the given number _num_.
   *
   * @param [[bigint.BigInt]] num
   * @returns [[bigint.BigInt]]
   */
  div(num) {}

  /**
   * Returns the remainder of dividing the current number by the given number _num_.
   *
   * @param [[bigint.BigInt]] num
   * @returns [[bigint.BigInt]]
   */
  mod(num) {}

  /**
   * The unsigned form of [[bigint.BigInt.mod]]
   */
  umod(num) {}

  /**
   * Same as [[bigint.BigInt.div]] but rounds the result to the nearest number.
   *
   * @param [[bigint.BigInt]] num
   * @returns [[bigint.BigInt]]
   */
  divRound(num) {}

  /**
   * Import `bigint` and use `instance.modrn(num)`.
   */
  modrn(num) {}

  /**
   * The in-place version of [[bigint.BigInt.divn]]
   *
   * @returns self
   */
  idivn(num) {}

  /**
   * Divides the current BigInt by the given number _num_.
   *
   * @param number num
   * @returns [[bigint.BigInt]]
   */
  divn(num) {}

  /**
   * Caculates the Greatest Common Divisor using the Extended Euclidean algorithm
   * (ax + by) where _x_ is the current number and returns a dictionary containing
   * the results of `a`, `b`, and `gcd`.
   *
   * @param [[bigint.BigInt]] y
   * @returns dict
   */
  egcd(y) {}

  /**
   * Calculates the Greatest Common Divisor of the current number and the given number _num_.
   *
   * @param [[bigint.BigInt]] num
   * @returns [[bigint.BigInt]]
   */
  gcd(num) {}

  /**
   * Calculates the inverse of the current number modulo the given number _num_.
   *
   * @param [[bigint.BigInt]] num
   * @returns [[bigint.BigInt]]
   */
  invm(num) {}

  /**
   * Returns `true` if the current number is an even number or `false` otherwise.
   *
   * @returns bool
   */
  isEven() {}

  /**
   * Returns `true` if the current number is an odd number or `false` otherwise.
   *
   * @returns bool
   */
  isOdd() {}

  /**
   * Perform AND on lo 32 bits of the current number and the given number
   * and returns a regular number.
   *
   * @param number num
   * @returns number
   */
  andln(num) {}

  /**
   * Adds the result of calculating `1 << bit` to the current number and returns
   * the resulting value.
   *
   * @param number num
   * @returns self
   */
  bincn(bit) {}

  /**
   * Returns `true` if the current number is zero otherwise returns `false`
   *
   * @returns bool
   */
  isZero() {}

  /**
   * Compares the current BigInt with the given number and return `-1` if the
   * current BigInt is less than the given number, `0` if it is equal to the
   * given number, or `1` if it is greater than the given number.
   *
   * @param number num
   * @returns number
   */
  cmpn(num) {}

  /**
   * Compares the current number with the given number and return `-1` if the
   * current number is less than the given number, `0` if it is equal to the
   * given number, or `1` if it is greater than the given number.
   *
   * @param [[bigint.BigInt]] num
   * @returns number
   */
  cmp(num) {}

  /**
   * The unsigned version of [[bigint.BigInt.cmp]]
   */
  ucmp(num) {}

  /**
   * Returns `true` if the current BigInt is greater than the given number
   * _num_ otherwise, it returns `false`.
   *
   * @param number num
   * @returns bool
   */
  gtn(num) {}

  /**
   * Returns `true` if the current number is greater than the given number
   * _num_ otherwise, it returns `false`.
   *
   * @param [[bigint.BigInt]] num
   * @returns bool
   */
  gt(num) {}

  /**
   * Returns `true` if the current BigInt is greater than or equal to the
   * given number _num_ otherwise, it returns `false`.
   *
   * @param number num
   * @returns bool
   */
  gten(num) {}

  /**
   * Returns `true` if the current number is greater than or equal to the given
   * number _num_ otherwise, it returns `false`.
   *
   * @param [[bigint.BigInt]] num
   * @returns bool
   */
  gte(num) {}

  /**
   * Returns `true` if the current BigInt is less than the given number
   * _num_ otherwise, it returns `false`.
   *
   * @param number num
   * @returns bool
   */
  ltn(num) {}

  /**
   * Returns `true` if the current number is less than the given number
   * _num_ otherwise, it returns `false`.
   *
   * @param [[bigint.BigInt]] num
   * @returns bool
   */
  lt(num) {}

  /**
   * Returns `true` if the current BigInt is less than or equal to the
   * given number _num_ otherwise, it returns `false`.
   *
   * @param number num
   * @returns bool
   */
  lten(num) {}

  /**
   * Returns `true` if the current number is less than or equal to the given
   * number _num_ otherwise, it returns `false`.
   *
   * @param [[bigint.BigInt]] num
   * @returns bool
   */
  lte(num) {}

  /**
   * Returns `true` if the current BigInt is equal to the given number _num_
   * otherwise, it returns `false`.
   *
   * @param number num
   * @returns bool
   */
  eqn(num) {}

  /**
   * Returns `true` if the current number isequal to the given number _num_
   * otherwise, it returns `false`.
   *
   * @param [[bigint.BigInt]] num
   * @returns bool
   */
  eq(num) {}

}

/**
 * See [[big.BigInt]]
 *
 * @param number
 * @param base
 * @param endian
 * @returns [[bigint.BigInt]]
 * @default
 */
def bigint(number, base, endian) {}

/**
 * Import `bigint` and use `bigint.zero`.
 * @type [[bigint.BigInt]]
 */
var zero

/**
 * Performs in place sort on a list of BigInt values. This is the sort that
 * should be used on a list of BigInts as the default `list.sort()` will
 * fail.
 *
 * @params {list<BigInt>} items
 */
def sort(items) {}
