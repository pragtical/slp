// Use `import encoding.html` for HTML support. The module provides `escape`, `unescape`, `EscapeConfig` and `UnescapeConfig`.
module html

  // escape converts special characters in the input, specifically "<", ">", and "&"
  // to HTML-safe sequences. If `quote` is set to true (which is default), quotes in
  // HTML will also be translated. Both double and single quotes will be affected.
  // **Note:** escape() supports funky accents by doing nothing about them. V's UTF-8
  // support through `string` is robust enough to deal with these cases.
  pub fn escape(input string, config EscapeConfig) string

  // unescape converts entities like "&lt;" to "<". By default it is the converse of `escape`.
  // Each entity is decoded once; decoding `&amp;#34;` returns `&#34;`.
  // If `all` is set to true, it handles named, numeric, and hex values - for example,
  // `'&apos;'`, `'&#39;'`, and `'&#x27;'` then unescape to "'".
  // Unknown entities are preserved, including a trailing `&` or unterminated name.
  pub fn unescape(input string, config UnescapeConfig) string
  // Options for escape in `encoding.html`. Pass to `html.escape()`.
  pub struct EscapeConfig {
  pub:

    // Defaults to `true` when omitted from the `EscapeConfig` initializer.
    quote bool
  }
  // Options for unescape in `encoding.html`. Pass to `html.unescape()`.
  pub struct UnescapeConfig {
  pub:

    // all decodes named and numeric references. Numeric references to zero, surrogates,
    // or values above U+10FFFF become U+FFFD.
    all bool
  }
