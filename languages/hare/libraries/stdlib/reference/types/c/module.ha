use types::c;

// Import `types::c` to use these exported functions.
export namespace c {

  // Computes the length of a NUL-terminated C string, in octets, in O(n). The
  // computed length does not include the NUL terminator.
  export fn strlen(cstr: *const char) size;

  // Computes the length of a NUL-terminated C string, only looking at the first
  // maxlen bytes. The computed length does not include the NUL terminator.
  //
  // Note: although cstr's type is non-nullable, passing in a null pointer has
  // well-defined behavior if maxlen == 0.
  export fn strnlen(cstr: *const char, maxlen: size) size;

  // Compares two NUL-terminated C strings. Zero is returned if the strings are
  // equal, a negative value if a is less than b, or a positive value if a is
  // greater than b.
  export fn strcmp(a: *const char, b: *const char) int;

  // Compares two NUL-terminated C strings, only looking at the first n bytes.
  // Zero is returned if the strings are equal, a negative value if a is less than
  // b, or a positive value if a is greater than b.
  //
  // Note: although the string parameters have non-nullable types, passing in a
  // null pointer for either of them has well-defined behavior if n == 0.
  export fn strncmp(a: *const char, b: *const char, n: size) int;

  // Converts a C string to a Hare string in O(n), and does not check if it's
  // valid UTF-8.
  export fn tostr_unsafe(cstr: *const char) const str;

  // Converts a C string with a given length to a Hare string, and does not check
  // if it's valid UTF-8.
  export fn tostrn_unsafe(cstr: *const char, length: size) const str;

  // Converts a C string to a Hare string in O(n). If the string is not valid
  // UTF-8, return `encoding::utf8::invalid`.
  export fn tostr(cstr: *const char) (const str | utf8::invalid);

  // Converts a C string with a given length to a Hare string. If the string is
  // not valid UTF-8, return `encoding::utf8::invalid`.
  export fn tostrn(cstr: *const char, length: size) (const str | utf8::invalid);

  // Converts a Hare string to a C string. The result is allocated; the caller
  // must free it when they're done.
  export fn fromstr(s: const str) (*char | nomem);

  // Converts a Hare string to a C string. The result is stored into a
  // user-supplied buffer. Returns nomem if the buffer does not provide enough
  // space.
  export fn fromstr_buf(s: const str, sl: []char) (*char | nomem);

  // Converts a NUL-terminated Hare string to a C string. Aborts if the input
  // string isn't NUL-terminated. The result is borrowed from the input.
  export fn nulstr(s: const str) *const char;

  // Converts a non-NUL-terminated Hare string to a *const `char`. The return
  // value is borrowed from the input, except in the case of an empty string, in
  // which case it is statically allocated.
  //
  // Use with caution!
  export fn unterminatedstr(s: const str) *const char;

}
