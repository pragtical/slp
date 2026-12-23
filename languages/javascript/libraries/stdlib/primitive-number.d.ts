/**
 * A numeric value. Use `toFixed(digits)` for decimal places or `toString(radix)` to change the base.
 */
declare class number extends Object {

  /**
   * Converts a number to a string by using the current or specified locale.
   */
  toLocaleString(locales?: Intl.LocalesArgument, options?: Intl.NumberFormatOptions): string;

  /**
   * Returns a string representation of an object.
   */
  toString(radix?: number): string;

  /**
   * Returns a string representing a number in fixed-point notation.
   */
  toFixed(fractionDigits?: number): string;

  /**
   * Returns a string containing a number represented in exponential notation.
   */
  toExponential(fractionDigits?: number): string;

  /**
   * Returns a string containing a number represented either in exponential or fixed-point notation with a specified number of digits.
   */
  toPrecision(precision?: number): string;

  /**
   * Returns the primitive value of the specified object.
   */
  valueOf(): number;

  /**
   * Converts a number to a string by using the current or specified locale.
   */
  toLocaleString(locales?: string | string[], options?: Intl.NumberFormatOptions): string;
}
