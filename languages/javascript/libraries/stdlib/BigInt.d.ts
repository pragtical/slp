/**
 * Big int interface. Members include `toString`, `toLocaleString`, `valueOf` and `prototype`.
 */
declare class BigInt {

  /**
   * Returns a string representation of an object.
   */
  toString(radix?: number): string;

  /**
   * Returns a string representation appropriate to the host environment's current locale.
   */
  toLocaleString(locales?: Intl.LocalesArgument, options?: BigIntToLocaleStringOptions): string;

  /**
   * Returns the primitive value of the specified object.
   */
  valueOf(): bigint;

  /**
   * Prototype providing shared instance members of `BigInt`. Changes can affect existing instances.
   */
  static prototype: BigInt;

  /**
   * Interprets the low bits of a BigInt as a 2's-complement signed integer. All higher bits are discarded.
   */
  static asIntN(bits: number, int: bigint): bigint;

  /**
   * Interprets the low bits of a BigInt as an unsigned integer. All higher bits are discarded.
   */
  static asUintN(bits: number, int: bigint): bigint;
}
