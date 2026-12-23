<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * Performs a full case fold conversion which removes case distinctions present in the
 * string. This is used for caseless matching. This may change the length of the
 * string. Available since PHP 7.3.
 * @var int
 */
const MB_CASE_FOLD = UNKNOWN;

/**
 * Performs a simple case fold conversion which removes case distinctions present in
 * the string. This is used for caseless matching. This does not change the length of
 * the string. Used by case-insensitive operations internally by the MBString
 * extension. Available as of PHP 7.3.
 * @var int
 */
const MB_CASE_FOLD_SIMPLE = UNKNOWN;

/**
 * Performs a full lower-case folding. This may change the length of the string. This
 * is the mode used by mb_strtolower().
 * @var int
 */
const MB_CASE_LOWER = UNKNOWN;

/**
 * Performs a simple lower-case fold conversion. This does not change the length of the
 * string. Available as of PHP 7.3.
 * @var int
 */
const MB_CASE_LOWER_SIMPLE = UNKNOWN;

/**
 * Performs a full title-case conversion based on the Cased and CaseIgnorable derived
 * Unicode properties. In particular this improves handling of quotes and apostrophes.
 * This may change the length of the string.
 * @var int
 */
const MB_CASE_TITLE = UNKNOWN;

/**
 * Performs simple title-case fold conversion. This does not change the length of the
 * string. Available as of PHP 7.3.
 * @var int
 */
const MB_CASE_TITLE_SIMPLE = UNKNOWN;

/**
 * Performs a full upper-case folding. This may change the length of the string. This
 * is the mode used by mb_strtoupper().
 * @var int
 */
const MB_CASE_UPPER = UNKNOWN;

/**
 * Performs simple upper-case fold conversion. This does not change the length of the
 * string. Available as of PHP 7.3.
 * @var int
 */
const MB_CASE_UPPER_SIMPLE = UNKNOWN;

/**
 * The Oniguruma version, e.g. `6.9.4`. Available as of PHP 7.4.
 * @var string
 */
const MB_ONIGURUMA_VERSION = UNKNOWN;

/**
 * Check if strings are valid for the specified encoding
 * @param array|string|null $value The byte stream or `array` to check. If it is omitted, this
 *     function checks all the input from the beginning of the request.
 * @param ?string $encoding The expected encoding.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.mb-check-encoding.php
 */
function mb_check_encoding(array|string|null $value = NULL, ?string $encoding = NULL): bool {}

/**
 * Return character by Unicode code point value
 * @param int $codepoint A Unicode codepoint value, e.g. `128024` for U+1F418 ELEPHANT
 * @return string|false A string containing the requested character, if it can be represented in
 *     the specified encoding Returns false on failure..
 * @link https://www.php.net/manual/en/function.mb-chr.php
 */
function mb_chr(int $codepoint, ?string $encoding = NULL): string|false {}

/**
 * Perform case folding on a string
 * @param string $string The `string` being converted.
 * @param int $mode The mode of the conversion. It can be one of `MB_CASE_UPPER`, `MB_CASE_LOWER`,
 *     `MB_CASE_TITLE`, `MB_CASE_FOLD`, `MB_CASE_UPPER_SIMPLE`, `MB_CASE_LOWER_SIMPLE`,
 *     `MB_CASE_TITLE_SIMPLE`, `MB_CASE_FOLD_SIMPLE`.
 * @return string A case folded version of `string` converted in the way specified by `mode`.
 * @link https://www.php.net/manual/en/function.mb-convert-case.php
 */
function mb_convert_case(string $string, int $mode, ?string $encoding = NULL): string {}

/**
 * Convert a string from one character encoding to another
 * @param array|string $string The `string` or `array` to be converted.
 * @param string $to_encoding The desired encoding of the result.
 * @param array|string|null $from_encoding The current encoding used to interpret `string`.
 *     Multiple encodings may be specified as an `array` or comma separated list, in which case the
 *     correct encoding will be guessed using the same algorithm as `mb_detect_encoding`.
 * @return array|string|false The encoded `string` or `array` on success, Returns false on
 *     failure..
 * @link https://www.php.net/manual/en/function.mb-convert-encoding.php
 */
function mb_convert_encoding(array|string $string, string $to_encoding, array|string|null $from_encoding = NULL): array|string|false {}

/**
 * Convert "kana" one from another ("zen-kaku", "han-kaku" and more)
 * @param string $string The `string` being converted.
 * @param string $mode The conversion option.
 * @return string The converted `string`.
 * @link https://www.php.net/manual/en/function.mb-convert-kana.php
 */
function mb_convert_kana(string $string, string $mode = 'KV', ?string $encoding = NULL): string {}

/**
 * Convert character code in variable(s)
 * @param string $to_encoding The encoding that the `string` is being converted to.
 * @param array|string $from_encoding The current encoding of the variables. Multiple encodings
 *     may be specified as an `array` or comma separated `string`, in which case the encoding is
 *     detected among the listed encodings. `"auto"` is expanded according to the mbstring.language
 *     INI setting.
 * @param mixed $var `var` is the reference to the variable being converted. String, Array and
 *     Object are accepted. `mb_convert_variables` assumes all parameters have the same encoding.
 * @param mixed $vars Additional `var`s.
 * @return string|false The character encoding before conversion for success, or `false` for
 *     failure.
 * @link https://www.php.net/manual/en/function.mb-convert-variables.php
 */
function mb_convert_variables(string $to_encoding, array|string $from_encoding, mixed &$var, mixed &...$vars): string|false {}

/**
 * Decode string in MIME header field
 * @param string $string The `string` being decoded.
 * @return string The decoded `string` in internal character encoding.
 * @link https://www.php.net/manual/en/function.mb-decode-mimeheader.php
 */
function mb_decode_mimeheader(string $string): string {}

/**
 * Decode HTML numeric string reference to character
 * @param string $string The `string` being decoded.
 * @param array $map `map` is an `array` that specifies the code area to convert.
 * @return string The converted `string`.
 * @link https://www.php.net/manual/en/function.mb-decode-numericentity.php
 */
function mb_decode_numericentity(string $string, array $map, ?string $encoding = NULL): string {}

/**
 * Detect character encoding
 * @param string $string The `string` being inspected.
 * @param array|string|null $encodings A list of character encodings to try. The list may be
 *     specified as an array of strings, or a single string separated by commas.
 * @param bool $strict Controls the behaviour when `string` is not valid in any of the listed
 *     `encodings`. If `strict` is set to `false`, the closest matching encoding will be returned; if
 *     `strict` is set to `true`, `false` will be returned.
 * @return string|false The detected character encoding, or `false` if the string is not valid in
 *     any of the listed encodings.
 * @link https://www.php.net/manual/en/function.mb-detect-encoding.php
 */
function mb_detect_encoding(string $string, array|string|null $encodings = NULL, bool $strict = false): string|false {}

/**
 * Set/Get character encoding detection order
 * @param array|string|null $encoding `encoding` is an `array` or comma separated list of
 *     character encoding. See supported encodings.
 * @return array|bool When setting the encoding detection order, `true` is returned on success or
 *     `false` on failure.
 * @link https://www.php.net/manual/en/function.mb-detect-order.php
 */
function mb_detect_order(array|string|null $encoding = NULL): array|bool {}

/**
 * Encode string for MIME header
 * @param string $string The `string` being encoded. Its encoding should be same as
 *     `mb_internal_encoding`.
 * @param ?string $charset `charset` specifies the name of the character set in which `string` is
 *     represented in. The default value is determined by the current NLS setting
 *     (`mbstring.language`).
 * @param ?string $transfer_encoding `transfer_encoding` specifies the scheme of MIME encoding. It
 *     should be either `"B"` (Base64) or `"Q"` (Quoted-Printable). Falls back to `"B"` if not given.
 * @param string $newline `newline` specifies the EOL (end-of-line) marker with which
 *     `mb_encode_mimeheader` performs line-folding (a RFC term, the act of breaking a line longer
 *     than a certain length into multiple lines. The length is currently hard-coded to 74
 *     characters). Falls back to `"\r\n"` (CRLF) if not given.
 * @param int $indent Indentation of the first line (number of characters in the header before
 *     `string`).
 * @return string A converted version of the `string` represented in ASCII.
 * @link https://www.php.net/manual/en/function.mb-encode-mimeheader.php
 */
function mb_encode_mimeheader(string $string, ?string $charset = NULL, ?string $transfer_encoding = NULL, string $newline = '
', int $indent = 0): string {}

/**
 * Encode character to HTML numeric string reference
 * @param string $string The `string` being encoded.
 * @param array $map `map` is array specifies code area to convert.
 * @param bool $hex Whether the returned entity reference should be in hexadecimal notation
 *     (otherwise it is in decimal notation).
 * @return string The converted `string`.
 * @link https://www.php.net/manual/en/function.mb-encode-numericentity.php
 */
function mb_encode_numericentity(string $string, array $map, ?string $encoding = NULL, bool $hex = false): string {}

/**
 * Get aliases of a known encoding type
 * @param string $encoding The encoding type being checked, for aliases.
 * @return array Returns a numerically indexed array of encoding aliases.
 * @link https://www.php.net/manual/en/function.mb-encoding-aliases.php
 */
function mb_encoding_aliases(string $encoding): array {}

/**
 * Regular expression match with multibyte support
 * @param string $pattern The search pattern.
 * @param string $string The search `string`.
 * @param mixed $matches If matches are found for parenthesized substrings of `pattern` and the
 *     function is called with the third argument `matches`, the matches will be stored in the
 *     elements of the array `matches`. If no matches are found, `matches` is set to an empty array.
 * @return bool Returns whether `pattern` matches `string`.
 * @link https://www.php.net/manual/en/function.mb-ereg.php
 */
function mb_ereg(string $pattern, string $string, &$matches = NULL): bool {}

/**
 * Regular expression match for multibyte string
 * @param string $pattern The regular expression pattern.
 * @param string $string The `string` being evaluated.
 * @param ?string $options The search option. See `mb_regex_set_options` for explanation.
 * @return bool Returns `true` if `string` matches the regular expression `pattern`, `false` if
 *     not.
 * @link https://www.php.net/manual/en/function.mb-ereg-match.php
 */
function mb_ereg_match(string $pattern, string $string, ?string $options = NULL): bool {}

/**
 * Replace regular expression with multibyte support
 * @param string $pattern The regular expression pattern.
 * @param string $replacement The replacement text.
 * @param string $string The `string` being checked.
 * @param ?string $options The search option. See `mb_regex_set_options` for explanation.
 * @return string|false|null The resultant `string` on success, or `false` on error. If `string`
 *     is not valid for the current encoding, `null` is returned.
 * @link https://www.php.net/manual/en/function.mb-ereg-replace.php
 */
function mb_ereg_replace(string $pattern, string $replacement, string $string, ?string $options = NULL): string|false|null {}

/**
 * Perform a regular expression search and replace with multibyte support using a callback
 * @param string $pattern The regular expression pattern.
 * @param callable $callback A callback that will be called and passed an array of matched
 *     elements in the `string` string. The callback should return the replacement string.
 * @param string $string The `string` being checked.
 * @param ?string $options The search option. See `mb_regex_set_options` for explanation.
 * @return string|false|null The resultant `string` on success, or `false` on error. If `string`
 *     is not valid for the current encoding, `null` is returned.
 * @link https://www.php.net/manual/en/function.mb-ereg-replace-callback.php
 */
function mb_ereg_replace_callback(string $pattern, callable $callback, string $string, ?string $options = NULL): string|false|null {}

/**
 * Multibyte regular expression match for predefined multibyte string
 * @param ?string $pattern The search pattern.
 * @param ?string $options The search option. See `mb_regex_set_options` for explanation.
 * @return bool `mb_ereg_search` returns `true` if the multibyte string matches with the regular
 *     expression, or `false` otherwise. The `string` for matching is set by `mb_ereg_search_init`. If
 *     `pattern` is not specified, the previous one is used.
 * @link https://www.php.net/manual/en/function.mb-ereg-search.php
 */
function mb_ereg_search(?string $pattern = NULL, ?string $options = NULL): bool {}

/**
 * Returns start point for next regular expression match
 * @return int `mb_ereg_search_getpos` returns the point to start regular expression match for
 *     `mb_ereg_search`, `mb_ereg_search_pos`, `mb_ereg_search_regs`. The position is represented by
 *     bytes from the head of string.
 * @link https://www.php.net/manual/en/function.mb-ereg-search-getpos.php
 */
function mb_ereg_search_getpos(): int {}

/**
 * Retrieve the result from the last multibyte regular expression match
 * @return array|false An `array` including the sub-string of matched part by last
 *     `mb_ereg_search`, `mb_ereg_search_pos`, `mb_ereg_search_regs`.
 * @link https://www.php.net/manual/en/function.mb-ereg-search-getregs.php
 */
function mb_ereg_search_getregs(): array|false {}

/**
 * Setup string and regular expression for a multibyte regular expression match
 * @param string $string The search string.
 * @param ?string $pattern The search pattern.
 * @param ?string $options The search option. See `mb_regex_set_options` for explanation.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.mb-ereg-search-init.php
 */
function mb_ereg_search_init(string $string, ?string $pattern = NULL, ?string $options = NULL): bool {}

/**
 * Returns position and length of a matched part of the multibyte regular expression for a
 *     predefined multibyte string
 * @param ?string $pattern The search pattern.
 * @param ?string $options The search option. See `mb_regex_set_options` for explanation.
 * @return array|false An `array` containing two elements. The first element is the offset, in
 *     bytes, where the match begins relative to the start of the search string, and the second
 *     element is the length in bytes of the match.
 * @link https://www.php.net/manual/en/function.mb-ereg-search-pos.php
 */
function mb_ereg_search_pos(?string $pattern = NULL, ?string $options = NULL): array|false {}

/**
 * Returns the matched part of a multibyte regular expression
 * @param ?string $pattern The search pattern.
 * @param ?string $options The search option. See `mb_regex_set_options` for explanation.
 * @return array|false `mb_ereg_search_regs` executes the multibyte regular expression match, and
 *     if there are some matched part, it returns an `array` including substring of matched part as
 *     first element, the first grouped part with brackets as second element, the second grouped part
 *     as third element, and so on. It returns `false` on error.
 * @link https://www.php.net/manual/en/function.mb-ereg-search-regs.php
 */
function mb_ereg_search_regs(?string $pattern = NULL, ?string $options = NULL): array|false {}

/**
 * Set start point of next regular expression match
 * @param int $offset The position to set. If it is negative, it counts from the end of the
 *     string.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.mb-ereg-search-setpos.php
 */
function mb_ereg_search_setpos(int $offset): bool {}

/**
 * Regular expression match ignoring case with multibyte support
 * @param string $pattern The regular expression pattern.
 * @param string $string The `string` being searched.
 * @param mixed $matches If matches are found for parenthesized substrings of `pattern` and the
 *     function is called with the third argument `matches`, the matches will be stored in the
 *     elements of the array `matches`. If no matches are found, `matches` is set to an empty array.
 * @return bool Returns whether `pattern` matches `string`.
 * @link https://www.php.net/manual/en/function.mb-eregi.php
 */
function mb_eregi(string $pattern, string $string, &$matches = NULL): bool {}

/**
 * Replace regular expression with multibyte support ignoring case
 * @param string $pattern The regular expression pattern. Multibyte characters may be used. The
 *     case will be ignored.
 * @param string $replacement The replacement text.
 * @param string $string The searched `string`.
 * @param ?string $options The search option. See `mb_regex_set_options` for explanation.
 * @return string|false|null The resultant `string` or `false` on error. If `string` is not valid
 *     for the current encoding, `null` is returned.
 * @link https://www.php.net/manual/en/function.mb-eregi-replace.php
 */
function mb_eregi_replace(string $pattern, string $replacement, string $string, ?string $options = NULL): string|false|null {}

/**
 * Get internal settings of mbstring
 * @return array|string|int|false|null An `array` of type information if `type` is not specified,
 *     otherwise a specific `type`, Returns false on failure..
 * @link https://www.php.net/manual/en/function.mb-get-info.php
 */
function mb_get_info(string $type = 'all'): array|string|int|false|null {}

/**
 * Detect HTTP input character encoding
 * @param ?string $type Input string specifies the input type. `"G"` for GET, `"P"` for POST,
 *     `"C"` for COOKIE, `"S"` for string, `"L"` for list, and `"I"` for the whole list (will return
 *     `array`). If type is omitted, it returns the last input type processed.
 * @return array|string|false The character encoding name, as per the `type`, or an array of
 *     character encoding names, if `type` is `"I"`. If `mb_http_input` does not process specified
 *     HTTP input, it returns `false`.
 * @link https://www.php.net/manual/en/function.mb-http-input.php
 */
function mb_http_input(?string $type = NULL): array|string|false {}

/**
 * Set/Get HTTP output character encoding
 * @param ?string $encoding If `encoding` is set, `mb_http_output` sets the HTTP output character
 *     encoding to `encoding`.
 * @return string|bool If `encoding` is omitted, `mb_http_output` returns the current HTTP output
 *     character encoding. Otherwise, Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.mb-http-output.php
 */
function mb_http_output(?string $encoding = NULL): string|bool {}

/**
 * Set/Get internal character encoding
 * @param ?string $encoding `encoding` is the character encoding name used for the HTTP input
 *     character encoding conversion, HTTP output character encoding conversion, and the default
 *     character encoding for string functions defined by the mbstring module.
 * @return string|bool If `encoding` is set, then Returns true on success or false on failure. In
 *     this case, the character encoding for multibyte regex is NOT changed. If `encoding` is omitted,
 *     then the current character encoding name is returned.
 * @link https://www.php.net/manual/en/function.mb-internal-encoding.php
 */
function mb_internal_encoding(?string $encoding = NULL): string|bool {}

/**
 * Set/Get current language
 * @param ?string $language Used for encoding e-mail messages. The valid languages are listed in
 *     the following table. `mb_send_mail` uses this setting to encode e-mail.
 * @return string|bool If `language` is set and `language` is valid, it returns `true`. Otherwise,
 *     it returns `false`. When `language` is omitted or `null`, it returns the language name as a
 *     `string`.
 * @link https://www.php.net/manual/en/function.mb-language.php
 */
function mb_language(?string $language = NULL): string|bool {}

/**
 * Make a string's first character lowercase
 * @param string $string The input string.
 * @return string Returns the resulting string.
 * @link https://www.php.net/manual/en/function.mb-lcfirst.php
 */
function mb_lcfirst(string $string, ?string $encoding = NULL): string {}

/**
 * Returns an array of all supported encodings
 * @return array Returns a numerically indexed array.
 * @link https://www.php.net/manual/en/function.mb-list-encodings.php
 */
function mb_list_encodings(): array {}

/**
 * Strip whitespace (or other characters) from the beginning of a string
 * @param string $string The input string.
 * @return string This function returns a string with whitespace stripped from the beginning of
 *     `string`.
 * @link https://www.php.net/manual/en/function.mb-ltrim.php
 */
function mb_ltrim(string $string, ?string $characters = NULL, ?string $encoding = NULL): string {}

/**
 * Get Unicode code point of character
 * @param string $string A string
 * @return int|false The Unicode code point for the first character of `string` Returns false on
 *     failure..
 * @link https://www.php.net/manual/en/function.mb-ord.php
 */
function mb_ord(string $string, ?string $encoding = NULL): int|false {}

/**
 * Callback function converts character encoding in output buffer
 * @param string $string The contents of the output buffer.
 * @param int $status The status of the output buffer.
 * @return string The converted `string`.
 * @link https://www.php.net/manual/en/function.mb-output-handler.php
 */
function mb_output_handler(string $string, int $status): string {}

/**
 * Parse GET/POST/COOKIE data and set global variable
 * @param string $string The URL encoded data.
 * @param mixed $result An `array` containing decoded and character encoded converted values.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.mb-parse-str.php
 */
function mb_parse_str(string $string, &$result): bool {}

/**
 * Get MIME charset string
 * @param string $encoding The encoding being checked.
 * @return string|false The MIME `charset` `string` for character encoding `encoding`, or `false`
 *     if no charset is preferred for the given `encoding`.
 * @link https://www.php.net/manual/en/function.mb-preferred-mime-name.php
 */
function mb_preferred_mime_name(string $encoding): string|false {}

/**
 * Set/Get character encoding for multibyte regex
 * @return string|bool If `encoding` is set, then Returns true on success or false on failure. In
 *     this case, the internal character encoding is NOT changed. If `encoding` is omitted, then the
 *     current character encoding name for a multibyte regex is returned.
 * @link https://www.php.net/manual/en/function.mb-regex-encoding.php
 */
function mb_regex_encoding(?string $encoding = NULL): string|bool {}

/**
 * Set/Get the default options for mbregex functions
 * @param ?string $options The options to set. This is a string where each character is an option.
 *     To set a mode, the mode character must be the last one set, however there can only be set one
 *     mode but multiple options.
 * @return string The previous options. If `options` is omitted or `null`, it returns the `string`
 *     that describes the current options.
 * @link https://www.php.net/manual/en/function.mb-regex-set-options.php
 */
function mb_regex_set_options(?string $options = NULL): string {}

/**
 * Strip whitespace (or other characters) from the end of a string
 * @param string $string The input string.
 * @return string Returns the modified string.
 * @link https://www.php.net/manual/en/function.mb-rtrim.php
 */
function mb_rtrim(string $string, ?string $characters = NULL, ?string $encoding = NULL): string {}

/**
 * Replace ill-formed byte sequences with the substitute character
 * @param string $string The input string.
 * @param ?string $encoding The encoding used to interpret `string`. If it is omitted or `null`,
 *     the mbstring.internal_encoding setting will be used if set, otherwise the default_charset
 *     setting will be used.
 * @return string The `string` result with invalid byte sequences replaced.
 * @link https://www.php.net/manual/en/function.mb-scrub.php
 */
function mb_scrub(string $string, ?string $encoding = NULL): string {}

/**
 * Send encoded mail
 * @param string $to The mail addresses being sent to. Multiple recipients may be specified by
 *     putting a comma between each address in `to`. This parameter is not automatically encoded.
 * @param string $subject The subject of the mail.
 * @param string $message The message of the mail.
 * @param array|string $additional_headers `String` or `array` to be inserted at the end of the
 *     email header.
 * @param ?string $additional_params `additional_params` is a MTA command line parameter. It is
 *     useful when setting the correct Return-Path header when using sendmail.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.mb-send-mail.php
 */
function mb_send_mail(string $to, string $subject, string $message, array|string $additional_headers = [], ?string $additional_params = NULL): bool {}

/**
 * Split multibyte string using regular expression
 * @param string $pattern The regular expression pattern.
 * @param string $string The `string` being split.
 * @param int $limit If optional parameter `limit` is specified, it will be split in `limit`
 *     elements as maximum.
 * @return array|false The result as an `array`, Returns false on failure..
 * @link https://www.php.net/manual/en/function.mb-split.php
 */
function mb_split(string $pattern, string $string, int $limit = -1): array|false {}

/**
 * Pad a multibyte string to a certain length with another multibyte string
 * @param string $string The input string.
 * @param int $length If the value of `length` is negative, less than, or equal to the length of
 *     the input string, no padding takes place, and `string` will be returned.
 * @param int $pad_type Optional argument `pad_type` can be `STR_PAD_RIGHT`, `STR_PAD_LEFT`, or
 *     `STR_PAD_BOTH`. By default `STR_PAD_RIGHT`.
 * @return string Returns the padded string.
 * @link https://www.php.net/manual/en/function.mb-str-pad.php
 */
function mb_str_pad(string $string, int $length, string $pad_string = ' ', int $pad_type = STR_PAD_RIGHT, ?string $encoding = NULL): string {}

/**
 * Given a multibyte string, return an array of its characters
 * @param string $string The `string` to split into characters or chunks.
 * @param int $length If specified, each element of the returned array will be composed of
 *     multiple characters instead of a single character.
 * @param ?string $encoding A string specifying one of the supported encodings.
 * @return array `mb_str_split` returns an array of strings.
 * @link https://www.php.net/manual/en/function.mb-str-split.php
 */
function mb_str_split(string $string, int $length = 1, ?string $encoding = NULL): array {}

/**
 * Get part of string
 * @param string $string The `string` being cut.
 * @param int $start If `start` is non-negative, the returned string will start at the `start`'th
 *     byte position in `string`, counting from zero. For instance, in the string '`abcdef`', the byte
 *     at position `0` is '`a`', the byte at position `2` is '`c`', and so forth.
 * @param ?int $length Length in bytes. If omitted or `null` is passed, extract all bytes to the
 *     end of the string.
 * @return string `mb_strcut` returns the portion of `string` specified by the `start` and
 *     `length` parameters.
 * @link https://www.php.net/manual/en/function.mb-strcut.php
 */
function mb_strcut(string $string, int $start, ?int $length = NULL, ?string $encoding = NULL): string {}

/**
 * Get truncated string with specified width
 * @param string $string The `string` being decoded.
 * @param int $start The start position offset. Number of characters from the beginning of string
 *     (first character is 0), or if start is negative, number of characters from the end of the
 *     string.
 * @param int $width The width of the desired trim. If negative width is specified, count from the
 *     end of the string. Passing negative width is deprecated as of PHP 8.3.0.
 * @param string $trim_marker A string that is added to the end of string when string is
 *     truncated.
 * @return string The truncated `string`. If `trim_marker` is set, `trim_marker` replaces the last
 *     chars to match the `width`.
 * @link https://www.php.net/manual/en/function.mb-strimwidth.php
 */
function mb_strimwidth(string $string, int $start, int $width, string $trim_marker = '', ?string $encoding = NULL): string {}

/**
 * Finds position of first occurrence of a string within another, case insensitive
 * @param string $haystack The string from which to get the position of the first occurrence of
 *     `needle`
 * @param string $needle The string to find in `haystack`
 * @param int $offset The position in `haystack` to start searching. A negative offset counts from
 *     the end of the string.
 * @return int|false Return the numeric position of the first occurrence of `needle` in the
 *     `haystack` string, or `false` if `needle` is not found.
 * @link https://www.php.net/manual/en/function.mb-stripos.php
 */
function mb_stripos(string $haystack, string $needle, int $offset = 0, ?string $encoding = NULL): int|false {}

/**
 * Finds first occurrence of a string within another, case insensitive
 * @param string $haystack The string from which to get the first occurrence of `needle`
 * @param string $needle The string to find in `haystack`
 * @param bool $before_needle Determines which portion of `haystack` this function returns. If set
 *     to `true`, it returns all of `haystack` from the beginning to the first occurrence of `needle`
 *     (excluding needle). If set to `false`, it returns all of `haystack` from the first occurrence
 *     of `needle` to the end (including needle).
 * @return string|false Returns the portion of `haystack`, or `false` if `needle` is not found.
 * @link https://www.php.net/manual/en/function.mb-stristr.php
 */
function mb_stristr(string $haystack, string $needle, bool $before_needle = false, ?string $encoding = NULL): string|false {}

/**
 * Get string length
 * @param string $string The `string` being checked for length.
 * @return int Returns the number of characters in `string` `string` having character encoding
 *     `encoding`. A multi-byte character is counted as 1.
 * @link https://www.php.net/manual/en/function.mb-strlen.php
 */
function mb_strlen(string $string, ?string $encoding = NULL): int {}

/**
 * Find position of first occurrence of string in a string
 * @param string $haystack The string from which to get the position of the first occurrence of
 *     `needle`.
 * @param string $needle The string to find in `haystack`. In contrast with `strpos`, numeric
 *     values are not applied as the ordinal value of a character.
 * @param int $offset The search offset in characters. If it is not specified, 0 is used. A
 *     negative offset counts from the end of the string.
 * @return int|false Returns the character position (not byte position) of the first occurrence of
 *     `needle` in the `haystack` `string`, counting from `0`. Returns `false` if `needle` is not
 *     found.
 * @link https://www.php.net/manual/en/function.mb-strpos.php
 */
function mb_strpos(string $haystack, string $needle, int $offset = 0, ?string $encoding = NULL): int|false {}

/**
 * Finds the last occurrence of a character in a string within another
 * @param string $haystack The string from which to get the last occurrence of `needle`.
 * @param string $needle The string to find in `haystack`.
 * @param bool $before_needle Determines which portion of `haystack` this function returns. If set
 *     to `true`, it returns all of `haystack` from the beginning to the last occurrence of `needle`.
 *     If set to `false`, it returns all of `haystack` from the last occurrence of `needle` to the
 *     end.
 * @return string|false Returns the portion of `haystack`. or `false` if `needle` is not found.
 * @link https://www.php.net/manual/en/function.mb-strrchr.php
 */
function mb_strrchr(string $haystack, string $needle, bool $before_needle = false, ?string $encoding = NULL): string|false {}

/**
 * Finds the last occurrence of a character in a string within another, case insensitive
 * @param string $haystack The string from which to get the last occurrence of `needle`.
 * @param string $needle The string to find in `haystack`.
 * @param bool $before_needle Determines which portion of `haystack` this function returns. If set
 *     to `true`, it returns all of `haystack` from the beginning to the last occurrence of `needle`.
 *     If set to `false`, it returns all of `haystack` from the last occurrence of `needle` to the
 *     end.
 * @return string|false Returns the portion of `haystack`. or `false` if `needle` is not found.
 * @link https://www.php.net/manual/en/function.mb-strrichr.php
 */
function mb_strrichr(string $haystack, string $needle, bool $before_needle = false, ?string $encoding = NULL): string|false {}

/**
 * Finds position of last occurrence of a string within another, case insensitive
 * @param string $haystack The string from which to get the position of the last occurrence of
 *     `needle`.
 * @param string $needle The string to find in `haystack`.
 * @param int $offset May be specified to begin searching an arbitrary number of characters into
 *     the `haystack`. Negative values will stop searching at an arbitrary point prior to the end of
 *     the `haystack`.
 * @return int|false Return the numeric position of the last occurrence of `needle` in the
 *     `haystack` string, or `false` if `needle` is not found.
 * @link https://www.php.net/manual/en/function.mb-strripos.php
 */
function mb_strripos(string $haystack, string $needle, int $offset = 0, ?string $encoding = NULL): int|false {}

/**
 * Find position of last occurrence of a string in a string
 * @param string $haystack The `string` being checked, for the last occurrence of `needle`
 * @param string $needle The `string` to find in `haystack`.
 * @param int $offset May be specified to begin searching an arbitrary number of characters into
 *     the `haystack`. Negative values will stop searching at an arbitrary point prior to the end of
 *     the `haystack`.
 * @return int|false Returns the numeric position of the last occurrence of `needle` in the
 *     `haystack` `string`. If `needle` is not found, it returns `false`.
 * @link https://www.php.net/manual/en/function.mb-strrpos.php
 */
function mb_strrpos(string $haystack, string $needle, int $offset = 0, ?string $encoding = NULL): int|false {}

/**
 * Finds first occurrence of a string within another
 * @param string $haystack The string from which to get the first occurrence of `needle`
 * @param string $needle The string to find in `haystack`
 * @param bool $before_needle Determines which portion of `haystack` this function returns. If set
 *     to `true`, it returns all of `haystack` from the beginning to the first occurrence of `needle`
 *     (excluding needle). If set to `false`, it returns all of `haystack` from the first occurrence
 *     of `needle` to the end (including needle).
 * @return string|false Returns the portion of `haystack`, or `false` if `needle` is not found.
 * @link https://www.php.net/manual/en/function.mb-strstr.php
 */
function mb_strstr(string $haystack, string $needle, bool $before_needle = false, ?string $encoding = NULL): string|false {}

/**
 * Make a string lowercase
 * @param string $string The `string` being lowercased.
 * @return string `string` with all alphabetic characters converted to lowercase.
 * @link https://www.php.net/manual/en/function.mb-strtolower.php
 */
function mb_strtolower(string $string, ?string $encoding = NULL): string {}

/**
 * Make a string uppercase
 * @param string $string The `string` being uppercased.
 * @return string `string` with all alphabetic characters converted to uppercase.
 * @link https://www.php.net/manual/en/function.mb-strtoupper.php
 */
function mb_strtoupper(string $string, ?string $encoding = NULL): string {}

/**
 * Return width of string
 * @param string $string The `string` being decoded.
 * @return int The width of `string` `string`.
 * @link https://www.php.net/manual/en/function.mb-strwidth.php
 */
function mb_strwidth(string $string, ?string $encoding = NULL): int {}

/**
 * Set/Get substitution character
 * @param string|int|null $substitute_character Specify the Unicode value as an `int`, or as one
 *     of the following `string`s: `"none"`: no output `"long"`: Output character code value (Example:
 *     `U+3000`, `JIS+7E7E`) `"entity"`: Output character entity (Example: `&#x200;`)
 * @return string|int|bool If `substitute_character` is set, it returns `true` for success,
 *     otherwise returns `false`. If `substitute_character` is not set, it returns the current
 *     setting.
 * @link https://www.php.net/manual/en/function.mb-substitute-character.php
 */
function mb_substitute_character(string|int|null $substitute_character = NULL): string|int|bool {}

/**
 * Get part of string
 * @param string $string The `string` to extract the substring from.
 * @param int $start If `start` is non-negative, the returned string will start at the `start`'th
 *     position in `string`, counting from zero. For instance, in the string '`abcdef`', the character
 *     at position `0` is '`a`', the character at position `2` is '`c`', and so forth.
 * @param ?int $length Maximum number of characters to use from `string`. If omitted or `null` is
 *     passed, extract all characters to the end of the string.
 * @return string `mb_substr` returns the portion of `string` specified by the `start` and
 *     `length` parameters.
 * @link https://www.php.net/manual/en/function.mb-substr.php
 */
function mb_substr(string $string, int $start, ?int $length = NULL, ?string $encoding = NULL): string {}

/**
 * Count the number of substring occurrences
 * @param string $haystack The `string` being checked.
 * @param string $needle The `string` being found.
 * @return int The number of times the `needle` substring occurs in the `haystack` `string`.
 * @link https://www.php.net/manual/en/function.mb-substr-count.php
 */
function mb_substr_count(string $haystack, string $needle, ?string $encoding = NULL): int {}

/**
 * Strip whitespace (or other characters) from the beginning and end of a string
 * @param string $string The `string` that will be trimmed.
 * @return string The trimmed string.
 * @link https://www.php.net/manual/en/function.mb-trim.php
 */
function mb_trim(string $string, ?string $characters = NULL, ?string $encoding = NULL): string {}

/**
 * Make a string's first character uppercase
 * @param string $string The input string.
 * @param ?string $encoding The string encoding.
 * @return string Returns the resulting string.
 * @link https://www.php.net/manual/en/function.mb-ucfirst.php
 */
function mb_ucfirst(string $string, ?string $encoding = NULL): string {}
