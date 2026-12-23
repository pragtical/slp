use bytes;

// Import `bytes` to use these exported functions.
export namespace bytes {

  // Returns true if a byte slice contains a byte or a sequence of bytes.
  export fn contains(haystack: []u8, needles: (u8 | []u8)...) bool;

  // Returns true if "in" has the given prefix, false otherwise
  export fn hasprefix(in: []u8, prefix: []u8) bool;

  // Returns true if "in" has the given suffix, false otherwise
  export fn hassuffix(in: []u8, suffix: []u8) bool;

  // Returns true if the two byte sequences are identical.
  //
  // This function should NOT be used with sensitive data such as cryptographic
  // hashes. In such a case, the constant-time `crypto::compare` should be used
  // instead.
  export fn equal(a: []u8, b: []u8) bool;

  // Returns the offset of the first instance of "needle" in a "haystack" of
  // bytes, or void if it is not found.
  export fn index(haystack: []u8, needle: (u8 | []u8)) (size | void);

  // Returns the offset of the last instance of "needle" in a "haystack" of
  // bytes, or void if it is not found.
  export fn rindex(haystack: []u8, needle: (u8 | []u8)) (size | void);

  // Reverses a slice of bytes in place.
  export fn reverse(b: []u8) void;

  // Tokenizes a byte slice, returning an iterator that yields tokens from the
  // slice delimited by one of any number of delimiter bytes. If the input slice
  // begins with or ends with a delimiter, an empty slice is returned respectively
  // as the first and last call to `next_token`.
  //
  // The variadic argument slice is borrowed from the caller, who should take care
  // to ensure that it is valid for the lifetime of the tokenizer.
  //
  // The caller must ensure that at least one delimiter is provided and that the
  // length of the slice is less than `types::I64_MAX`.
  export fn tokenize(in: []u8, delim: u8...) tokenizer;

  // Like `tokenize`, but tokenizes the slice in reverse, such that the first
  // call to `next_token` returns the last token and the last call returns the
  // first token.
  export fn rtokenize(in: []u8, delim: u8...) tokenizer;

  // Returns the next token from a `tokenizer` and advances the cursor.
  export fn next_token(s: *tokenizer) ([]u8 | done);

  // Returns the next token from a `tokenizer` without advancing the cursor.
  export fn peek_token(s: *tokenizer) ([]u8 | done);

  // Returns the remainder of the input slice from a `tokenizer` ahead of the
  // token cursor.
  export fn remaining_tokens(s: *tokenizer) []u8;

  // Splits a byte slice into tokens delimited by 'delim', starting at the
  // beginning of the slice, and returning a slice of up to N tokens. The caller
  // must free the returned slice. The slices within the result are borrowed from
  // 'in'.
  //
  // The caller must ensure that 'delim' is not empty. The caller must free the
  // result after use.
  export fn splitn(in: []u8, delim: []u8, n: size) ([][]u8 | nomem);

  // Splits a byte slice into tokens delimited by 'delim', starting at the end of
  // the slice, and returning a slice of up to N tokens. The caller must free the
  // returned slice. The slices within the result are borrowed from 'in'.
  //
  // The caller must ensure that 'delim' is not empty. The caller must free the
  // result after use.
  export fn rsplitn(in: []u8, delim: []u8, n: size) ([][]u8 | nomem);

  // Splits a byte slice into tokens delimited by byte present in 'delim' (see
  // `tokenize` for details).
  //
  // The caller must free the returned slice. The byte slices within the slice are
  // borrowed from 'in'.
  //
  // The caller must ensure that 'delim' is not empty.
  export fn split(in: []u8, delim: []u8) ([][]u8 | nomem);

  // Returns the input slice "cut" along the first instance of a delimiter,
  // returning everything up to the delimiter, and everything after the delimiter,
  // in a tuple. The contents are borrowed from the input slice.
  //
  // The caller must ensure that 'delimiter' is not an empty slice.
  export fn cut(in: []u8, delim: ([]u8 | u8)) ([]u8, []u8);

  // Returns the input slice "cut" along the last instance of a delimiter,
  // returning everything up to the delimiter, and everything after the delimiter,
  // in a tuple. The contents are borrowed from the input slice.
  //
  // The caller must ensure that 'delimiter' is not an empty slice.
  export fn rcut(in: []u8, delim: ([]u8 | u8)) ([]u8, []u8);

  // Returns a slice (borrowed from given input slice) after trimming off of
  // the start of the input slice the bytes in the given list, which must not be
  // empty.
  export fn ltrim(in: []u8, trim: u8...) []u8;

  // Returns a slice (borrowed from given input slice) after trimming off of
  // the end of the input slice the bytes in the given list, which must not be
  // empty.
  export fn rtrim(in: []u8, trim: u8...) []u8;

  // Returns a slice (borrowed from given input slice) after trimming off of
  // the both ends of the input slice the bytes in the given list, which must not
  // be empty.
  export fn trim(in: []u8, trim: u8...) []u8;

  // Sets all bytes in a slice to zero. This is suitable for erasing private data
  // from a slice.
  export fn zero(buf: []u8) void;

}
