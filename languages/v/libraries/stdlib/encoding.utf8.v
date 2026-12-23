// `reverse` reverses decoded Unicode code points. Each invalid UTF-8 byte becomes the replacement character U+FFFD, including when the input contains only one byte.
module utf8

  // as_bytes returns the original UTF-8 bytes.
  pub fn (s View) as_bytes() &'a []u8

  // str copies the view into a string with a trailing zero.
  pub fn (s View) str() string

  // decode_rune_at decodes the UTF-8 sequence that starts at the byte offset index of s.
  // It returns the rune and the number of bytes that encode it, like Go's
  // utf8.DecodeRuneInString(s[index:]):
  // a valid sequence returns its rune and a size from 1 to 4;
  // an invalid or truncated sequence returns U+FFFD and a size of 1;
  // an index outside of s, which is any index when s is empty, returns U+FFFD and a size of 0.
  // A U+FFFD that is really in s has a size of 3, so the size tells the three cases apart.
  pub fn decode_rune_at(s string, index int) (rune, int)

  // get_rune convert a UTF-8 unicode codepoint in string[index] into a UTF-32 encoded rune.
  // It returns U+FFFD, the Unicode replacement character, for an invalid sequence and for an
  // index outside of s, which is any index when s is empty. A NUL byte in s returns rune(0).
  // Use decode_rune_at to also get the size, which tells these cases apart.
  pub fn get_rune(s string, index int) rune

  // is_control return true if the rune is control code
  pub fn is_control(r rune) bool

  // is_global_punct return true if the string[index] byte of is the start of a global unicode punctuation
  pub fn is_global_punct(s string, index int) bool

  // is_letter returns true if the rune is unicode letter or in unicode category L
  pub fn is_letter(r rune) bool

  // is_number returns true if the rune is unicode number or in unicode category N
  pub fn is_number(r rune) bool

  // is_punct returns true if the rune starting at the byte offset index belongs to
  // a Unicode punctuation category. It recognizes punctuation from every script,
  // with the same Unicode 15.0.0 membership as is_global_punct.
  pub fn is_punct(s string, index int) bool

  // is_rune_global_punct return true if the input unicode is a global unicode punctuation
  pub fn is_rune_global_punct(r rune) bool

  // is_rune_punct return true if the input unicode is a unicode punctuation
  pub fn is_rune_punct(r rune) bool

  // is_space returns true if the rune is character in unicode category Z with property white space or the following character set:
  // ```
  // `\t`, `\n`, `\v`, `\f`, `\r`, ` `, 0x85 (NEL), 0xA0 (NBSP)
  // ```
  pub fn is_space(r rune) bool

  // len return the length as number of unicode chars from a string
  pub fn len(s string) int

  // raw_index - get the raw unicode character from the UTF-8 string by the given index value as UTF-8 string.
  // example: utf8.raw_index('我是V Lang', 1) => '是'
  pub fn raw_index(s string, index int) string

  // reverse - returns a reversed string.
  // A byte that is not part of a valid UTF-8 sequence counts as one rune, as in `len`,
  // and is returned as U+FFFD, whatever the length of the string.
  // example: utf8.reverse('你好世界hello world') => 'dlrow olleh界世好你'.
  pub fn reverse(s string) string

  // to_lower return an lowercase string from a string
  pub fn to_lower(s string) string

  // to_upper return an uppercase string from a string
  pub fn to_upper(s string) string

  // validate reports if data consists of valid UTF-8 runes
  pub fn validate(data &u8, len int) bool

  // validate_str reports if str consists of valid UTF-8 runes
  pub fn validate_str(str string) bool

  // view returns a borrowed view when `bytes` contains valid UTF-8.
  // Keep the source bytes unchanged while the view is in use.
  pub fn view(bytes &'a []u8) ?View['a]

  // View borrows a validated UTF-8 byte array. The bytes may contain zeroes
  // and need no trailing zero. Call `str` when an owned V string is needed.
  // View is available in ownership mode.
  pub struct View {
  }
