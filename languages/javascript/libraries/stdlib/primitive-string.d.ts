/**
 * A text value. Use `includes(text)` to test for a substring or `slice(start, end)` to extract it.
 */
declare class string extends Object {

  /**
   * Returns a nonnegative integer Number less than 1114112 (0x110000) that is the code point value of the UTF-16 encoded code point starting at the string element at position pos in the String resulting from converting this object to a String. If there is no element at that position, the result is undefined. If a valid UTF-16 surrogate pair does not begin at pos, the result is the code unit at pos.
   */
  codePointAt(pos: number): number | undefined;

  /**
   * Returns true if searchString appears as a substring of the result of converting this object to a String, at one or more positions that are greater than or equal to position; otherwise, returns false.
   */
  includes(searchString: string, position?: number): boolean;

  /**
   * Returns true if the sequence of elements of searchString converted to a String is the same as the corresponding elements of this object (converted to a String) starting at endPosition – length(this). Otherwise returns false.
   */
  endsWith(searchString: string, endPosition?: number): boolean;

  /**
   * Returns the String value result of normalizing the string into the normalization form named by form as specified in Unicode Standard Annex #15, Unicode Normalization Forms.
   */
  normalize(form: "NFC" | "NFD" | "NFKC" | "NFKD"): string;

  /**
   * Returns the String value result of normalizing the string into the normalization form named by form as specified in Unicode Standard Annex #15, Unicode Normalization Forms.
   */
  normalize(form?: string): string;

  /**
   * Returns a String value that is made from count copies appended together. If count is 0, the empty string is returned.
   */
  repeat(count: number): string;

  /**
   * Returns true if the sequence of elements of searchString converted to a String is the same as the corresponding elements of this object (converted to a String) starting at position. Otherwise returns false.
   */
  startsWith(searchString: string, position?: number): boolean;

  /**
   * Returns an `<a>` HTML anchor element and sets the name attribute to the text value
   */
  anchor(name: string): string;

  /**
   * Returns a `<big>` HTML element
   */
  big(): string;

  /**
   * Returns a `<blink>` HTML element
   */
  blink(): string;

  /**
   * Returns a `<b>` HTML element
   */
  bold(): string;

  /**
   * Returns a `<tt>` HTML element
   */
  fixed(): string;

  /**
   * Returns a `<font>` HTML element and sets the color attribute value
   */
  fontcolor(color: string): string;

  /**
   * Returns a `<font>` HTML element and sets the size attribute value
   */
  fontsize(size: number): string;

  /**
   * Returns a `<font>` HTML element and sets the size attribute value
   */
  fontsize(size: string): string;

  /**
   * Returns an `<i>` HTML element
   */
  italics(): string;

  /**
   * Returns an `<a>` HTML element and sets the href attribute value
   */
  link(url: string): string;

  /**
   * Returns a `<small>` HTML element
   */
  small(): string;

  /**
   * Returns a `<strike>` HTML element
   */
  strike(): string;

  /**
   * Returns a `<sub>` HTML element
   */
  sub(): string;

  /**
   * Returns a `<sup>` HTML element
   */
  sup(): string;

  /**
   * Matches a string or an object that supports being matched against, and returns an array containing the results of that search, or null if no matches are found.
   */
  match(matcher: { [Symbol.match](string: string): RegExpMatchArray | null; }): RegExpMatchArray | null;

  /**
   * Passes a string and {@linkcode replaceValue} to the `[Symbol.replace]` method on {@linkcode searchValue}. This method is expected to implement its own replacement algorithm.
   */
  replace(searchValue: { [Symbol.replace](string: string, replaceValue: string): string; }, replaceValue: string): string;

  /**
   * Replaces text in a string, using an object that supports replacement within a string.
   */
  replace(searchValue: { [Symbol.replace](string: string, replacer: (substring: string, ...args: any[]) => string): string; }, replacer: (substring: string, ...args: any[]) => string): string;

  /**
   * Finds the first substring match in a regular expression search.
   */
  search(searcher: { [Symbol.search](string: string): number; }): number;

  /**
   * Split a string into substrings using the specified separator and return them as an array.
   */
  split(splitter: { [Symbol.split](string: string, limit?: number): string[]; }, limit?: number): string[];

  /**
   * Pads the current string with a given string (possibly repeated) so that the resulting string reaches a given length. The padding is applied from the start (left) of the current string.
   */
  padStart(maxLength: number, fillString?: string): string;

  /**
   * Pads the current string with a given string (possibly repeated) so that the resulting string reaches a given length. The padding is applied from the end (right) of the current string.
   */
  padEnd(maxLength: number, fillString?: string): string;

  /**
   * Removes the trailing white space and line terminator characters from a string.
   */
  trimEnd(): string;

  /**
   * Removes the leading white space and line terminator characters from a string.
   */
  trimStart(): string;

  /**
   * Removes the leading white space and line terminator characters from a string.
   */
  trimLeft(): string;

  /**
   * Removes the trailing white space and line terminator characters from a string.
   */
  trimRight(): string;

  /**
   * Matches a string with a regular expression, and returns an iterable of matches containing the results of that search.
   */
  matchAll(regexp: RegExp): RegExpStringIterator<RegExpExecArray>;

  /**
   * Converts all alphabetic characters to lowercase, taking into account the host environment's current locale.
   */
  toLocaleLowerCase(locales?: Intl.LocalesArgument): string;

  /**
   * Returns a string where all alphabetic characters have been converted to uppercase, taking into account the host environment's current locale.
   */
  toLocaleUpperCase(locales?: Intl.LocalesArgument): string;

  /**
   * Determines whether two strings are equivalent in the current or specified locale.
   */
  localeCompare(that: string, locales?: Intl.LocalesArgument, options?: Intl.CollatorOptions): number;

  /**
   * Replace all instances of a substring in a string, using a regular expression or search string.
   */
  replaceAll(searchValue: string | RegExp, replaceValue: string): string;

  /**
   * Replace all instances of a substring in a string, using a regular expression or search string.
   */
  replaceAll(searchValue: string | RegExp, replacer: (substring: string, ...args: any[]) => string): string;

  /**
   * Returns a new String consisting of the single UTF-16 code unit located at the specified index.
   */
  at(index: number): string | undefined;

  /**
   * Returns true if all leading surrogates and trailing surrogates appear paired and in order.
   */
  isWellFormed(): boolean;

  /**
   * Returns a string where all lone or out-of-order surrogates have been replaced by the Unicode replacement character (U+FFFD).
   */
  toWellFormed(): string;

  /**
   * Returns a string representation of a string.
   */
  toString(): string;

  /**
   * Returns the character at the specified index.
   */
  charAt(pos: number): string;

  /**
   * Returns the Unicode value of the character at the specified location.
   */
  charCodeAt(index: number): number;

  /**
   * Returns a string that contains the concatenation of two or more strings.
   */
  concat(...strings: string[]): string;

  /**
   * Returns the position of the first occurrence of a substring, or -1 if it is not present.
   */
  indexOf(searchString: string, position?: number): number;

  /**
   * Returns the last occurrence of a substring in the string, or -1 if it is not present.
   */
  lastIndexOf(searchString: string, position?: number): number;

  /**
   * Determines whether two strings are equivalent in the current locale.
   */
  localeCompare(that: string): number;

  /**
   * Matches a string with a regular expression, and returns an array containing the results of that search.
   */
  match(regexp: string | RegExp): RegExpMatchArray | null;

  /**
   * Replaces text in a string, using a regular expression or search string.
   */
  replace(searchValue: string | RegExp, replaceValue: string): string;

  /**
   * Replaces text in a string, using a regular expression or search string.
   */
  replace(searchValue: string | RegExp, replacer: (substring: string, ...args: any[]) => string): string;

  /**
   * Finds the first substring match in a regular expression search.
   */
  search(regexp: string | RegExp): number;

  /**
   * Returns a section of a string.
   */
  slice(start?: number, end?: number): string;

  /**
   * Split a string into substrings using the specified separator and return them as an array.
   */
  split(separator: string | RegExp, limit?: number): string[];

  /**
   * Returns the substring at the specified location within a String object.
   */
  substring(start: number, end?: number): string;

  /**
   * Converts all the alphabetic characters in a string to lowercase.
   */
  toLowerCase(): string;

  /**
   * Converts all alphabetic characters to lowercase, taking into account the host environment's current locale.
   */
  toLocaleLowerCase(locales?: string | string[]): string;

  /**
   * Converts all the alphabetic characters in a string to uppercase.
   */
  toUpperCase(): string;

  /**
   * Returns a string where all alphabetic characters have been converted to uppercase, taking into account the host environment's current locale.
   */
  toLocaleUpperCase(locales?: string | string[]): string;

  /**
   * Removes the leading and trailing white space and line terminator characters from a string.
   */
  trim(): string;

  /**
   * Returns the length of a String object.
   */
  length: number;

  /**
   * Gets a substring beginning at the specified location and having the specified length.
   */
  substr(from: number, length?: number): string;

  /**
   * Returns the primitive value of the specified object.
   */
  valueOf(): string;

  /**
   * Determines whether two strings are equivalent in the current or specified locale.
   */
  localeCompare(that: string, locales?: string | string[], options?: Intl.CollatorOptions): number;
}
