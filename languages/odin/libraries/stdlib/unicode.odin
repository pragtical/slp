import "core:unicode"


// Data and procedures to test properties of `Unicode` code points.
package unicode
  // Binary search for `unicode`. When `n != 0 && c >= table[t]`, returns `t`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/letter.odin#L17)
  binary_search :: proc(c: $T, table: []T, length, stride: int, loc := #caller_location) -> int

  // Check to see if the rune `r` is in `range`
  in_range :: proc(r: rune, range: Range) -> bool
  // Test whether the input is combining under the rules of `unicode`.
  is_combining :: proc(r: rune) -> bool
  // Test whether the input is control under the rules of `unicode`.
  is_control :: proc(r: rune) -> bool

  // Returns true if the rune `r` is in the General Category Nd
  is_decimal :: proc(r: rune) -> bool

  // This function determincs if a rune is a digit. To be a digit the charage either has a Numeric_Type of Digit or Decimal.
  is_digit :: proc(r: rune) -> bool

  // Extended_Pictographic
  is_emoji_extended_pictographic :: proc(r: rune) -> bool

  // Emoji_Modifier
  is_emoji_modifier :: proc(r: rune) -> bool

  // General_Category=Enclosing_Mark
  is_enclosing_mark :: proc(r: rune) -> bool

  // For grapheme text segmentation, from Unicode TR 29 Rev 43:
  is_gcb_extend_class :: proc(r: rune) -> bool

  // For grapheme text segmentation, from Unicode TR 29 Rev 43:
  is_gcb_prepend_class :: proc(r: rune) -> bool

  // Grapheme_Extend
  is_grapheme_extend :: proc(r: rune) -> bool
  // Test whether the input is graphic under the rules of `unicode`.
  is_graphic :: proc(r: rune) -> bool

  // Hangul_Syllable_Type=Leading_Jamo
  is_hangul_syllable_leading :: proc(r: rune) -> bool

  // Hangul_Syllable_Type=LV_Syllable
  is_hangul_syllable_lv :: proc(r: rune) -> bool

  // Hangul_Syllable_Type=LVT_Syllable
  is_hangul_syllable_lvt :: proc(r: rune) -> bool

  // Hangul_Syllable_Type=Trailing_Jamo
  is_hangul_syllable_trailing :: proc(r: rune) -> bool

  // Hangul_Syllable_Type=Vowel_Jamo
  is_hangul_syllable_vowel :: proc(r: rune) -> bool

  // Indic_Conjunct_Break=Consonant
  is_indic_conjunct_break_consonant :: proc(r: rune) -> bool

  // Indic_Conjunct_Break=Extend
  is_indic_conjunct_break_extend :: proc(r: rune) -> bool

  // Indic_Conjunct_Break=Linker
  is_indic_conjunct_break_linker :: proc(r: rune) -> bool

  // Indic_Syllabic_Category=Consonant_Preceding_Repha
  is_indic_consonant_preceding_repha :: proc(r: rune) -> bool

  // Indic_Syllabic_Category=Consonant_Prefixed
  is_indic_consonant_prefixed :: proc(r: rune) -> bool

  // Return true if the rune `r` is a letter. Being a letter means that the rune has the Unicode general category property of L. In practice, the character will have a general category property of Ll, Lm, Lo, Lt, or Lu.
  is_letter :: proc(r: rune) -> bool
  // Test whether the input is lower under the rules of `unicode`.
  is_lower :: proc(r: rune) -> bool

  // General_Category=Nonspacing_Mark
  is_nonspacing_mark :: proc(r: rune) -> bool

  // Checks to see if the rune `r` is a number. This means the rune is a member of the general category Nd, Nl, or No.
  is_number :: proc(r: rune) -> bool

  // Prepended_Concatenation_Mark
  is_prepended_concatenation_mark :: proc(r: rune) -> bool

  // Returns true for Unicode characters which are reasonably likely to have a well-behaved printable representation: - letters - numbers - punctuation - symbols - ASCII space (0x20)
  is_print :: proc(r: rune) -> bool
  // Test whether the input is punct under the rules of `unicode`.
  is_punct :: proc(r: rune) -> bool

  // Regional_Indicator
  is_regional_indicator :: proc(r: rune) -> bool
  // Test whether the input is space under the rules of `unicode`.
  is_space :: proc(r: rune) -> bool

  // General_Category=Spacing_Mark
  is_spacing_mark :: proc(r: rune) -> bool
  // Test whether the input is symbol under the rules of `unicode`.
  is_symbol :: proc(r: rune) -> bool
  // Test whether the input is title under the rules of `unicode`. Returns `is_upper(r) && is_lower(r)`.
  is_title :: proc(r: rune) -> bool
  // Test whether the input is upper under the rules of `unicode`.
  is_upper :: proc(r: rune) -> bool

  // Return values:
  normalized_east_asian_width :: proc(r: rune) -> int

  // simple_fold iterates over the Unicode code points equivalent under the Unicode defined simple case folding. simple_fold returns the smallest rune > r if one exists, or the smallest rune >= 0. If no valid Unicode code point exists, r is returned.
  simple_fold :: proc(r: rune) -> rune
  // Convert the case of an ASCII letter. Other byte values pass through unchanged.
  to_lower :: proc(r: rune) -> rune
  // Convert the input to title.
  to_title :: proc(r: rune) -> rune
  // Convert the case of an ASCII letter. Other byte values pass through unchanged.
  to_upper :: proc(r: rune) -> rune
