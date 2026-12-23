/**
 * Text value. Use the library’s comparison and slicing operations when working with
 * substrings.
 */
declare class String {

  /**
   * Return the String value whose elements are, in order, the elements in the List elements. If length is 0, the empty string is returned.
   */
  static fromCodePoint(...codePoints: number[]): string;

  /**
   * String.raw is usually used as a tag function of a Tagged Template String. When called as such, the first argument will be a well formed template call site object and the rest parameter will contain the substitution values. It can also be called directly, for example, to interleave strings and values from your own tag function, and in this case the only thing it needs from the first argument is the raw property.
   */
  static raw(template: { raw: readonly string[] | ArrayLike<string>; }, ...substitutions: any[]): string;

  /**
   * Construct an instance with `new String(value)`.
   */
  constructor(value?: any);

  /**
   * Prototype providing shared instance members of `String`. Changes can affect existing instances.
   */
  static prototype: String;

  /**
   * From char code on `String`. Returns `string`.
   */
  static fromCharCode(...codes: number[]): string;
}
