/** Use `String` from the ReScript standard library. */
module String: {

  /** `make(value)` converts the given value to a `string`. */
  let make: ('a) => string

  /** `fromCharCode(n)` creates a `string` containing the character corresponding to that number, `n` ranges from 0 to 65535. If out of range, the lower 16 bits of the value are used. Thus, `fromCharCode(0x1F63A)` gives the same result as `fromCharCode(0xF63A)`. See [`String.fromCharCode`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/fromCharCode) on MDN. */
  let fromCharCode: (int) => string

  /** `fromCharCodeMany([n1, n2, n3])` creates a `string` from the characters corresponding to the given numbers, using the same rules as `fromCharCode`. See [`String.fromCharCode`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/fromCharCode) on MDN. */
  let fromCharCodeMany: (array<int>) => string

  /** `fromCodePoint(n)` creates a `string` containing the character corresponding to that numeric code point. See [`String.fromCodePoint`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/fromCodePoint) on MDN. */
  let fromCodePoint: (int) => string

  /** `fromCodePointMany([n1, n2, n3])` creates a `string` from the characters corresponding to the given code point numbers, using the same rules as `fromCodePoint`. See [`String.fromCodePoint`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/fromCodePoint) on MDN. */
  let fromCodePointMany: (array<int>) => string

  /** `equal(str1, str2)` checks if two strings are equal. */
  let equal: (string, string) => bool

  /** `compare(str1, str2)` compares two strings, returns an `Ordering.t` value. */
  let compare: (string, string) => Stdlib_Ordering.t

  /** `length(str)` returns the length of the given `string`. See [`String.length`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/length) on MDN. */
  let length: (string) => int

  /** `get(str, index)` returns an `option<string>` at the given `index` number. If `index` is out of range, this function returns `None`. */
  let get: (string, int) => option<string>

  /** `getUnsafe(str, index)` returns an `string` at the given `index` number. */
  let getUnsafe: (string, int) => string

  /** `charAt(str, index)` gets the character at `index` within string `str`. If `index` is negative or greater than the length of `str`, it returns the empty string. If the string contains characters outside the range \\u0000-\\uffff, it will return the first 16-bit value at that position in the string. See [`String.charAt`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/charAt) on MDN. */
  let charAt: (string, int) => string

  /** `charCodeAt(str, index)` returns the character code at position `index` in string `str` the result is in the range 0-65535, unlike `codePointAt`, so it will not work correctly for characters with code points greater than or equal to 0x10000. See [`String.charCodeAt`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/charCodeAt) on MDN. */
  let charCodeAt: (string, int) => option<int>

  /** `charCodeAtUnsafe(str, index)` returns the character code at position `index` in string `str` the result is in the range 0-65535, unlike `codePointAt`, so it will not work correctly for characters with code points greater than or equal to 0x10000. Beware: If the index is out of range, it will return `NaN` which is not actually a valid int. See [`String.charCodeAt`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/charCodeAt) on MDN. */
  let charCodeAtUnsafe: (string, int) => int

  /** `codePointAt(str, index)` returns the code point at position `index` within string `str` as a `Some(value)`. The return value handles code points greater than or equal to 0x10000. If there is no code point at the given position, the function returns `None`. See [`String.codePointAt`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/codePointAt) on MDN. */
  let codePointAt: (string, int) => option<int>

  /** `concat(original, append)` returns a new `string` with `append` added after `original`. See [`String.concat`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/concat) on MDN. */
  let concat: (string, string) => string

  /** `concatMany(original, arr)` returns a new `string` consisting of each item of an array of strings added to the `original` string. See [`String.concat`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/concat) on MDN. */
  let concatMany: (string, array<string>) => string

  /** `endsWith(str, substr)` returns `true` if the `str` ends with `substr`, `false` otherwise. See [`String.endsWith`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/endsWith) on MDN. */
  let endsWith: (string, string) => bool

  /** `endsWithFrom(str, ending, len)` returns `true` if the first len characters of `str` end with `ending`, `false` otherwise. If `len` is greater than or equal to the length of `str`, then it works like `endsWith`. See [`String.endsWith`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/endsWith) on MDN. */
  let endsWithFrom: (string, string, int) => bool

  /** `includes(str, searchValue)` returns `true` if `searchValue` is found anywhere within `str`, `false` otherwise. See [`String.includes`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/includes) on MDN. */
  let includes: (string, string) => bool

  /** `includesFrom(str, searchValue, start)` returns `true` if `searchValue` is found anywhere within `str` starting at character number `start` (where 0 is the first character), `false` otherwise. See [`String.includes`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/includes) on MDN. */
  let includesFrom: (string, string, int) => bool

  /** `indexOf(str, searchValue)` returns the position at which `searchValue` was first found within `str`, or `-1` if `searchValue` is not in `str`. See [`String.indexOf`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/indexOf) on MDN. */
  let indexOf: (string, string) => int

  /** `indexOfOpt(str, searchValue)`. Like `indexOf`, but return an `option<int>`. */
  let indexOfOpt: (string, string) => option<int>

  /** `indexOfFrom(str, searchValue, start)` returns the position at which `searchValue` was found within `str` starting at character position `start`, or `-1` if `searchValue` is not found in that portion of `str`. The return value is relative to the beginning of the string, no matter where the search started from. See [`String.indexOf`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/indexOf) on MDN. */
  let indexOfFrom: (string, string, int) => int

  /** `lastIndexOf(str, searchValue)` returns the position of the last occurrence of `searchValue` within `str`, searching backwards from the end of the string. Returns `-1` if `searchValue` is not in `str`. The return value is always relative to the beginning of the string. See [`String.lastIndexOf`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/lastIndexOf) on MDN. */
  let lastIndexOf: (string, string) => int

  /** `lastIndexOfOpt(str, searchValue)`. Like `lastIndexOfOpt`, but return an `option<int>`. */
  let lastIndexOfOpt: (string, string) => option<int>

  /** `lastIndexOfFrom(str, searchValue, start)` returns the position of the last occurrence of `searchValue` within `str`, searching backwards from the given start position. Returns `-1` if `searchValue` is not in `str`. The return value is always relative to the beginning of the string. See [`String.lastIndexOf`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/lastIndexOf) on MDN. */
  let lastIndexOfFrom: (string, string, int) => int

  /** `match(str, regexp)` matches a `string` against the given `regexp`. If there is no match, it returns `None`. For regular expressions without the g modifier, if there is a match, the return value is `Some(array)` where the array contains: - The entire matched string - Any capture groups if the regexp had parentheses For regular expressions with the g modifier, a matched expression returns `Some(array)` with all the matched substrings and no capture groups. See [`String.match`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/match) on MDN. */
  let match: (string, Stdlib_RegExp.t) => option<Stdlib_RegExp.Result.t>

  /** `normalize(str)` returns the normalized Unicode string using Normalization Form Canonical (NFC) Composition. Consider the character ã, which can be represented as the single codepoint \\u00e3 or the combination of a lower case letter A \\u0061 and a combining tilde \\u0303. Normalization ensures that both can be stored in an equivalent binary representation. See [`String.normalize`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/normalize) on MDN. See also [Unicode technical report \#15](https://unicode.org/reports/tr15/) for details. */
  let normalize: (string) => string

  /** `normalizeByForm(str, form)` returns the normalized Unicode string using the specified form of normalization, which may be one of: - "NFC" — Normalization Form Canonical Composition. - "NFD" — Normalization Form Canonical Decomposition. - "NFKC" — Normalization Form Compatibility Composition. - "NFKD" — Normalization Form Compatibility Decomposition. See [`String.normalize`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/normalize) on MDN. See also [Unicode technical report \#15](https://unicode.org/reports/tr15/) for details. */
  let normalizeByForm: (string, normalizeForm) => string

  /** `repeat(str, n)` returns a `string` that consists of `n` repetitions of `str`. See [`String.repeat`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/repeat) on MDN. */
  let repeat: (string, int) => string

  /** `replace(str, substr, newSubstr)` returns a new `string` which is identical to `str` except with the first matching instance of `substr` replaced by `newSubstr`. `substr` is treated as a verbatim string to match, not a regular expression. See [`String.replace`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/replace) on MDN. */
  let replace: (string, string, string) => string

  /** `replaceRegExp(str, regex, replacement)` returns a new `string` where occurrences matching regex have been replaced by `replacement`. See [`String.replace`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/replace) on MDN. */
  let replaceRegExp: (string, Stdlib_RegExp.t, string) => string

  /** `replaceAll(str, substr, newSubstr)` returns a new `string` which is identical to `str` except with all matching instances of `substr` replaced by `newSubstr`. `substr` is treated as a verbatim string to match, not a regular expression. See [`String.replaceAll`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/replaceAll) on MDN. */
  let replaceAll: (string, string, string) => string

  /** `replaceAllRegExp(str, regex, replacement)` returns a new `string` where all occurrences matching regex have been replaced by `replacement`. The pattern must include the global (`g`) flag or a runtime TypeError will be thrown. See [`String.replaceAll`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/replaceAll) on MDN. */
  let replaceAllRegExp: (string, Stdlib_RegExp.t, string) => string

  /** `search(str, regexp)` returns the starting position of the first match of `regexp` in the given `str`, or -1 if there is no match. See [`String.search`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/search) on MDN. */
  let search: (string, Stdlib_RegExp.t) => int

  /** `searchOpt(str, regexp)`. Like `search`, but return an `option<int>`. */
  let searchOpt: (string, Stdlib_RegExp.t) => option<int>

  /** `isEmpty(str)` returns `true` if the string is empty (has zero length), `false` otherwise. */
  let isEmpty: (string) => bool

  /** `capitalize(str)` returns a new string with the first character converted to uppercase and the remaining characters unchanged. If the string is empty, returns the empty string. */
  let capitalize: (string) => string

  /** `slice(str, ~start, ~end)` returns the substring of `str` starting at character `start` up to but not including `end`. - If either `start` or `end` is negative, then it is evaluated as `length(str - start)` or `length(str - end)`. - If `end` is greater than the length of `str`, then it is treated as `length(str)`. - If `start` is greater than `end`, slice returns the empty string. See [`String.slice`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/slice) on MDN. */
  let slice: (string, ~start: int, ~end: int=?) => string

  /** `split(str, delimiter)` splits the given `str` at every occurrence of `delimiter` and returns an array of the resulting substrings. See [`String.split`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/split) on MDN. */
  let split: (string, string) => array<string>

  /** `splitAtMost(str, delimiter, ~limit)` splits the given `str` at every occurrence of `delimiter` and returns an array of the first `limit` resulting substrings. If `limit` is negative or greater than the number of substrings, the array will contain all the substrings. */
  let splitAtMost: (string, string, ~limit: int) => array<string>

  /** `splitByRegExp(str, regexp)` splits the given `str` at every occurrence of `regexp` and returns an array of the resulting substrings. See [`String.split`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/split) on MDN. */
  let splitByRegExp: (string, Stdlib_RegExp.t) => array<option<string>>

  /** `splitByRegExpAtMost(str, regexp, ~limit)` splits the given `str` at every occurrence of `regexp` and returns an array of the first `limit` resulting substrings. If `limit` is negative or greater than the number of substrings, the array will contain all the substrings. See [`String.split`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/split) on MDN. */
  let splitByRegExpAtMost: (string, Stdlib_RegExp.t, ~limit: int) => array<option<string>> =

  /** `startsWith(str, substr)` returns `true` if the `str` starts with `substr`, `false` otherwise. See [`String.startsWith`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/startsWith) on MDN. */
  let startsWith: (string, string) => bool

  /** `startsWithFrom(str, substr, n)` returns `true` if the `str` starts with `substr` starting at position `n`, `false` otherwise. If `n` is negative, the search starts at the beginning of `str`. See [`String.startsWith`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/startsWith) on MDN. */
  let startsWithFrom: (string, string, int) => bool

  /** `substring(str, ~start, ~end)` returns characters `start` up to but not including end from `str`. - If `start` is less than zero, it is treated as zero. - If `end` is zero or negative, the empty string is returned. - If `start` is greater than `end`, the `start` and `end` points are swapped. See [`String.substring`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/substring) on MDN. */
  let substring: (string, ~start: int, ~end: int=?) => string

  /** `toLowerCase(str)` converts `str` to lower case using the locale-insensitive case mappings in the Unicode Character Database. Notice that the conversion can give different results depending upon context, for example with the Greek letter sigma, which has two different lower case forms, one when it is the last character in a string and another when it is not. See [`String.toLowerCase`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/toLowerCase) on MDN. */
  let toLowerCase: (string) => string

  /** `toLocaleLowerCase(str)` converts `str` to lower case using the current locale. See [`String.toLocaleLowerCase`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/toLocaleLowerCase) on MDN. */
  let toLocaleLowerCase: (string) => string

  /** `toUpperCase(str)` converts `str` to upper case using the locale-insensitive case mappings in the Unicode Character Database. Notice that the conversion can expand the number of letters in the result, for example the German ß capitalizes to two Ses in a row. See [`String.toUpperCase`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/toUpperCase) on MDN. */
  let toUpperCase: (string) => string

  /** `toLocaleUpperCase(str)` converts `str` to upper case using the current locale. See [`String.toLocaleUpperCase`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/toLocaleUpperCase) on MDN. */
  let toLocaleUpperCase: (string) => string

  /** `trim(str)` returns a string that is `str` with whitespace stripped from both ends. Internal whitespace is not removed. See [`String.trim`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/trim) on MDN. */
  let trim: (string) => string

  /** `trimStart(str)` returns a string that is `str` with whitespace stripped from the beginning of a string. Internal whitespace is not removed. See [`String.trimStart`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/trimStart) on MDN. */
  let trimStart: (string) => string

  /** `trimEnd(str)` returns a string that is `str` with whitespace stripped from the end of a string. Internal whitespace is not removed. See [`String.trimEnd`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/trimEnd) on MDN. */
  let trimEnd: (string) => string

  /** `padStart(str, n, padStr)` returns a string that has been padded with `padStr` (multiple times, if needed) until the resulting string reaches the given `n` length. The padding is applied from the start of the current string. See [`String.padStart`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/padStart) on MDN. */
  let padStart: (string, int, string) => string

  /** `padEnd(str, n, padStr)` returns a string that has been padded with `padStr` (multiple times, if needed) until the resulting string reaches the given `n` length. The padding is applied from the end of the current string. See [`String.padEnd`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/String/padEnd) on MDN. */
  let padEnd: (string, int, string) => string

  /** `ignore(string)` ignores the provided string and returns unit. */
  let ignore: (string) => unit

  /** `asIterable(str)` views `str` as an `Iterable.t<string>` where each yielded value is one string element. */
  let asIterable: (string) => Stdlib_Iterable.t<string>

  /** `getSymbolUnsafe(str, symbol)` returns the value of the symbol property of a string. */
  let getSymbolUnsafe: (string, Stdlib_Symbol.t) => 'a

}
