use encoding::utf8;

// Import `encoding::utf8` to use these exported functions.
export namespace utf8 {

  // Initializes a new UTF-8 decoder. You may copy the decoder to save its state.
  export fn decode(src: []u8) decoder;

  // Returns the next rune from a decoder. done is returned when there are no
  // remaining codepoints.
  //
  // If an invalid UTF-8 sequence is encountered, the position of the decoder is
  // set to immediately after the first invalid byte.
  export fn next(d: *decoder) (rune | done | more | invalid);

  // Returns the previous rune from a decoder. done is returned when there are no
  // previous codepoints.
  export fn prev(d: *decoder) (rune | done | more | invalid);

  // Returns a subslice from the next byte in the decoder to the end of the slice.
  export fn remaining(d: *decoder) []u8;

  // Return a subslice from the position of the first decoder to the position of
  // the second decoder. The decoders must originate from the same slice and the
  // position of the second decoder must not be before the position of the first
  // one.
  export fn slice(begin: *decoder, end: *decoder) []u8;

  // Returns the position of the decoder. When possible, it's generally considered
  // more idiomatic to use other functions in this module, such as `remaining`
  // and `slice`.
  export fn position(d: *decoder) size;

  // Returns void if a given byte slice contains only valid UTF-8 sequences,
  // otherwise returns invalid.
  export fn validate(src: []u8) (void | invalid);

  // Encodes a rune as UTF-8 and returns the result as a slice. The return value
  // is statically allocated, and will not be consistent after subsequent calls to
  // encoderune.
  export fn encoderune(r: rune) []u8;

  // Returns the size of a rune, in octets, when encoded as UTF-8.
  export fn runesz(r: rune) size;

  // Returns the expected length of a UTF-8 codepoint in bytes given its first
  // byte, or `invalid` if the given byte doesn't begin a valid UTF-8 sequence.
  export fn utf8sz(c: u8) (size | invalid);

  // Returns a human-friendly string for `invalid`.
  export fn strerror(err: invalid) str;

}
