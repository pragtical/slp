// Use `import toml.decoder` for decoder support. The module provides `decode_quoted_escapes` and `Decoder`.
module decoder

  // decode decodes certain `ast.Value`'s and all it's children.
  pub fn (s Decoder) decode(mut n ast.Value) !

  // decode_quoted_escapes returns an error for any disallowed escape sequences.
  // Delimiters in TOML has significant meaning:
  // - `'`/`'''` delimits *literal* strings (WYSIWYG / What-you-see-is-what-you-get)
  // - `"`/`"""` delimits *basic* strings
  //
  // Allowed escapes in *basic* strings are:
  // - `\b` - backspace (U+0008)
  // - `\t` - tab (U+0009)
  // - `\n` - linefeed (U+000A)
  // - `\f` - form feed (U+000C)
  // - `\r` - carriage return (U+000D)
  // - `\"` - quote (U+0022)
  // - `\\` - backslash (U+005C)
  // - `\uXXXX` - Unicode (U+XXXX)
  // - `\UXXXXXXXX` - Unicode (U+XXXXXXXX)
  pub fn decode_quoted_escapes(mut q ast.Quoted) !

  // Decoder decode special sequences in a tree of TOML `ast.Value`'s.
  pub struct Decoder {
  pub:
    // Scanner referenced by `Decoder`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    scanner &scanner.Scanner
  }
