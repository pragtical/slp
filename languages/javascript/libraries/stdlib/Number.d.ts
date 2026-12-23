/**
 * Number interface. Members include `EPSILON`, `isFinite`, `isInteger` and `isNaN`.
 */
declare class Number {

  /**
   * The value of Number.EPSILON is the difference between 1 and the smallest value greater than 1 that is representable as a Number value, which is approximately: 2.2204460492503130808472633361816 x 10‍−‍16.
   */
  static EPSILON: number;

  /**
   * Returns true if passed value is finite. Unlike the global isFinite, Number.isFinite doesn't forcibly convert the parameter to a number. Only finite values of the type number, result in true.
   */
  static isFinite(number: unknown): boolean;

  /**
   * Returns true if the value passed is an integer, false otherwise.
   */
  static isInteger(number: unknown): boolean;

  /**
   * Returns a Boolean value that indicates whether a value is the reserved value NaN (not a number). Unlike the global isNaN(), Number.isNaN() doesn't forcefully convert the parameter to a number. Only values of the type number, that are also NaN, result in true.
   */
  static isNaN(number: unknown): boolean;

  /**
   * Returns true if the value passed is a safe integer.
   */
  static isSafeInteger(number: unknown): boolean;

  /**
   * The value of the largest integer n such that n and n + 1 are both exactly representable as a Number value. The value of Number.MAX_SAFE_INTEGER is 9007199254740991 2^53 − 1.
   */
  static MAX_SAFE_INTEGER: number;

  /**
   * The value of the smallest integer n such that n and n − 1 are both exactly representable as a Number value. The value of Number.MIN_SAFE_INTEGER is −9007199254740991 (−(2^53 − 1)).
   */
  static MIN_SAFE_INTEGER: number;

  /**
   * Converts a string to a floating-point number.
   */
  static parseFloat(string: string): number;

  /**
   * Converts A string to an integer.
   */
  static parseInt(string: string, radix?: number): number;

  /**
   * Construct an instance with `new Number(value)`.
   */
  constructor(value?: any);

  /**
   * Prototype providing shared instance members of `Number`. Changes can affect existing instances.
   */
  static prototype: Number;

  /**
   * The largest number that can be represented in JavaScript. Equal to approximately 1.79E+308.
   */
  static MAX_VALUE: number;

  /**
   * The closest number to zero that can be represented in JavaScript. Equal to approximately 5.00E-324.
   */
  static MIN_VALUE: number;

  /**
   * A value that is not a number. In equality comparisons, NaN does not equal any value, including itself. To test whether a value is equivalent to NaN, use the isNaN function.
   */
  static NaN: number;

  /**
   * A value that is less than the largest negative number that can be represented in JavaScript. JavaScript displays NEGATIVE_INFINITY values as -infinity.
   */
  static NEGATIVE_INFINITY: number;

  /**
   * A value greater than the largest number that can be represented in JavaScript. JavaScript displays POSITIVE_INFINITY values as infinity.
   */
  static POSITIVE_INFINITY: number;
}
