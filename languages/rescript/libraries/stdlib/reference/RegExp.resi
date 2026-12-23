/** Use `RegExp` from the ReScript standard library. */
module RegExp: {

  /** `fullMatch(regExpResult)` returns the full string that matched in this result. */
  let fullMatch: (t, @as(0) _) => string

  /** `matches(regExpResult)` returns all matches for `regExpResult`. */
  let matches: (t, @as(1) _) => array<option<string>>

  /** `input(regExpResult)` returns the full input string that was passed to what produced the `RegExp.Result.t`. */
  let input: (t) => string

  /** `fromString(string)` creates a `RegExp.t` from the provided string. This can then be used to match on strings using `RegExp.exec`. */
  let fromString: (string, ~flags: string=?) => t

  /** `escape(string)` escapes any potential regex syntax characters in a string. */
  let escape: (string) => string

  /** `test(regexp, string)` tests whether the provided `regexp` matches on the provided string. */
  let test: (t, string) => bool

  /** `exec(regexp, string)` executes the provided regexp on the provided string, optionally returning a `RegExp.Result.t` if the regexp matches on the string. */
  let exec: (t, string) => option<Result.t>

  /** `lastIndex(regexp)` returns the index the next match will start from. */
  let lastIndex: (t) => int

  /** `setLastIndex(regexp, index)` set the index the next match will start from. */
  let setLastIndex: (t, int) => unit

  /** `ignoreCase(regexp)` returns whether the ignore case (`i`) flag is set on this `RegExp`. */
  let ignoreCase: (t) => bool

  /** `global(regexp)` returns whether the global (`g`) flag is set on this `RegExp`. */
  let global: (t) => bool

  /** `multiline(regexp)` returns whether the multiline (`m`) flag is set on this `RegExp`. */
  let multiline: (t) => bool

  /** `source(regexp)` returns the source text for this `RegExp`, without the two forward slashes (if present), and without any set flags. */
  let source: (t) => string

  /** `sticky(regexp)` returns whether the sticky (`y`) flag is set on this `RegExp`. */
  let sticky: (t) => bool

  /** `unicode(regexp)` returns whether the unicode (`y`) flag is set on this `RegExp`. */
  let unicode: (t) => bool

  /** `flags(regexp)` returns a string consisting of all the flags set on this `RegExp`. */
  let flags: (t) => string

  /** `ignore(regExp)` ignores the provided regExp and returns unit. */
  let ignore: (t) => unit

}
