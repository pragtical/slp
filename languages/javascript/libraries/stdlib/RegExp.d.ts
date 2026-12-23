/**
 * Reg exp interface. Pass to `string.matchAll()` and `string.replaceAll()`.
 */
declare class RegExp {

  /**
   * Returns a string indicating the flags of the regular expression in question. This field is read-only. The characters in this string are sequenced and concatenated in the following order:
   */
  flags: string;

  /**
   * Returns a Boolean value indicating the state of the sticky flag (y) used with a regular expression. Default is false. Read-only.
   */
  sticky: boolean;

  /**
   * Returns a Boolean value indicating the state of the Unicode flag (u) used with a regular expression. Default is false. Read-only.
   */
  unicode: boolean;

  /**
   * Construct an instance with `new RegExp(pattern, flags)`.
   */
  constructor(pattern: RegExp | string, flags?: string);

  /**
   * Returns a Boolean value indicating the state of the dotAll flag (s) used with a regular expression. Default is false. Read-only.
   */
  dotAll: boolean;

  /**
   * Returns a Boolean value indicating the state of the hasIndices flag (d) used with a regular expression. Default is false. Read-only.
   */
  hasIndices: boolean;

  /**
   * Returns a Boolean value indicating the state of the unicodeSets flag (v) used with a regular expression. Default is false. Read-only.
   */
  unicodeSets: boolean;

  /**
   * Escapes any RegExp syntax characters in the input string, returning a new string that can be safely interpolated into a RegExp as a literal string to match.
   */
  static escape(string: string): string;

  /**
   * Executes a search on a string using a regular expression pattern, and returns an array containing the results of that search.
   */
  exec(string: string): RegExpExecArray | null;

  /**
   * Returns a Boolean value that indicates whether or not a pattern exists in a searched string.
   */
  test(string: string): boolean;

  /**
   * Returns a copy of the text of the regular expression pattern. Read-only. The regExp argument is a Regular expression object. It can be a variable name or a literal.
   */
  source: string;

  /**
   * Returns a Boolean value indicating the state of the global flag (g) used with a regular expression. Default is false. Read-only.
   */
  global: boolean;

  /**
   * Returns a Boolean value indicating the state of the ignoreCase flag (i) used with a regular expression. Default is false. Read-only.
   */
  ignoreCase: boolean;

  /**
   * Returns a Boolean value indicating the state of the multiline flag (m) used with a regular expression. Default is false. Read-only.
   */
  multiline: boolean;

  /**
   * Required last index for `RegExp`. Pass to `string.matchAll()` and `string.replaceAll()`.
   */
  lastIndex: number;

  /**
   * Compile on `RegExp`. Returns `this`.
   */
  compile(pattern: string, flags?: string): this;

  /**
   * Construct an instance with `new RegExp(pattern)`.
   */
  constructor(pattern: RegExp | string);

  /**
   * Construct an instance with `new RegExp(pattern, flags)`.
   */
  constructor(pattern: string, flags?: string);

  /**
   * Prototype providing shared instance members of `RegExp`. Changes can affect existing instances.
   */
  static prototype: RegExp;

  /**
   * Legacy state from the most recent regular expression match. Read the array returned by `exec()` instead, before another match changes this value.
   */
  static $1: string;

  /**
   * Legacy state from the most recent regular expression match. Read the array returned by `exec()` instead, before another match changes this value.
   */
  static $2: string;

  /**
   * Legacy state from the most recent regular expression match. Read the array returned by `exec()` instead, before another match changes this value.
   */
  static $3: string;

  /**
   * Legacy state from the most recent regular expression match. Read the array returned by `exec()` instead, before another match changes this value.
   */
  static $4: string;

  /**
   * Legacy state from the most recent regular expression match. Read the array returned by `exec()` instead, before another match changes this value.
   */
  static $5: string;

  /**
   * Legacy state from the most recent regular expression match. Read the array returned by `exec()` instead, before another match changes this value.
   */
  static $6: string;

  /**
   * Legacy state from the most recent regular expression match. Read the array returned by `exec()` instead, before another match changes this value.
   */
  static $7: string;

  /**
   * Legacy state from the most recent regular expression match. Read the array returned by `exec()` instead, before another match changes this value.
   */
  static $8: string;

  /**
   * Legacy state from the most recent regular expression match. Read the array returned by `exec()` instead, before another match changes this value.
   */
  static $9: string;

  /**
   * Legacy state from the most recent regular expression match. Read the array returned by `exec()` instead, before another match changes this value.
   */
  static input: string;

  /**
   * Legacy state from the most recent regular expression match. Read the array returned by `exec()` instead, before another match changes this value.
   */
  static $_: string;

  /**
   * Legacy state from the most recent regular expression match. Read the array returned by `exec()` instead, before another match changes this value.
   */
  static lastMatch: string;

  /**
   * Legacy state from the most recent regular expression match. Read the array returned by `exec()` instead, before another match changes this value.
   */
  static lastParen: string;

  /**
   * Legacy state from the most recent regular expression match. Read the array returned by `exec()` instead, before another match changes this value.
   */
  static leftContext: string;

  /**
   * Legacy state from the most recent regular expression match. Read the array returned by `exec()` instead, before another match changes this value.
   */
  static rightContext: string;
}
