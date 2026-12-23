use regex;

// Import `regex` to use these exported functions.
export namespace regex {

  // Frees resources associated with a `regex`.
  export fn finish(re: *regex) void;

  // Compiles a regular expression string into a `regex`.
  export fn compile(expr: str) (regex | error | nomem);

  // Returns whether or not a `regex` matches any part of a given string.
  export fn test(re: *regex, string: str) (bool | nomem);

  // Attempts to match a `regex` against a string and returns the longest
  // leftmost match as a `result`. The caller must free the return value with
  // `result_free`.
  export fn find(re: *regex, string: str) (result | nomem);

  // Attempts to match a `regex` against a string and returns all
  // non-overlapping matches as a slice of `result`s. The caller must free the
  // return value with `result_freeall`.
  export fn findall(re: *regex, string: str) ([]result | nomem);

  // Replaces all non-overlapping matches of a regular expression against a string
  // with 'targetstr'.
  //
  // A backslash followed by a single decimal number within 'targetstr' is
  // replaced by the capture at that index (starting at 1), or an empty string if
  // no such capture exists. For example, `\1` is replaced with the first capture,
  // `\2` with the second, etc. `\0` is substituted with the entire substring that
  // was matched. `\\` is replaced with a literal backslash. The caller must free
  // the return value.
  //
  // An error is only returned if 'targetstr' isn't formatted correctly.
  export fn replace(re: *regex, string: str, targetstr: str) (str | error | nomem);

  // Replaces up to 'n' non-overlapping matches of a regular expression against a
  // string with 'targetstr', in the same manner as `replace`. The caller must
  // free the return value.
  export fn replacen(re: *regex, string: str, targetstr: str, n: size) (str | error | nomem);

  // Replaces all non-overlapping matches of a regular expression against a string
  // with 'targetstr'. 'targetstr' is isn't interpreted in any special way; all
  // backslashes are treated literally. The caller must free the return value.
  export fn rawreplace(re: *regex, string: str, targetstr: str) (str | nomem);

  // Replaces up to 'n' non-overlapping matches of a regular expression against a
  // string with 'targetstr', in the same manner as `rawreplace`. The caller
  // must free the return value.
  export fn rawreplacen(re: *regex, string: str, targetstr: str, n: size) (str | nomem);

  // Frees a `result`.
  export fn result_free(s: result) void;

  // Frees a slice of `result`s.
  export fn result_freeall(s: []result) void;

  // Converts an `error` into a user-friendly string.
  export fn strerror(err: error) str;

}
