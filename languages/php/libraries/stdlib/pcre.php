<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * Build information for the regular expression engine. Check pcre jit support when
 * comparing runtime capabilities.
 * @var bool
 */
const PCRE_JIT_SUPPORT = UNKNOWN;

/**
 * Build information for the regular expression engine. Check pcre version when
 * comparing runtime capabilities.
 * @var string
 */
const PCRE_VERSION = UNKNOWN;

/**
 * Build information for the regular expression engine. Check pcre version major when
 * comparing runtime capabilities.
 * @var int
 */
const PCRE_VERSION_MAJOR = UNKNOWN;

/**
 * Build information for the regular expression engine. Check pcre version minor when
 * comparing runtime capabilities.
 * @var int
 */
const PCRE_VERSION_MINOR = UNKNOWN;

/**
 * PCRE status for backtrack limit error. Inspect `preg_last_error()` after a match
 * and `preg_last_error_msg()` for its message.
 * @var int
 */
const PREG_BACKTRACK_LIMIT_ERROR = UNKNOWN;

/**
 * PCRE status for bad UTF8 error. Inspect `preg_last_error()` after a match and
 * `preg_last_error_msg()` for its message.
 * @var int
 */
const PREG_BAD_UTF8_ERROR = UNKNOWN;

/**
 * PCRE status for bad UTF8 offset error. Inspect `preg_last_error()` after a match
 * and `preg_last_error_msg()` for its message.
 * @var int
 */
const PREG_BAD_UTF8_OFFSET_ERROR = UNKNOWN;

/**
 * Return only the entries that do not match the `preg_grep()` pattern.
 * @var int
 */
const PREG_GREP_INVERT = UNKNOWN;

/**
 * PCRE status for internal error. Inspect `preg_last_error()` after a match and
 * `preg_last_error_msg()` for its message.
 * @var int
 */
const PREG_INTERNAL_ERROR = UNKNOWN;

/**
 * PCRE status for jit stacklimit error. Inspect `preg_last_error()` after a match
 * and `preg_last_error_msg()` for its message.
 * @var int
 */
const PREG_JIT_STACKLIMIT_ERROR = UNKNOWN;

/**
 * PCRE status for no error. Inspect `preg_last_error()` after a match and
 * `preg_last_error_msg()` for its message.
 * @var int
 */
const PREG_NO_ERROR = UNKNOWN;

/**
 * If this flag is passed, for every occurring match the appendant string offset (in
 * bytes) will also be returned. Note that this changes the value of `matches` into an
 * array where every element is an array consisting of the matched string at offset `0`
 * and its string offset into `subject` at offset `1`.
 * @var int
 */
const PREG_OFFSET_CAPTURE = UNKNOWN;

/**
 * Orders results so that `$matches[0]` is an array of full pattern matches,
 * `$matches[1]` is an array of strings matched by the first parenthesized subpattern,
 * and so on.
 * @var int
 */
const PREG_PATTERN_ORDER = UNKNOWN;

/**
 * PCRE status for recursion limit error. Inspect `preg_last_error()` after a match
 * and `preg_last_error_msg()` for its message.
 * @var int
 */
const PREG_RECURSION_LIMIT_ERROR = UNKNOWN;

/**
 * Orders results so that `$matches[0]` is an array of first set of matches,
 * `$matches[1]` is an array of second set of matches, and so on. <?php
 * preg_match_all("|<[^>]+>(.*)</[^>]+>|U", "<b>example: </b><div align=\"left\">this
 * is a test</div>", $out, PREG_SET_ORDER); echo $out[0][0] . ", " . $out[0][1] .
 * @var int
 */
const PREG_SET_ORDER = UNKNOWN;

/**
 * If this flag is set, parenthesized expression in the delimiter pattern will be
 * captured and returned as well.
 * @var int
 */
const PREG_SPLIT_DELIM_CAPTURE = UNKNOWN;

/**
 * If this flag is set, only non-empty pieces will be returned by `preg_split`.
 * @var int
 */
const PREG_SPLIT_NO_EMPTY = UNKNOWN;

/**
 * If this flag is set, for every occurring match the appendant string offset will also
 * be returned. Note that this changes the return value in an array where every element
 * is an array consisting of the matched string at offset `0` and its string offset
 * into `subject` at offset `1`.
 * @var int
 */
const PREG_SPLIT_OFFSET_CAPTURE = UNKNOWN;

/**
 * If this flag is passed, unmatched subpatterns are reported as `null` and are always
 * included in the results (including trailing ones).
 * @var int
 */
const PREG_UNMATCHED_AS_NULL = UNKNOWN;

/**
 * Perform a regular expression search and replace
 * @return array|string|null Returns an `array` if the `subject` parameter is an `array`, or a
 *     `string` otherwise.
 * @link https://www.php.net/manual/en/function.preg-filter.php
 */
function preg_filter(array|string $pattern, array|string $replacement, array|string $subject, int $limit = -1, &$count = NULL): array|string|null {}

/**
 * Return array entries that match the pattern
 * @param string $pattern The pattern to search for, as a string.
 * @param array $array The input array.
 * @param int $flags If set to `PREG_GREP_INVERT`, this function returns the elements of the input
 *     array that do not match the given `pattern`.
 * @return array|false Returns an array indexed using the keys from the `array` array, Returns
 *     false on failure..
 * @link https://www.php.net/manual/en/function.preg-grep.php
 */
function preg_grep(string $pattern, array $array, int $flags = 0): array|false {}

/**
 * Returns the error code of the last PCRE regex execution
 * @return int Returns one of the following constants (explained on their own page):
 *     `PREG_NO_ERROR` `PREG_INTERNAL_ERROR` `PREG_BACKTRACK_LIMIT_ERROR` (see also
 *     pcre.backtrack_limit) `PREG_RECURSION_LIMIT_ERROR` (see also pcre.recursion_limit)
 *     `PREG_BAD_UTF8_ERROR` `PREG_BAD_UTF8_OFFSET_ERROR` `PREG_JIT_STACKLIMIT_ERROR`
 * @link https://www.php.net/manual/en/function.preg-last-error.php
 */
function preg_last_error(): int {}

/**
 * Returns the error message of the last PCRE regex execution
 * @return string Returns the error message on success, or `"No error"` if no error has occurred.
 * @link https://www.php.net/manual/en/function.preg-last-error-msg.php
 */
function preg_last_error_msg(): string {}

/**
 * Perform a regular expression match
 * @param string $pattern The pattern to search for, as a string.
 * @param string $subject The input string.
 * @param mixed $matches If `matches` is provided, then it is filled with the results of search.
 *     `$matches[0]` will contain the text that matched the full pattern, `$matches[1]` will have the
 *     text that matched the first captured parenthesized subpattern, and so on.
 * @param int $flags `flags` can be a combination of the following flags: `PREG_OFFSET_CAPTURE` If
 *     this flag is passed, for every occurring match the appendant string offset (in bytes) will also
 *     be returned.
 * @param int $offset Normally, the search starts from the beginning of the subject string. The
 *     optional parameter `offset` can be used to specify the alternate place from which to start the
 *     search (in bytes).
 * @return int|false `preg_match` returns 1 if the `pattern` matches given `subject`, 0 if it does
 *     not,Returns false on failure..
 * @link https://www.php.net/manual/en/function.preg-match.php
 */
function preg_match(string $pattern, string $subject, &$matches = NULL, int $flags = 0, int $offset = 0): int|false {}

/**
 * Perform a global regular expression match
 * @param string $pattern The pattern to search for, as a string.
 * @param string $subject The input string.
 * @param mixed $matches Array of all matches in multi-dimensional array ordered according to
 *     `flags`.
 * @param int $flags If no order flag is given, `PREG_PATTERN_ORDER` is assumed.
 * @param int $offset Normally, the search starts from the beginning of the subject string. The
 *     optional parameter `offset` can be used to specify the alternate place from which to start the
 *     search (in bytes).
 * @return int|false Returns the number of full pattern matches (which might be zero),Returns
 *     false on failure..
 * @link https://www.php.net/manual/en/function.preg-match-all.php
 */
function preg_match_all(string $pattern, string $subject, &$matches = NULL, int $flags = 0, int $offset = 0): int|false {}

/**
 * Quote regular expression characters
 * @param string $str The input string.
 * @param ?string $delimiter If the optional `delimiter` is specified, it will also be escaped.
 *     This is useful for escaping the delimiter that is required by the PCRE functions. The `/` is
 *     the most commonly used delimiter.
 * @return string Returns the quoted (escaped) string.
 * @link https://www.php.net/manual/en/function.preg-quote.php
 */
function preg_quote(string $str, ?string $delimiter = NULL): string {}

/**
 * Perform a regular expression search and replace
 * @param array|string $pattern The pattern to search for. It can be either a string or an array
 *     with strings.
 * @param array|string $replacement The string or an array with strings to replace. If this
 *     parameter is a string and the `pattern` parameter is an array, all patterns will be replaced by
 *     that string. If both `pattern` and `replacement` parameters are arrays, each `pattern` will be
 *     replaced by the `replacement` counterpart.
 * @param array|string $subject The string or an array with strings to search and replace.
 * @param int $limit The maximum possible replacements for each pattern in each `subject` string.
 *     Defaults to `-1` (no limit).
 * @param mixed $count If specified, this variable will be filled with the number of replacements
 *     done.
 * @return array|string|null `preg_replace` returns an array if the `subject` parameter is an
 *     array, or a string otherwise.
 * @link https://www.php.net/manual/en/function.preg-replace.php
 */
function preg_replace(array|string $pattern, array|string $replacement, array|string $subject, int $limit = -1, &$count = NULL): array|string|null {}

/**
 * Perform a regular expression search and replace using a callback
 * @param array|string $pattern The pattern to search for. It can be either a string or an array
 *     with strings.
 * @param callable $callback A callback that will be called and passed an array of matched
 *     elements in the `subject` string. The callback should return the replacement string. This is
 *     the callback signature:
 * @param array|string $subject The string or an array with strings to search and replace.
 * @param int $limit The maximum possible replacements for each pattern in each `subject` string.
 *     Defaults to `-1` (no limit).
 * @param mixed $count If specified, this variable will be filled with the number of replacements
 *     done.
 * @param int $flags `flags` can be a combination of the `PREG_OFFSET_CAPTURE` and
 *     `PREG_UNMATCHED_AS_NULL` flags, which influence the format of the matches array. See the
 *     description in `preg_match` for more details.
 * @return array|string|null `preg_replace_callback` returns an array if the `subject` parameter
 *     is an array, or a string otherwise. On errors the return value is `null`
 * @link https://www.php.net/manual/en/function.preg-replace-callback.php
 */
function preg_replace_callback(array|string $pattern, callable $callback, array|string $subject, int $limit = -1, &$count = NULL, int $flags = 0): array|string|null {}

/**
 * Perform a regular expression search and replace using callbacks
 * @param array $pattern An associative array mapping patterns (keys) to `callable`s (values).
 * @param array|string $subject The string or an array with strings to search and replace.
 * @param int $limit The maximum possible replacements for each pattern in each `subject` string.
 *     Defaults to `-1` (no limit).
 * @param mixed $count If specified, this variable will be filled with the number of replacements
 *     done.
 * @param int $flags `flags` can be a combination of the `PREG_OFFSET_CAPTURE` and
 *     `PREG_UNMATCHED_AS_NULL` flags, which influence the format of the matches array. See the
 *     description in `preg_match` for more details.
 * @return array|string|null `preg_replace_callback_array` returns an array if the `subject`
 *     parameter is an array, or a string otherwise. On errors the return value is `null`
 * @link https://www.php.net/manual/en/function.preg-replace-callback-array.php
 */
function preg_replace_callback_array(array $pattern, array|string $subject, int $limit = -1, &$count = NULL, int $flags = 0): array|string|null {}

/**
 * Split string by a regular expression
 * @param string $pattern The pattern to search for, as a string.
 * @param string $subject The input string.
 * @param int $limit If specified, then only substrings up to `limit` are returned with the rest
 *     of the string being placed in the last substring. A `limit` of -1 or 0 means "no limit".
 * @param int $flags `flags` can be any combination of the following flags (combined with the `|`
 *     bitwise operator): `PREG_SPLIT_NO_EMPTY` If this flag is set, only non-empty pieces will be
 *     returned by `preg_split`.
 * @return array|false Returns an array containing substrings of `subject` split along boundaries
 *     matched by `pattern`, Returns false on failure..
 * @link https://www.php.net/manual/en/function.preg-split.php
 */
function preg_split(string $pattern, string $subject, int $limit = -1, int $flags = 0): array|false {}
