// `strings` provides utilities for efficiently processing large strings.
module strings

  // after(6) returns 'world'
  // buf == 'hello world'
  pub fn (s Builder) after(n int) string

  // byte_at returns a byte, located at a given index `i`.
  // Note: it can panic, if there are not enough bytes in the strings builder yet.
  pub fn (s Builder) byte_at(n int) u8

  // cut_last cuts the last `n` bytes from the buffer and returns them.
  // `n` is clamped to the buffer: when it is larger than the length of the buffer,
  // the whole buffer is cut and returned. A negative or zero `n` cuts nothing,
  // and returns an empty string.
  pub fn (s Builder) cut_last(n int) string

  // cut_to cuts the string after `pos` and returns it.
  // if `pos` is superior to builder length, returns an empty string
  // and cancel further operations
  // A negative `pos` is treated as 0: the whole buffer is cut and returned.
  pub fn (s Builder) cut_to(pos int) string

  // drain_builder writes all of the `other` builder content, then re-initialises
  // `other`, so that the `other` strings builder is ready to receive new content.
  pub fn (s Builder) drain_builder(mut other Builder, other_new_cap int)

  // ensure_cap ensures that the buffer has enough space for at least `n` bytes by growing the buffer if necessary.
  pub fn (s Builder) ensure_cap(n int)

  // free frees the memory block, used for the buffer.
  // Note: do not use the builder, after a call to free().
  pub fn (s Builder) free()

  // go_back discards the last `n` bytes from the buffer.
  // `n` is clamped to the buffer: when it is larger than the length of the buffer,
  // the whole buffer is discarded. A negative or zero `n` does nothing.
  pub fn (s Builder) go_back(n int)

  // go_back_to resets the buffer to the given position `pos`.
  // Note: pos should be < than the existing buffer length.
  // A `pos` that is larger than the length of the buffer does nothing.
  // A negative `pos` is treated as 0: the buffer is emptied.
  pub fn (s Builder) go_back_to(pos int)

  // grow_len grows the length of the buffer by `n` bytes if necessary
  pub fn (s Builder) grow_len(n int)

  // indent formats a string by applying structured indentation based on block delimiters.
  // It processes the input string `s` and writes the formatted output to the `Builder` `b`.
  // The function preserves content inside string literals (both single and double quotes) and
  // configures indentation behavior through the `param` structure.
  //
  // Key behaviors:
  // 1. Removes existing indentation at the beginning of lines.
  // 2. Applies new indentation based on block nesting levels.
  // 3. Ignores block delimiters and formatting characters inside string literals.
  // 4. Keeps empty blocks (e.g., {}) on the same line.
  // 5. Inserts newlines after `block_start` and before `block_end` (except for empty blocks).
  // 6. Maintains existing line breaks from the input.
  //
  // Example:
  // ```v
  // import strings
  // input := 'User{name:"John" settings:{theme:"dark"}}'
  // mut b := strings.new_builder(64)
  // b.indent(input, indent_count: 2)
  // println(b.str()) // Formatted output: 'User{\n  name:"John" settings:{\n    theme:"dark"\n  }\n}'
  // ```
  pub fn (s Builder) indent(s string, param IndentParam)

  // last_n(5) returns 'world'
  // buf == 'hello world'
  pub fn (s Builder) last_n(n int) string

  // reuse_as_plain_u8_array allows using the Builder instance as a plain []u8 return value.
  // It is useful, when you have accumulated data in the builder, that you want to
  // pass/access as []u8 later, without copying or freeing the buffer.
  // NB: you *should NOT use* the string builder instance after calling this method.
  // Use only the return value after calling this method.
  pub fn (s Builder) reuse_as_plain_u8_array() []u8

  // spart returns a copy of the `n` bytes of the buffer, that start at `start_pos`, as a string.
  // The requested range is clamped to the buffer: only the bytes of it that exist are
  // returned. The result is shorter than `n` (or empty), when the range reaches outside
  // of the buffer, and it is empty, when `n` is negative or zero.
  pub fn (s Builder) spart(start_pos int, n int) string

  // str returns a copy of all of the accumulated buffer content.
  // Note: after a call to b.str(), the builder b will be empty, and could be used again.
  // The returned string *owns* its own separate copy of the accumulated data that was in
  // the string builder, before the .str() call.
  pub fn (s Builder) str() string

  // write implements the io.Writer interface, that is why it returns how many bytes were written to the string builder.
  pub fn (s Builder) write(data []u8) !int

  // write_byte appends a single `data` byte to the accumulated buffer
  pub fn (s Builder) write_byte(data u8)

  // write_decimal appends a decimal representation of `n` without dynamic allocation.
  // The higher order digits come first, i.e. 6123 will be written
  // with the digit `6` first, then `1`, then `2` and `3` last.
  pub fn (s Builder) write_decimal(n i64)

  // write_ptr appends `len` bytes from `ptr` to the accumulated buffer.
  pub fn (s Builder) write_ptr(ptr &u8, len int)

  // write_repeated_rune appends multiple copies of the same rune to the accumulated buffer.
  // An invalid rune is written as U+FFFD, see `write_rune`.
  pub fn (s Builder) write_repeated_rune(r rune, count int)

  // write_rune appends a single rune to the accumulated buffer.
  // An invalid rune (a surrogate half in 0xD800..0xDFFF, or a value above 0x10FFFF)
  // is written as U+FFFD, the replacement character.
  pub fn (s Builder) write_rune(r rune)

  // write_runes appends all the given runes to the accumulated buffer.
  // An invalid rune is written as U+FFFD, see `write_rune`.
  pub fn (s Builder) write_runes(runes []rune)

  // write_string appends the string `s` to the buffer.
  pub fn (s Builder) write_string(s string)

  // write_string2 appends the strings `s1` and `s2` to the buffer.
  pub fn (s Builder) write_string2(s1 string, s2 string)

  // write_u8 appends a single `data` byte to the accumulated buffer
  pub fn (s Builder) write_u8(data u8)

  // write_u_decimal appends a decimal representation of the unsigned number `n` into the
  // builder `b`, without dynamic allocation. Unlike `write_decimal`, it covers the entire
  // `u64` range (values above `max_i64`). The higher order digits come first, i.e. 6123
  // will be written with the digit `6` first, then `1`, then `2` and `3` last.
  pub fn (s Builder) write_u_decimal(n u64)

  // writeln appends the string `s`, and then a newline character.
  pub fn (s Builder) writeln(s string)

  // writeln2 appends two strings: `s1` + `\n`, and `s2` + `\n`, to the buffer.
  pub fn (s Builder) writeln2(s1 string, s2 string)

  // render returns the rows formatted into aligned columns without clearing them.
  // Missing cells are empty, and the final column is not padded.
  // It panics if the requested column width overflows int.
  pub fn (s TabWriter) render() string

  // reset clears all collected rows while keeping the configuration.
  pub fn (s TabWriter) reset()

  // write_row appends a copy of the row of columns. Cell contents are preserved literally.
  pub fn (s TabWriter) write_row(cols []string)

  // center returns `s` centered in a field of at least `width` runes, padded
  // with `pad`. When the padding cannot be split evenly, the extra padding is
  // placed on the right. Each side starts at the beginning of `pad`.
  // Empty padding and widths no greater than the rune count leave `s` unchanged.
  pub fn center(s string, width int, pad string) string

  // contains_rune reports whether s contains the rune r anywhere.
  pub fn contains_rune(s string, r rune) bool

  // cut slices s around the first instance of sep, returning the text before and
  // after sep. The found result reports whether sep appears in s. If sep does not
  // appear, cut returns s, "", false. Mirrors Go's strings.Cut.
  // An empty sep matches at the start, returning "", s, true.
  pub fn cut(s string, sep string) (string, string, bool)

  // cut_prefix returns s without the provided leading prefix and reports whether
  // it found the prefix. Mirrors Go's strings.CutPrefix.
  // It removes at most one prefix. An empty prefix always matches and leaves s unchanged.
  pub fn cut_prefix(s string, prefix string) (string, bool)

  // cut_suffix returns s without the provided trailing suffix and reports whether
  // it found the suffix. Mirrors Go's strings.CutSuffix.
  // It removes at most one suffix. An empty suffix always matches and leaves s unchanged.
  pub fn cut_suffix(s string, suffix string) (string, bool)

  // dice_coefficient implements the Sørensen–Dice coefficient.
  // It finds the similarity between two strings, and returns a coefficient
  // between 0.0 (not similar) and 1.0 (exact match).
  pub fn dice_coefficient(s1 string, s2 string) f32

  // equal_fold reports whether a and b are equal under ASCII case folding
  // (Go's strings.EqualFold, ASCII subset). Non-ASCII bytes compare exactly,
  // so it is allocation-free unlike a.to_lower() == b.to_lower().
  pub fn equal_fold(a string, b string) bool

  // find_between_pair_rune returns the string found between the pair of marks defined by `start` and `end`.
  // As opposed to the `find_between`, `all_after*`, `all_before*` methods defined on the
  // `string` type, this function can extract content between *nested* marks in `input`.
  // If `start` and `end` marks are nested in `input`, the characters
  // between the *outermost* mark pair is returned. It is expected that `start` and `end`
  // marks are *balanced*, meaning that the amount of `start` marks equal the
  // amount of `end` marks in the `input`. An empty string is returned otherwise.
  // Using two identical marks as `start` and `end` results in undefined output behavior.
  // find_between_pair_rune is inbetween the fastest and slowest in the find_between_pair_* family of functions.
  // Example: assert strings.find_between_pair_rune('(V) (NOT V)',`(`,`)`) == 'V'
  // Example: assert strings.find_between_pair_rune('s {X{Y}} s',`{`,`}`) == 'X{Y}'
  pub fn find_between_pair_rune(input string, start rune, end rune) string

  // find_between_pair_string returns the string found between the pair of marks defined by `start` and `end`.
  // As opposed to the `find_between`, `all_after*`, `all_before*` methods defined on the
  // `string` type, this function can extract content between *nested* marks in `input`.
  // If `start` and `end` marks are nested in `input`, the characters
  // between the *outermost* mark pair is returned. It is expected that `start` and `end`
  // marks are *balanced*, meaning that the amount of `start` marks equal the
  // amount of `end` marks in the `input`. An empty string is returned otherwise.
  // Using two identical marks as `start` and `end` results in undefined output behavior.
  // find_between_pair_string is the slowest in the find_between_pair_* function family.
  // Example: assert strings.find_between_pair_string('/*V*/ /*NOT V*/','/*','*/') == 'V'
  // Example: assert strings.find_between_pair_string('s {{X{{Y}}}} s','{{','}}') == 'X{{Y}}'
  pub fn find_between_pair_string(input string, start string, end string) string

  // find_between_pair_byte returns the string found between the pair of marks defined
  // by `start` and `end`.
  // As opposed to the `find_between`, `all_after*`, `all_before*` methods defined on the
  // `string` type, this function can extract content between *nested* marks in `input`.
  // If `start` and `end` marks are nested in `input`, the characters
  // between the *outermost* mark pair is returned. It is expected that `start` and `end`
  // marks are *balanced*, meaning that the amount of `start` marks equal the
  // amount of `end` marks in the `input`. An empty string is returned otherwise.
  // Using two identical marks as `start` and `end` results in undefined output behavior.
  // find_between_pair_byte is the fastest in the find_between_pair_* family of functions.
  // Example: assert strings.find_between_pair_u8('(V) (NOT V)',`(`,`)`) == 'V'
  // Example: assert strings.find_between_pair_u8('s {X{Y}} s',`{`,`}`) == 'X{Y}'
  pub fn find_between_pair_u8(input string, start u8, end u8) string

  // get_close_matches returns candidates above the required cutoff, most similar first.
  // Scores use levenshtein_distance_percentage on the 0..100 scale. Equal scores
  // retain candidate order. A cutoff of 60 is a typical fuzzy threshold; no default
  // argument is supplied. Panics if cutoff is NaN or outside 0..100.
  pub fn get_close_matches(word string, candidates []string, cutoff f32) []string

  // hamming_distance uses the Hamming Distance algorithm to calculate
  // the distance between two strings `a` and `b` (lower is closer).
  pub fn hamming_distance(a string, b string) int

  // hamming_similarity uses the Hamming Distance algorithm to calculate the distance between two strings `a` and `b`.
  // It returns a coefficient between 0.0 (not similar) and 1.0 (exact match).
  pub fn hamming_similarity(a string, b string) f32

  // indent prefixes every line of s with prefix, except the first one when
  // skip_first is true. It complements the builtin margin/indent helpers
  // (string.strip_margin, string.trim_indent), which remove indentation,
  // while indent adds it — e.g. for nested code generation or quoted blocks.
  pub fn indent(s string, prefix string, skip_first bool) string

  // jaro_similarity uses the Jaro Distance algorithm to calculate
  // the distance between two strings `a` and `b`.
  // It returns a coefficient between 0.0 (not similar) and 1.0 (exact match).
  pub fn jaro_similarity(a string, b string) f64

  // jaro_winkler_similarity uses the Jaro Winkler Distance algorithm to calculate
  // the distance between two strings `a` and `b`.
  // It returns a coefficient between 0.0 (not similar) and 1.0 (exact match).
  // The scaling factor(`p=0.1`) in Jaro-Winkler gives higher weight to prefix
  // similarities, making it especially effective for cases where slight misspellings
  // or prefixes are common.
  pub fn jaro_winkler_similarity(a string, b string) f64

  // last_index_any returns the byte index of the last occurrence in s of any
  // byte of chars, or -1 if there is none.
  pub fn last_index_any(s string, chars string) int

  // levenshtein_distance uses the Levenshtein Distance algorithm to calculate
  // the distance between between two strings `a` and `b` (lower is closer).
  pub fn levenshtein_distance(a string, b string) int

  // levenshtein_distance_percentage calculates string similarity as a percentage (higher is closer).
  // Two empty strings are identical and return 100 percent.
  pub fn levenshtein_distance_percentage(a string, b string) f32

  // new_builder returns a new string builder, with an initial capacity of `initial_size`.
  pub fn new_builder(initial_size int) Builder

  // pad_left returns `s` left-padded with `pad` to at least `width` runes.
  // If `s` is already at least `width` runes long, or `pad` is empty, `s` is
  // returned unchanged. `pad` may be more than one rune; it is repeated (and
  // truncated on the right) to fill the missing width.
  pub fn pad_left(s string, width int, pad string) string

  // pad_right returns `s` right-padded with `pad` to at least `width` runes.
  // Empty padding and widths no greater than the rune count leave `s` unchanged.
  // Multi-rune padding is repeated and truncated on the right to fill the missing width.
  pub fn pad_right(s string, width int, pad string) string
  // Random using the `strings` API. Import `strings` and call `strings.random`.
  pub fn random(n int) string

  // strings.repeat returns a string with `n` repetitions of the character `c`.
  // It returns an empty string if `n` is 0 or negative.
  pub fn repeat(c u8, n int) string

  // strings.repeat_string returns a string with `n` repetitions of the substring `s`.
  // It returns an empty string if `n` is 0 or negative, or if `s` is empty.
  // Note: strings.repeat, that repeats a single byte, is faster than
  // strings.repeat_string called for a 1 char string.
  pub fn repeat_string(s string, n int) string

  // split_after splits s at every occurrence of sep, keeping sep at the end of
  // each piece (Go's strings.SplitAfter). The final piece has no separator.
  // An empty sep returns [s] (Go splits per UTF-8 sequence there; vlib keeps
  // the simple, documented behavior).
  pub fn split_after(s string, sep string) []string

  // split_capital returns an array containing the contents of `s` split by capital letters.
  // Example: assert strings.split_capital('XYZ') == ['X', 'Y', 'Z']
  // Example: assert strings.split_capital('XYStar') == ['X', 'Y', 'Star']
  pub fn split_capital(s string) []string

  // zfill pads `s` on the left with zeros to at least `width` runes, placing
  // a leading ASCII sign (`+` or `-`) before the zeros. The input need not be numeric.
  // Widths no greater than the rune count leave `s` unchanged.
  pub fn zfill(s string, width int) string

  // IndentParam holds configuration parameters for the indent() function
  pub struct IndentParam {
  pub:

    // Character that ends a new block (- indent)
    block_end rune

    // Character that starts a new block (+ indent)
    block_start rune

    // Character used for indentation (space or tab)
    indent_char rune

    // Number of indent_char per indentation level
    indent_count int

    // Initial indentation level (0 = no initial indent)
    starting_level int
  }

  // TabWriter collects tabular rows and aligns their columns with spaces.
  // Widths count runes, not terminal display columns. Rows are added with
  // write_row; render returns the aligned text. Negative sizes are treated as zero.
  pub struct TabWriter {
  pub:

    // Minimum content width before padding.
    min_width int

    // Extra spacing after each column except the last.
    padding int
  }

  // strings.Builder is used to efficiently append many strings to a large
  // dynamically growing buffer, then use the resulting large string. Using
  // a string builder is much better for performance/memory usage than doing
  // constantly string concatenation.
  pub type Builder
