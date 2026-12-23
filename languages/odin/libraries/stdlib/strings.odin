import "core:strings"

// Use `import "core:strings"` for strings support. The module provides `ascii_set_contains`, `ascii_set_make`, `builder_cap` and `builder_destroy`.
package strings

  // Determines if a given char is contained within an Ascii_Set.
  ascii_set_contains :: proc(as: Ascii_Set, c: byte) -> (res: bool)

  // Creates an Ascii_Set with unique characters from the input string.
  ascii_set_make :: proc(chars: string) -> (as: Ascii_Set, ok: bool)

  // Returns the capacity of the Builder's buffer, in bytes
  builder_cap :: proc(b: Builder) -> (res: int)

  // Deletes the Builder byte buffer content
  builder_destroy :: proc(b: ^Builder, loc := #caller_location)

  // Creates a Builder from a slice of bytes with the same slice length as its capacity. Used in fmt.bprint*
  builder_from_bytes :: proc(backing: []byte) -> (res: Builder)

  // Reserves the Builder byte buffer to a specific capacity, when it's higher than before
  builder_grow :: proc(b: ^Builder, cap: int, loc := #caller_location) -> (err: runtime.Allocator_Error)

  // Initializes a Builder with specified length and capacity `len`. It replaces the existing `buf`
  builder_init_len :: proc(b: ^Builder, len: int, allocator := context.allocator, loc := #caller_location) -> (res: ^Builder, err: runtime.Allocator_Error)

  // Initializes a Builder with specified length `len` and capacity `cap`. It replaces the existing `buf`
  builder_init_len_cap :: proc(b: ^Builder, len, cap: int, allocator := context.allocator, loc := #caller_location) -> (res: ^Builder, err: runtime.Allocator_Error)

  // Initializes an empty Builder It replaces the existing `buf`
  builder_init_none :: proc(b: ^Builder, allocator := context.allocator, loc := #caller_location) -> (res: ^Builder, err: runtime.Allocator_Error)

  // Returns the length of the Builder's buffer, in bytes
  builder_len :: proc(b: Builder) -> (res: int)

  // Produces a Builder with specified length and capacity `len`.
  builder_make_len :: proc(len: int, allocator := context.allocator, loc := #caller_location) -> (res: Builder, err: runtime.Allocator_Error)

  // Produces a Builder with specified length `len` and capacity `cap`.
  builder_make_len_cap :: proc(len, cap: int, allocator := context.allocator, loc := #caller_location) -> (res: Builder, err: runtime.Allocator_Error)

  // Produces an empty Builder
  builder_make_none :: proc(allocator := context.allocator, loc := #caller_location) -> (res: Builder, err: runtime.Allocator_Error)

  // Replaces up to `n` instances of `old` in the string in a Builder `b` with the `new` string
  builder_replace :: proc(b: ^Builder, old, new: string, n: int, loc := #caller_location) -> (replaced: int, err: runtime.Allocator_Error)

  // Replaces all instances of `old` in the string in a Builder `b` with the `new` string
  builder_replace_all :: proc(b: ^Builder, old, new: string, loc := #caller_location) -> (replaced: int, err: runtime.Allocator_Error)

  // Clears the Builder byte buffer content (sets len to zero)
  builder_reset :: proc(b: ^Builder)

  // The free space left in the Builder's buffer, in bytes
  builder_space :: proc(b: Builder) -> (res: int)

  // Centers the input string within a field of specified length by adding pad string on both sides, if its length is less than the target length.
  centre_justify :: proc(str: string, length: int, pad: string, allocator := context.allocator, loc := #caller_location) -> (res: string, err: runtime.Allocator_Error)

  // Clones a string
  clone :: proc(s: string, allocator := context.allocator, loc := #caller_location) -> (res: string, err: runtime.Allocator_Error)

  // Clones a byte array `s` and appends a null-byte
  clone_from_bytes :: proc(s: []byte, allocator := context.allocator, loc := #caller_location) -> (res: string, err: runtime.Allocator_Error)

  // Clones a cstring `s` as a string
  clone_from_cstring :: proc(s: cstring, allocator := context.allocator, loc := #caller_location) -> (res: string, err: runtime.Allocator_Error)

  // Clones a string from a null-terminated cstring `ptr` and a byte length `len`
  clone_from_cstring_bounded :: proc(ptr: cstring, len: int, allocator := context.allocator, loc := #caller_location) -> (res: string, err: runtime.Allocator_Error)

  // Clones a string from a byte pointer `ptr` and a byte length `len`
  clone_from_ptr :: proc(ptr: ^byte, len: int, allocator := context.allocator, loc := #caller_location) -> (res: string, err: runtime.Allocator_Error)

  // Clones a string and appends a null-byte to make it a cstring
  clone_to_cstring :: proc(s: string, allocator := context.allocator, loc := #caller_location) -> (res: cstring, err: runtime.Allocator_Error)

  // Returns the common prefix between strings `a` and `b`
  common_prefix :: proc(a, b: string) -> string

  // Returns a combined string from the slice of strings `a` without a separator
  concatenate :: proc(a: []string, allocator := context.allocator, loc := #caller_location) -> (res: string, err: runtime.Allocator_Error)

  // Returns true when the string `substr` is contained inside the string `s`
  contains :: proc(s, substr: string) -> (res: bool)

  // Returns `true` when the string `s` contains any of the characters inside the string `chars`
  contains_any :: proc(s, chars: string) -> (res: bool)

  // Checks if rune `r` in the string `s`
  contains_rune :: proc(s: string, r: rune) -> (result: bool)
  // Contains space for `strings`. Usage: `strings.contains_space(s)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/strings/strings.odin#L346)
  contains_space :: proc(s: string) -> (res: bool)

  // Counts the number of non-overlapping occurrences of `substr` in `s`
  count :: proc(s, substr: string) -> (res: int)

  // Returns a substring of the input string `s` with the specified rune offset and length
  cut :: proc(s: string, rune_offset := int(0), rune_length := int(0)) -> (res: string)

  // Returns a substring of the input string `s` with the specified rune offset and length
  cut_clone :: proc(s: string, rune_offset := int(0), rune_length := int(0), allocator := context.allocator, loc := #caller_location) -> (res: string, err: runtime.Allocator_Error)

  // Returns whether the strings `u` and `v` are the same alpha characters, ignoring different casings Works with UTF-8 string content
  equal_fold :: proc(u, v: string) -> (res: bool)

  // Expands the input string by replacing tab characters with spaces to align to a specified tab size
  expand_tabs :: proc(s: string, tab_size: int, allocator := context.allocator, loc := #caller_location) -> (res: string, err: runtime.Allocator_Error)

  // Splits a string into a slice of substrings at each instance of one or more consecutive white space characters, as defined by `unicode.is_space`
  fields :: proc(s: string, allocator := context.allocator, loc := #caller_location) -> (res: []string, err: runtime.Allocator_Error)

  // Retrieves the first non-space substring from a mutable string reference and advances the reference. `s` is advanced from any space after the substring, or be an empty string if the substring was the remaining characters
  fields_iterator :: proc(s: ^string) -> (field: string, ok: bool)

  // Splits a string into a slice of substrings at each run of unicode code points `r` satisfying the predicate `f(r)`
  fields_proc :: proc(s: string, f: proc(rune) -> bool, allocator := context.allocator, loc := #caller_location) -> (res: []string, err: runtime.Allocator_Error)

  // Determines if a string `s` starts with a given `prefix`
  has_prefix :: proc(s, prefix: string) -> (result: bool)

  // Determines if a string `s` ends with a given `suffix`
  has_suffix :: proc(s, suffix: string) -> (result: bool)

  // Returns the index of any first char of `chars` found in `s`, -1 if not found.
  index_any :: proc(s, chars: string) -> (res: int)

  // Returns the byte offset of the first byte `c` in the string s it finds, -1 when not found. NOTE: Can't find UTF-8 based runes.
  index_byte :: proc(s: string, c: byte) -> (res: int)

  // Finds the first occurrence of any substring in `substrs` within `s`
  index_multi :: proc(s: string, substrs: []string) -> (idx: int, width: int)

  // Find the index of the first rune `r` in string `s` for which procedure `p` returns the same as truth, or -1 if no such rune appears.
  index_proc :: proc(s: string, p: proc(rune) -> bool, truth := true) -> (res: int)

  // Same as `index_proc`, but the procedure p takes a raw pointer for state
  index_proc_with_state :: proc(s: string, p: proc(rawptr, rune) -> bool, state: rawptr, truth := true) -> (res: int)

  // Returns the byte offset of the first rune `r` in the string `s` it finds, -1 when not found. Invalid runes return -1
  index_rune :: proc(s: string, r: rune) -> (res: int)

  // Frees the map and all its content allocated using the `.allocator`.
  intern_destroy :: proc(m: ^Intern)

  // Returns an interned copy of the given text, adding it to the map if not already present.
  intern_get :: proc(m: ^Intern, text: string) -> (str: string, err: runtime.Allocator_Error)

  // Returns an interned copy of the given text as a cstring, adding it to the map if not already present.
  intern_get_cstring :: proc(m: ^Intern, text: string, loc := #caller_location) -> (str: cstring, err: runtime.Allocator_Error)

  // Initializes the entries map and sets the allocator for the string entries
  intern_init :: proc(m: ^Intern, allocator := context.allocator, map_allocator := context.allocator, loc := #caller_location) -> (err: runtime.Allocator_Error)

  // Returns true when the `r` rune is an ASCII whitespace character.
  is_ascii_space :: proc(r: rune) -> (res: bool)

  // Checks if the rune `r` is a delimiter (' ', '-', or '_').
  is_delimiter :: proc(r: rune) -> (res: bool)

  // Procedure for `trim_*_proc` variants, which has a string rawptr cast + rune comparison
  is_in_cutset :: proc(state: rawptr, r: rune) -> (res: bool)

  // Returns true when the `r` rune is `0x0`
  is_null :: proc(r: rune) -> (res: bool)

  // Checks if the rune `r` is a non-alphanumeric or space character.
  is_separator :: proc(r: rune) -> (res: bool)

  // Returns true when the `r` rune is an ASCII or UTF-8 whitespace character.
  is_space :: proc(r: rune) -> (res: bool)

  // Joins a slice of strings `a` with a `sep` string
  join :: proc(a: []string, sep: string, allocator := context.allocator, loc := #caller_location) -> (res: string, err: runtime.Allocator_Error)

  // Returns the last byte offset of the string `substr` in the string `s`, -1 when not found.
  last_index :: proc(s, substr: string) -> (res: int)

  // Finds the last occurrence of any character in `chars` within `s`. Iterates in reverse.
  last_index_any :: proc(s, chars: string) -> (res: int)

  // Returns the byte offset of the last byte `c` in the string `s`, -1 when not found.
  last_index_byte :: proc(s: string, c: byte) -> (res: int)

  // Finds the index of the *last* rune in the string s for which the procedure p returns the same value as truth
  last_index_proc :: proc(s: string, p: proc(rune) -> bool, truth := true) -> (res: int)

  // Same as `index_proc_with_state`, runs through the string in reverse
  last_index_proc_with_state :: proc(s: string, p: proc(rawptr, rune) -> bool, state: rawptr, truth := true) -> (res: int)

  // Same as `index_rune`, but runs through the string in reverse.
  last_index_rune :: proc(s: string, r: rune) -> (res: int)

  // Left-justifies the input string within a field of specified length by adding pad string on the right side, if its length is less than the target length.
  left_justify :: proc(str: string, length: int, pad: string, allocator := context.allocator, loc := #caller_location) -> (res: string, err: runtime.Allocator_Error)

  // Computes the Levenshtein edit distance between two strings
  levenshtein_distance :: proc(a, b: string, allocator := context.allocator, loc := #caller_location) -> (res: int, err: runtime.Allocator_Error)

  // Splits the input string `str` by the separator `sep` string and returns 3 parts. The values are slices of the original string.
  partition :: proc(str, sep: string) -> (head, match, tail: string)

  // Removes the last byte in the Builder `b`, and returns its value.
  pop_byte :: proc(b: ^Builder) -> (r: byte)

  // Decodes the last UTF-8 rune in the Builder `b`, and returns its value and width (in bytes).
  pop_rune :: proc(b: ^Builder) -> (r: rune, width: int)

  // Returns the prefix length common between strings `a` and `b`
  prefix_length :: proc(a, b: string) -> (n: int)

  // Initializes a string Reader with the provided string
  reader_init :: proc(r: ^Reader, s: string)

  // Returns the remaining length of the Reader
  reader_length :: proc(r: ^Reader) -> (res: int)

  // Reads len(p) bytes from the Reader's string and copies into the provided slice.
  reader_read :: proc(r: ^Reader, p: []byte) -> (n: int, err: io.Error)

  // Reads len(p) bytes from the Reader's string and copies into the provided slice, at the specified offset from the current index.
  reader_read_at :: proc(r: ^Reader, p: []byte, off: i64) -> (n: int, err: io.Error)

  // Reads and returns a single byte from the Reader's string
  reader_read_byte :: proc(r: ^Reader) -> (res: byte, err: io.Error)

  // Reads and returns a single rune and its `size` from the Reader's string
  reader_read_rune :: proc(r: ^Reader) -> (rr: rune, size: int, err: io.Error)

  // Seeks the Reader's index to a new position
  reader_seek :: proc(r: ^Reader, offset: i64, whence: io.Seek_From) -> (res: i64, err: io.Error)

  // Returns the length of the string stored in the Reader
  reader_size :: proc(r: ^Reader) -> (res: i64)

  // Converts a Reader into an `io.Stream`
  reader_to_stream :: proc(r: ^Reader) -> (s: io.Stream)

  // Decrements the Reader's index (i) by 1
  reader_unread_byte :: proc(r: ^Reader) -> (err: io.Error)

  // Decrements the Reader's index (i) by the size of the last read rune
  reader_unread_rune :: proc(r: ^Reader) -> (err: io.Error)

  // Writes the remaining content of the Reader's string into the provided `io.Writer`
  reader_write_to :: proc(r: ^Reader, w: io.Writer) -> (n: i64, err: io.Error)

  // Removes the key string `n` times from the `s` string
  remove :: proc(s, key: string, n: int, allocator := context.allocator, loc := #caller_location) -> (output: string, was_allocation: bool)

  // Removes all the `key` string instances from the `s` string
  remove_all :: proc(s, key: string, allocator := context.allocator, loc := #caller_location) -> (output: string, was_allocation: bool)

  // Repeats the string `s` `count` times, concatenating the result
  repeat :: proc(s: string, count: int, allocator := context.allocator, loc := #caller_location) -> (res: string, err: runtime.Allocator_Error)

  // Replaces n instances of old in the string s with the new string
  replace :: proc(s, old, new: string, n: int, allocator := context.allocator, loc := #caller_location) -> (output: string, was_allocation: bool)
  // Returns `replace(s, old, new, -1, allocator, loc)`.
  replace_all :: proc(s, old, new: string, allocator := context.allocator, loc := #caller_location) -> (output: string, was_allocation: bool)

  // Reverses the input string `s`
  reverse :: proc(s: string, allocator := context.allocator, loc := #caller_location) -> (res: string, err: runtime.Allocator_Error)

  // Right-justifies the input string within a field of specified length by adding pad string on the left side, if its length is less than the target length.
  right_justify :: proc(str: string, length: int, pad: string, allocator := context.allocator, loc := #caller_location) -> (res: string, err: runtime.Allocator_Error)

  // Returns the UTF-8 rune count of the string `s`
  rune_count :: proc(s: string) -> (res: int)

  // Replaces invalid UTF-8 characters in the input string with a specified replacement string. Adjacent invalid bytes are only replaced once.
  scrub :: proc(s: string, replacement: string, allocator := context.allocator, loc := #caller_location) -> (res: string, err: runtime.Allocator_Error)

  // Splits a string into parts based on a separator.
  split :: proc(s, sep: string, allocator := context.allocator, loc := #caller_location) -> (res: []string, err: runtime.Allocator_Error)

  // Splits a string into parts after the separator, retaining it in the substrings.
  split_after :: proc(s, sep: string, allocator := context.allocator, loc := #caller_location) -> (res: []string, err: runtime.Allocator_Error)

  // Splits the input string after every separator string in an iterator fashion.
  split_after_iterator :: proc(s: ^string, sep: string) -> (res: string, ok: bool)

  // Splits a string into a total of `n` parts after the separator.
  split_after_n :: proc(s, sep: string, n: int, allocator := context.allocator, loc := #caller_location) -> (res: []string, err: runtime.Allocator_Error)

  // Splits the input string by the byte separator in an iterator fashion.
  split_by_byte_iterator :: proc(s: ^string, sep: u8) -> (res: string, ok: bool)

  // Splits the input string by the separator string in an iterator fashion.
  split_iterator :: proc(s: ^string, sep: string) -> (res: string, ok: bool)

  // Splits the input string at every line break `\n`.
  split_lines :: proc(s: string, allocator := context.allocator, loc := #caller_location) -> (res: []string, err: runtime.Allocator_Error)

  // Splits the input string at every line break `\n` leaving the `\n` in the resulting strings.
  split_lines_after :: proc(s: string, allocator := context.allocator, loc := #caller_location) -> (res: []string, err: runtime.Allocator_Error)

  // Splits the input string at every line break `\n`. Returns the current split string with line breaks included every iteration until the string is consumed.
  split_lines_after_iterator :: proc(s: ^string) -> (line: string, ok: bool)

  // Splits the input string at every line break `\n` leaving the `\n` in the resulting strings. Only runs for n parts.
  split_lines_after_n :: proc(s: string, n: int, allocator := context.allocator, loc := #caller_location) -> (res: []string, err: runtime.Allocator_Error)

  // Splits the input string at every line break `\n`. Returns the current split string every iteration until the string is consumed.
  split_lines_iterator :: proc(s: ^string) -> (line: string, ok: bool)

  // Splits the input string at every line break `\n` for `n` parts.
  split_lines_n :: proc(s: string, n: int, allocator := context.allocator, loc := #caller_location) -> (res: []string, err: runtime.Allocator_Error)

  // Splits the input string `s` by all possible `substrs` and returns an allocated array of strings
  split_multi :: proc(s: string, substrs: []string, allocator := context.allocator, loc := #caller_location) -> (res: []string, err: runtime.Allocator_Error)

  // Splits the input string `s` by all possible `substrs` in an iterator fashion. The full string is returned if no match.
  split_multi_iterate :: proc(it: ^string, substrs: []string) -> (res: string, ok: bool)

  // Splits a string into parts based on a separator. If n < count of seperators, the remainder of the string is returned in the last entry.
  split_n :: proc(s, sep: string, n: int, allocator := context.allocator, loc := #caller_location) -> (res: []string, err: runtime.Allocator_Error)

  // Transmutes a raw pointer (null-terminated) into a string. Non-allocating. Searches for a null-byte from `0..<len`, otherwise `len` will be the end size
  string_from_null_terminated_ptr :: proc(ptr: [^]byte, len: int) -> (res: string)

  // Transmutes a raw pointer into a string. Non-allocating.
  string_from_ptr :: proc(ptr: ^byte, len: int) -> (res: string)

  // Returns a substring of `s` that starts at rune index `rune_start` and goes up to `rune_end`.
  substring :: proc(s: string, rune_start: int, rune_end: int) -> (sub: string, ok: bool)

  // Returns a substring of `s` that starts at rune index `rune_start` and goes up to the end of the string.
  substring_from :: proc(s: string, rune_start: int) -> (sub: string, ok: bool)

  // Returns a substring of `s` that goes up to rune index `rune_end`.
  substring_to :: proc(s: string, rune_end: int) -> (sub: string, ok: bool)

  // Converts a string to "Ada_Case"
  to_ada_case :: proc(s: string, allocator := context.allocator) -> (res: string, err: runtime.Allocator_Error)

  // Converts the input string `s` to "lowerCamelCase".
  to_camel_case :: proc(s: string, allocator := context.allocator) -> (res: string, err: runtime.Allocator_Error)

  // Appends a trailing null byte after the end of the current Builder byte buffer and then casts it to a cstring
  to_cstring :: proc(b: ^Builder, loc := #caller_location) -> (res: cstring, err: runtime.Allocator_Error)

  // Converts a string to "kebab-case" with all runes lowercased
  to_kebab_case :: proc(s: string, allocator := context.allocator) -> (res: string, err: runtime.Allocator_Error)

  // Converts the input string `s` to all lowercase characters.
  to_lower :: proc(s: string, allocator := context.allocator) -> (res: string, err: runtime.Allocator_Error)

  // Converts the input string `s` to "UpperCamelCase" (PascalCase).
  to_pascal_case :: proc(s: string, allocator := context.allocator) -> (res: string, err: runtime.Allocator_Error)

  // Initializes a string Reader and returns an `io.Reader` for the given string
  to_reader :: proc(r: ^Reader, s: string) -> (res: io.Reader)

  // Initializes a string Reader and returns an `io.Reader_At` for the given string
  to_reader_at :: proc(r: ^Reader, s: string) -> (res: io.Reader_At)

  // Converts a string to "snake_case" with all runes lowercased
  to_snake_case :: proc(s: string, allocator := context.allocator) -> (res: string, err: runtime.Allocator_Error)

  // Returns an io.Stream from a Builder
  to_stream :: proc(b: ^Builder) -> (res: io.Stream)

  // Casts the Builder byte buffer to a string and returns it
  to_string :: proc(b: Builder) -> (res: string)

  // Converts the input string `s` to all uppercase characters.
  to_upper :: proc(s: string, allocator := context.allocator) -> (res: string, err: runtime.Allocator_Error)

  // Converts a string to "KEBAB-CASE" with all runes uppercased
  to_upper_kebab_case :: proc(s: string, allocator := context.allocator) -> (res: string, err: runtime.Allocator_Error)

  // Converts a string to "SNAKE_CASE" with all runes uppercased
  to_upper_snake_case :: proc(s: string, allocator := context.allocator) -> (res: string, err: runtime.Allocator_Error)

  // Converts invalid UTF-8 sequences in the input string `s` to the `replacement` string.
  to_valid_utf8 :: proc(s, replacement: string, allocator := context.allocator) -> (res: string, err: runtime.Allocator_Error)

  // Returns an io.Writer from a Builder
  to_writer :: proc(b: ^Builder) -> (res: io.Writer)

  // Trims the cutset string from the `s` string, both from left and right
  trim :: proc(s: string, cutset: string) -> (res: string)

  // Trims the cutset string from the `s` string
  trim_left :: proc(s: string, cutset: string) -> (res: string)

  // Trims null runes from the left, "\x00\x00testing\x00\x00" -> "testing\x00\x00"
  trim_left_null :: proc(s: string) -> (res: string)

  // Trims the input string `s` from the left until the procedure `p` returns false
  trim_left_proc :: proc(s: string, p: proc(rune) -> bool) -> (res: string)

  // Trims the input string `s` from the left until the procedure `p` with state returns false
  trim_left_proc_with_state :: proc(s: string, p: proc(rawptr, rune) -> bool, state: rawptr) -> (res: string)

  // Trims until a valid non-space rune from the left, "\t\txyz\t\t" -> "xyz\t\t"
  trim_left_space :: proc(s: string) -> (res: string)

  // Trims null runes from both sides, "\x00\x00testing\x00\x00" -> "testing"
  trim_null :: proc(s: string) -> (res: string)

  // Trims a `prefix` string from the start of the `s` string and returns the trimmed string
  trim_prefix :: proc(s, prefix: string) -> (res: string)

  // Trims the cutset string from the `s` string from the right
  trim_right :: proc(s: string, cutset: string) -> (res: string)

  // Trims null runes from the right, "\x00\x00testing\x00\x00" -> "\x00\x00testing"
  trim_right_null :: proc(s: string) -> (res: string)

  // Trims the input string `s` from the right until the procedure `p` returns `false`
  trim_right_proc :: proc(s: string, p: proc(rune) -> bool) -> (res: string)

  // Trims the input string `s` from the right until the procedure `p` with state returns `false`
  trim_right_proc_with_state :: proc(s: string, p: proc(rawptr, rune) -> bool, state: rawptr) -> (res: string)

  // Trims from the right until a valid non-space rune, "\t\txyz\t\t" -> "\t\txyz"
  trim_right_space :: proc(s: string) -> (res: string)

  // Trims from both sides until a valid non-space rune, "\t\txyz\t\t" -> "xyz"
  trim_space :: proc(s: string) -> (res: string)

  // Trims a `suffix` string from the end of the `s` string and returns the trimmed string
  trim_suffix :: proc(s, suffix: string) -> (res: string)

  // Truncates a string `str` at the first occurrence of char/byte `b`
  truncate_to_byte :: proc(str: string, b: byte) -> (res: string)

  // Truncates a string `str` at the first occurrence of rune `r` as a slice of the original, entire string if not found
  truncate_to_rune :: proc(str: string, r: rune) -> (res: string)

  // Converts a string `str` to a cstring
  unsafe_string_to_cstring :: proc(str: string) -> (res: cstring)

  // Appends a trailing null byte after the end of the current Builder byte buffer and then casts it to a cstring
  unsafe_to_cstring :: proc(b: ^Builder, loc := #caller_location) -> (res: cstring, err: runtime.Allocator_Error)

  // Appends a single byte `x` to the Builder `b`, and returns the number of bytes appended.
  write_byte :: proc(b: ^Builder, x: byte, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)

  // Appends a slice of bytes to the Builder `b`, and returns the number of bytes appended.
  write_bytes :: proc(b: ^Builder, x: []byte, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)

  // Appends a single rune `r`, encoded as UTF-8 and possibly escaped, to the Builder `b`, and returns the number of bytes written.
  write_encoded_and_escaped_rune :: proc(b: ^Builder, r: rune, quote: byte, options: strconv.Rune_Escaping_Options = nil, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)

  // Appends a single rune `r`, in UTF-8 encoded, possibly escaped, and optionally quoted form, to the Builder `b`, and returns the number of bytes written.
  write_encoded_rune :: proc(b: ^Builder, r: rune, write_quote := true, options: strconv.Rune_Escaping_Options = nil, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)

  // Appends an escaped rune `r`, in UTF-8 encoded and possibly escaped, to the Builder `b`, and returns the number of bytes written.
  write_escaped_rune :: proc(b: ^Builder, r: rune, quote: byte, html_safe := false, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)

  // Writes a f16 value to the Builder and returns the number of characters written
  write_f16 :: proc(b: ^Builder, f: f16, fmt: byte, always_signed := false, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)

  // Writes a f32 value to the Builder and returns the number of characters written
  write_f32 :: proc(b: ^Builder, f: f32, fmt: byte, always_signed := false, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)

  // Writes a f64 value to the Builder and returns the number of characters written
  write_f64 :: proc(b: ^Builder, f: f64, fmt: byte, always_signed := false, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)

  // Writes a i64 value to the Builder and returns the number of characters written
  write_i64 :: proc(b: ^Builder, i: i64, base: int = 10, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)

  // Writes a int value to the Builder and returns the number of characters written
  write_int :: proc(b: ^Builder, i: int, base: int = 10, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)

  // Appends a single quoted rune `r` as its UTF-8 encoded byte sequence to the Builder `b`, and returns the number of bytes written.
  write_quoted_rune :: proc(b: ^Builder, r: rune, options: strconv.Rune_Escaping_Options = nil, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)

  // Appends string `str` to the Builder `b`, and returns the number of bytes written.
  write_quoted_string :: proc(b: ^Builder, str: string, quote: byte = '"', options: strconv.Rune_Escaping_Options = nil, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)

  // Appends UTF-16 encoded string `str` to the Builder `b`, and returns the number of bytes written.
  write_quoted_string16 :: proc(b: ^Builder, str: string16, quote: byte = '"', options: strconv.Rune_Escaping_Options = nil, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)

  // Appends a single rune `r` as its UTF-8 encoded byte sequence to the Builder `b`, and returns the number of bytes written.
  write_rune :: proc(b: ^Builder, r: rune, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)

  // Appends string `s` to the Builder `b`, and returns the number of bytes written.
  write_string :: proc(b: ^Builder, s: string, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)

  // Appends UTF-16 encoded string `str` to the Builder `b`, and returns the number of bytes written.
  write_string16 :: proc(b: ^Builder, str: string16, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)

  // Writes a u64 value to the Builder and returns the number of characters written
  write_u64 :: proc(b: ^Builder, i: u64, base: int = 10, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)

  // Writes a uint value to the Builder and returns the number of characters written
  write_uint :: proc(b: ^Builder, i: uint, base: int = 10, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)
