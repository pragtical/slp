## A built-in type for strings.
class String:

  ## Returns `true` if the string begins with the given `text`. See also `ends_with`.
  func begins_with(text: String) -> bool: pass

  ## Returns an array containing the bigrams (pairs of consecutive characters) of this string.
  func bigrams() -> PackedStringArray: pass

  ## Converts the string representing a binary number into an `int`. The string may optionally be prefixed with `"0b"`, and an additional `-` prefix for negative numbers.
  func bin_to_int() -> int: pass

  ## Returns a copy of the string with special characters escaped using the C language standard.
  func c_escape() -> String: pass

  ## Returns a copy of the string with escaped characters replaced by their meanings. Supported escape sequences are `\'`, `\"`, `\\`, `\a`, `\b`, `\f`, `\n`, `\r`, `\t`, `\v`.
  func c_unescape() -> String: pass

  ## Returns a copy of the string with changed appearance. Replaces underscores (`_`) and hyphens (`-`) with spaces, adds spaces before uppercase letters in the middle of a word, converts all letters to lowercase, then converts the first one and each one following a space to uppercase.
  func capitalize() -> String: pass

  ## Performs a case-sensitive comparison to another string. Returns `-1` if less than, `1` if greater than, or `0` if equal. "Less than" and "greater than" are determined by the [url=https://en.wikipedia.org/wiki/List_of_Unicode_characters]Unicode code points[/url] of each string, which roughly matches the alphabetical order.
  func casecmp_to(to: String) -> int: pass

  ## Returns a single Unicode character from the integer `code`. You may use [url=https://unicodelookup.com/]unicodelookup.com[/url] or [url=https://www.unicode.org/charts/]unicode.org[/url] as points of reference.
  static func chr(code: int) -> String: pass

  ## Returns `true` if the string contains `what`. In GDScript, this corresponds to the `in` operator.
  func contains(what: String) -> bool: pass

  ## Returns `true` if the string contains `what`, ignoring case.
  func containsn(what: String) -> bool: pass

  ## Returns the number of occurrences of the substring `what` between `from` and `to` positions. If `to` is 0, the search continues until the end of the string.
  func count(what: String, from: int = 0, to: int = 0) -> int: pass

  ## Returns the number of occurrences of the substring `what` between `from` and `to` positions, ignoring case. If `to` is 0, the search continues until the end of the string.
  func countn(what: String, from: int = 0, to: int = 0) -> int: pass

  ## Returns a copy of the string with indentation (leading tabs and spaces) removed. See also `indent` to add indentation.
  func dedent() -> String: pass

  ## Returns `true` if the string ends with the given `text`. See also `begins_with`.
  func ends_with(text: String) -> bool: pass

  ## Returns a string with `chars` characters erased starting from `position`. If `chars` goes beyond the string's length given the specified `position`, fewer characters will be erased from the returned string. Returns an empty string if either `position` or `chars` is negative. Returns the original string unmodified if `chars` is `0`.
  func erase(position: int, chars: int = 1) -> String: pass

  ## Like `naturalcasecmp_to` but prioritizes strings that begin with periods (`.`) and underscores (`_`) before any other character. Useful when sorting folders or file names.
  func filecasecmp_to(to: String) -> int: pass

  ## Like `naturalnocasecmp_to` but prioritizes strings that begin with periods (`.`) and underscores (`_`) before any other character. Useful when sorting folders or file names.
  func filenocasecmp_to(to: String) -> int: pass

  ## Returns the index of the first occurrence of `what` in this string, or `-1` if there are none. The search's start can be specified with `from`, continuing to the end of the string.
  func find(what: String, from: int = 0) -> int: pass

  ## Returns the index of the first case-insensitive occurrence of `what` in this string, or `-1` if there are none. The starting search index can be specified with `from`, continuing to the end of the string.
  func findn(what: String, from: int = 0) -> int: pass

  ## Formats the string by replacing all occurrences of `placeholder` with the elements of `values`.
  func format(values: Variant, placeholder: String = "{_}") -> String: pass

  ## If the string is a valid file path, returns the base directory name.
  func get_base_dir() -> String: pass

  ## If the string is a valid file path, returns the full file path, without the extension.
  func get_basename() -> String: pass

  ## If the string is a valid file name or path, returns the file extension without the leading period (`.`). Otherwise, returns an empty string.
  func get_extension() -> String: pass

  ## If the string is a valid file path, returns the file name, including the extension.
  func get_file() -> String: pass

  ## Splits the string using a `delimiter` and returns the substring at index `slice`. Returns the original string if `delimiter` does not occur in the string. Returns an empty string if the `slice` does not exist.
  func get_slice(delimiter: String, slice: int) -> String: pass

  ## Returns the total number of slices when the string is split with the given `delimiter` (see `split`).
  func get_slice_count(delimiter: String) -> int: pass

  ## Splits the string using a Unicode character with code `delimiter` and returns the substring at index `slice`. Returns an empty string if the `slice` does not exist.
  func get_slicec(delimiter: int, slice: int) -> String: pass

  ## Returns the 32-bit hash value representing the string's contents.
  func hash() -> int: pass

  ## Decodes a hexadecimal string as a `PackedByteArray`.
  func hex_decode() -> PackedByteArray: pass

  ## Converts the string representing a hexadecimal number into an `int`. The string may be optionally prefixed with `"0x"`, and an additional `-` prefix for negative numbers.
  func hex_to_int() -> int: pass

  ## Converts `size` which represents a number of bytes into a human-readable form.
  static func humanize_size(size: int) -> String: pass

  ## Indents every line of the string with the given `prefix`. Empty lines are not indented. See also `dedent` to remove indentation.
  func indent(prefix: String) -> String: pass

  ## Inserts `what` at the given `position` in the string.
  func insert(position: int, what: String) -> String: pass

  ## Returns `true` if the string is a path to a file or directory, and its starting point is explicitly defined. This method is the opposite of `is_relative_path`.
  func is_absolute_path() -> bool: pass

  ## Returns `true` if the string's length is `0` (`""`). See also `length`.
  func is_empty() -> bool: pass

  ## Returns `true` if the string is a path, and its starting point is dependent on context. The path could begin from the current directory, or the current `Node` (if the string is derived from a `NodePath`), and may sometimes be prefixed with `"./"`. This method is the opposite of `is_absolute_path`.
  func is_relative_path() -> bool: pass

  ## Returns `true` if all characters of this string can be found in `text` in their original order. This is not the same as `contains`.
  func is_subsequence_of(text: String) -> bool: pass

  ## Returns `true` if all characters of this string can be found in `text` in their original order, ignoring case. This is not the same as `containsn`.
  func is_subsequence_ofn(text: String) -> bool: pass

  ## Returns `true` if this string is a valid ASCII identifier. A valid ASCII identifier may contain only letters, digits, and underscores (`_`), and the first character may not be a digit.
  func is_valid_ascii_identifier() -> bool: pass

  ## Returns `true` if this string is a valid file name. A valid file name cannot be empty, begin or end with space characters, or contain characters that are not allowed (`:` `/` `\` `?` `*` `"` `|` `%` `<` `>`).
  func is_valid_filename() -> bool: pass

  ## Returns `true` if this string represents a valid floating-point number. A valid float may contain only digits, one decimal point (`.`), and the exponent letter (`e`). It may also be prefixed with a positive (`+`) or negative (`-`) sign. Any valid integer is also a valid float (see `is_valid_int`). See also `to_float`.
  func is_valid_float() -> bool: pass

  ## Returns `true` if this string is a valid hexadecimal number. A valid hexadecimal number only contains digits or letters `A` to `F` (either uppercase or lowercase), and may be prefixed with a positive (`+`) or negative (`-`) sign.
  func is_valid_hex_number(with_prefix: bool = false) -> bool: pass

  ## Returns `true` if this string is a valid color in hexadecimal HTML notation. The string must be a hexadecimal value (see `is_valid_hex_number`) of either 3, 4, 6 or 8 digits, and may be prefixed by a hash sign (`#`). Other HTML notations for colors, such as names or `hsl()`, are not considered valid. See also `Color.html`.
  func is_valid_html_color() -> bool: pass

  ## Returns `true` if this string is a valid identifier. A valid identifier may contain only letters, digits and underscores (`_`), and the first character may not be a digit.
  func is_valid_identifier() -> bool: pass

  ## Returns `true` if this string represents a valid integer. A valid integer only contains digits, and may be prefixed with a positive (`+`) or negative (`-`) sign. See also `to_int`.
  func is_valid_int() -> bool: pass

  ## Returns `true` if this string represents a well-formatted IPv4 or IPv6 address. This method considers [url=https://en.wikipedia.org/wiki/Reserved_IP_addresses]reserved IP addresses[/url] such as `"0.0.0.0"` and `"ffff:ffff:ffff:ffff:ffff:ffff:ffff:ffff"` as valid.
  func is_valid_ip_address() -> bool: pass

  ## Returns `true` if this string is a valid Unicode identifier.
  func is_valid_unicode_identifier() -> bool: pass

  ## Returns the concatenation of `parts`' elements, with each element separated by the string calling this method. This method is the opposite of `split`.
  func join(parts: PackedStringArray) -> String: pass

  ## Returns a copy of the string with special characters escaped using the JSON standard. Because it closely matches the C standard, it is possible to use `c_unescape` to unescape the string, if necessary.
  func json_escape() -> String: pass

  ## Returns the first `length` characters from the beginning of the string. If `length` is negative, strips the last `length` characters from the string's end.
  func left(length: int) -> String: pass

  ## Returns the number of characters in the string. Empty strings (`""`) always return `0`. See also `is_empty`.
  func length() -> int: pass

  ## Formats the string to be at least `min_length` long by adding `character`s to the left of the string, if necessary. See also `rpad`.
  func lpad(min_length: int, character: String = " ") -> String: pass

  ## Removes a set of characters defined in `chars` from the string's beginning. See also `rstrip`.
  func lstrip(chars: String) -> String: pass

  ## Does a simple expression match (also called "glob" or "globbing"), where `*` matches zero or more arbitrary characters and `?` matches any single character except a period (`.`). An empty string or empty expression always evaluates to `false`.
  func match(expr: String) -> bool: pass

  ## Does a simple case-insensitive expression match, where `*` matches zero or more arbitrary characters and `?` matches any single character except a period (`.`). An empty string or empty expression always evaluates to `false`.
  func matchn(expr: String) -> bool: pass

  ## Returns the [url=https://en.wikipedia.org/wiki/MD5]MD5 hash[/url] of the string as a `PackedByteArray`.
  func md5_buffer() -> PackedByteArray: pass

  ## Returns the [url=https://en.wikipedia.org/wiki/MD5]MD5 hash[/url] of the string as another `String`.
  func md5_text() -> String: pass

  ## Performs a case-sensitive, natural order comparison to another string. Returns `-1` if less than, `1` if greater than, or `0` if equal. "Less than" or "greater than" are determined by the [url=https://en.wikipedia.org/wiki/List_of_Unicode_characters]Unicode code points[/url] of each string, which roughly matches the alphabetical order.
  func naturalcasecmp_to(to: String) -> int: pass

  ## Performs a case-insensitive, natural order comparison to another string. Returns `-1` if less than, `1` if greater than, or `0` if equal. "Less than" or "greater than" are determined by the [url=https://en.wikipedia.org/wiki/List_of_Unicode_characters]Unicode code points[/url] of each string, which roughly matches the alphabetical order. Internally, lowercase characters are converted to uppercase for the comparison.
  func naturalnocasecmp_to(to: String) -> int: pass

  ## Performs a case-insensitive comparison to another string. Returns `-1` if less than, `1` if greater than, or `0` if equal. "Less than" or "greater than" are determined by the [url=https://en.wikipedia.org/wiki/List_of_Unicode_characters]Unicode code points[/url] of each string, which roughly matches the alphabetical order. Internally, lowercase characters are converted to uppercase for the comparison.
  func nocasecmp_to(to: String) -> int: pass

  ## Converts a `float` to a string representation of a decimal number, with the number of decimal places specified in `decimals`.
  static func num(number: float, decimals: int = -1) -> String: pass

  ## Converts the given `number` to a string representation, with the given `base`.
  static func num_int64(number: int, base: int = 10, capitalize_hex: bool = false) -> String: pass

  ## Converts the given `number` to a string representation, in scientific notation.
  static func num_scientific(number: float) -> String: pass

  ## Converts the given unsigned `int` to a string representation, with the given `base`.
  static func num_uint64(number: int, base: int = 10, capitalize_hex: bool = false) -> String: pass

  ## Formats the string representing a number to have an exact number of `digits` after the decimal point.
  func pad_decimals(digits: int) -> String: pass

  ## Formats the string representing a number to have an exact number of `digits` before the decimal point.
  func pad_zeros(digits: int) -> String: pass

  ## Concatenates `path` at the end of the string as a subpath, adding `/` if necessary.
  func path_join(path: String) -> String: pass

  ## Removes all occurrences of the Unicode character with code `what`. Faster version of `replace` when the key is only one character long and the replacement is `""`.
  func remove_char(what: int) -> String: pass

  ## Removes all occurrences of the characters in `chars`. See also `remove_char`.
  func remove_chars(chars: String) -> String: pass

  ## Repeats this string a number of times. `count` needs to be greater than `0`. Otherwise, returns an empty string.
  func repeat(count: int) -> String: pass

  ## Replaces all occurrences of `what` inside the string with the given `forwhat`.
  func replace(what: String, forwhat: String) -> String: pass

  ## Replaces all occurrences of the Unicode character with code `key` with the Unicode character with code `with`. Faster version of `replace` when the key is only one character long. To get a single character use `"X".unicode_at(0)` (note that some strings, like compound letters and emoji, can be composed of multiple unicode codepoints, and will not work with this method, use `length` to make sure).
  func replace_char(key: int, with: int) -> String: pass

  ## Replaces any occurrence of the characters in `keys` with the Unicode character with code `with`. See also `replace_char`.
  func replace_chars(keys: String, with: int) -> String: pass

  ## Replaces all case-insensitive occurrences of `what` inside the string with the given `forwhat`.
  func replacen(what: String, forwhat: String) -> String: pass

  ## Returns the copy of this string in reverse order. This operation works on unicode codepoints, rather than sequences of codepoints, and may break things like compound letters or emojis.
  func reverse() -> String: pass

  ## Returns the index of the last occurrence of `what` in this string, or `-1` if there are none. The search's start can be specified with `from`, continuing to the beginning of the string. This method is the reverse of `find`.
  func rfind(what: String, from: int = -1) -> int: pass

  ## Returns the index of the last case-insensitive occurrence of `what` in this string, or `-1` if there are none. The starting search index can be specified with `from`, continuing to the beginning of the string. This method is the reverse of `findn`.
  func rfindn(what: String, from: int = -1) -> int: pass

  ## Returns the last `length` characters from the end of the string. If `length` is negative, strips the first `length` characters from the string's beginning.
  func right(length: int) -> String: pass

  ## Formats the string to be at least `min_length` long, by adding `character`s to the right of the string, if necessary. See also `lpad`.
  func rpad(min_length: int, character: String = " ") -> String: pass

  ## Splits the string using a `delimiter` and returns an array of the substrings, starting from the end of the string. The splits in the returned array appear in the same order as the original string. If `delimiter` is an empty string, each substring will be a single character.
  func rsplit(delimiter: String = "", allow_empty: bool = true, maxsplit: int = 0) -> PackedStringArray: pass

  ## Removes a set of characters defined in `chars` from the string's end. See also `lstrip`.
  func rstrip(chars: String) -> String: pass

  ## Returns the [url=https://en.wikipedia.org/wiki/SHA-1]SHA-1[/url] hash of the string as a `PackedByteArray`.
  func sha1_buffer() -> PackedByteArray: pass

  ## Returns the [url=https://en.wikipedia.org/wiki/SHA-1]SHA-1[/url] hash of the string as another `String`.
  func sha1_text() -> String: pass

  ## Returns the [url=https://en.wikipedia.org/wiki/SHA-2]SHA-256[/url] hash of the string as a `PackedByteArray`.
  func sha256_buffer() -> PackedByteArray: pass

  ## Returns the [url=https://en.wikipedia.org/wiki/SHA-2]SHA-256[/url] hash of the string as another `String`.
  func sha256_text() -> String: pass

  ## Returns the similarity index ([url=https://en.wikipedia.org/wiki/S%C3%B8rensen%E2%80%93Dice_coefficient]Sørensen-Dice coefficient[/url]) of this string compared to another. A result of `1.0` means totally similar, while `0.0` means totally dissimilar.
  func similarity(text: String) -> float: pass

  ## If the string is a valid file path, converts the string into a canonical path. This is the shortest possible path, without `"./"`, and all the unnecessary `".."` and `"/"`.
  func simplify_path() -> String: pass

  ## Splits the string using a `delimiter` and returns an array of the substrings. If `delimiter` is an empty string, each substring will be a single character. This method is the opposite of `join`.
  func split(delimiter: String = "", allow_empty: bool = true, maxsplit: int = 0) -> PackedStringArray: pass

  ## Splits the string into floats by using a `delimiter` and returns a `PackedFloat64Array`.
  func split_floats(delimiter: String, allow_empty: bool = true) -> PackedFloat64Array: pass

  ## Strips all non-printable characters from the beginning and the end of the string. These include spaces, tabulations (`\t`), and newlines (`\n` `\r`).
  func strip_edges(left: bool = true, right: bool = true) -> String: pass

  ## Strips all escape characters from the string. These include all non-printable control characters of the first page of the ASCII table (values from 0 to 31), such as tabulation (`\t`) and newline (`\n`, `\r`) characters, but not spaces.
  func strip_escapes() -> String: pass

  ## Returns part of the string from the position `from` with length `len`. If `len` is `-1` (as by default), returns the rest of the string starting from the given position.
  func substr(from: int, len: int = -1) -> String: pass

  ## Converts the string to an [url=https://en.wikipedia.org/wiki/ASCII]ASCII[/url]/Latin-1 encoded `PackedByteArray`. This method is slightly faster than `to_utf8_buffer`, but replaces all unsupported characters with spaces. This is the inverse of `PackedByteArray.get_string_from_ascii`.
  func to_ascii_buffer() -> PackedByteArray: pass

  ## Returns the string converted to `camelCase`.
  func to_camel_case() -> String: pass

  ## Converts the string representing a decimal number into a `float`. This method stops on the first non-number character, except the first decimal point (`.`) and the exponent letter (`e`). See also `is_valid_float`.
  func to_float() -> float: pass

  ## Converts the string representing an integer number into an `int`. This method removes any non-number character and stops at the first decimal point (`.`). See also `is_valid_int`.
  func to_int() -> int: pass

  ## Returns the string converted to `kebab-case`.
  func to_kebab_case() -> String: pass

  ## Returns the string converted to `lowercase`.
  func to_lower() -> String: pass

  ## Converts the string to system multibyte code page encoded `PackedByteArray`. If conversion fails, empty array is returned.
  func to_multibyte_char_buffer(encoding: String = "") -> PackedByteArray: pass

  ## Returns the string converted to `PascalCase`.
  func to_pascal_case() -> String: pass

  ## Returns the string converted to `snake_case`.
  func to_snake_case() -> String: pass

  ## Returns the string converted to `UPPERCASE`.
  func to_upper() -> String: pass

  ## Converts the string to a [url=https://en.wikipedia.org/wiki/UTF-8]UTF-8[/url] encoded `PackedByteArray`. This method is slightly slower than `to_ascii_buffer`, but supports all UTF-8 characters. For most cases, prefer using this method. This is the inverse of `PackedByteArray.get_string_from_utf8`.
  func to_utf8_buffer() -> PackedByteArray: pass

  ## Converts the string to a [url=https://en.wikipedia.org/wiki/UTF-16]UTF-16[/url] encoded `PackedByteArray`. This is the inverse of `PackedByteArray.get_string_from_utf16`.
  func to_utf16_buffer() -> PackedByteArray: pass

  ## Converts the string to a [url=https://en.wikipedia.org/wiki/UTF-32]UTF-32[/url] encoded `PackedByteArray`. This is the inverse of `PackedByteArray.get_string_from_utf32`.
  func to_utf32_buffer() -> PackedByteArray: pass

  ## Converts the string to a [url=https://en.wikipedia.org/wiki/Wide_character]wide character[/url] (`wchar_t`, UTF-16 on Windows, UTF-32 on other platforms) encoded `PackedByteArray`. This is the inverse of `PackedByteArray.get_string_from_wchar`.
  func to_wchar_buffer() -> PackedByteArray: pass

  ## Removes the given `prefix` from the start of the string, or returns the string unchanged.
  func trim_prefix(prefix: String) -> String: pass

  ## Removes the given `suffix` from the end of the string, or returns the string unchanged.
  func trim_suffix(suffix: String) -> String: pass

  ## Returns the character code at position `at`.
  func unicode_at(at: int) -> int: pass

  ## Decodes the string from its URL-encoded format. This method is meant to properly decode the parameters in a URL when receiving an HTTP request. See also `uri_encode`.
  func uri_decode() -> String: pass

  ## Encodes the string to URL-friendly format. This method is meant to properly encode the parameters in a URL when sending an HTTP request. See also `uri_decode`.
  func uri_encode() -> String: pass

  ## Decodes the file path from its URL-encoded format. Unlike `uri_decode` this method leaves `+` as is.
  func uri_file_decode() -> String: pass

  ## Returns a copy of the string with all characters that are not allowed in `is_valid_filename` replaced with underscores.
  func validate_filename() -> String: pass

  ## Returns a copy of the string with all characters that are not allowed in `Node.name` (`.` `:` `@` `/` `"` `%`) replaced with underscores.
  func validate_node_name() -> String: pass

  ## Returns a copy of the string with special characters escaped using the XML standard. If `escape_quotes` is `true`, the single quote (`'`) and double quote (`"`) characters are also escaped.
  func xml_escape(escape_quotes: bool = false) -> String: pass

  ## Returns a copy of the string with escaped characters replaced by their meanings according to the XML standard.
  func xml_unescape() -> String: pass
