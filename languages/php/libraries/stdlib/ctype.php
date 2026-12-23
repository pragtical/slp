<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * Check for alphanumeric character(s)
 * @param mixed $text The tested string.
 * @return bool Returns `true` if every character in `text` is either a letter or a digit, `false`
 *     otherwise.
 * @link https://www.php.net/manual/en/function.ctype-alnum.php
 */
function ctype_alnum(mixed $text): bool {}

/**
 * Check for alphabetic character(s)
 * @param mixed $text The tested string.
 * @return bool Returns `true` if every character in `text` is a letter from the current locale,
 *     `false` otherwise.
 * @link https://www.php.net/manual/en/function.ctype-alpha.php
 */
function ctype_alpha(mixed $text): bool {}

/**
 * Check for control character(s)
 * @param mixed $text The tested string.
 * @return bool Returns `true` if every character in `text` is a control character from the
 *     current locale, `false` otherwise.
 * @link https://www.php.net/manual/en/function.ctype-cntrl.php
 */
function ctype_cntrl(mixed $text): bool {}

/**
 * Check for numeric character(s)
 * @param mixed $text The tested string.
 * @return bool Returns `true` if every character in the string `text` is a decimal digit, `false`
 *     otherwise.
 * @link https://www.php.net/manual/en/function.ctype-digit.php
 */
function ctype_digit(mixed $text): bool {}

/**
 * Check for any printable character(s) except space
 * @param mixed $text The tested string.
 * @return bool Returns `true` if every character in `text` is printable and actually creates
 *     visible output (no white space), `false` otherwise.
 * @link https://www.php.net/manual/en/function.ctype-graph.php
 */
function ctype_graph(mixed $text): bool {}

/**
 * Check for lowercase character(s)
 * @param mixed $text The tested string.
 * @return bool Returns `true` if every character in `text` is a lowercase letter in the current
 *     locale.
 * @link https://www.php.net/manual/en/function.ctype-lower.php
 */
function ctype_lower(mixed $text): bool {}

/**
 * Check for printable character(s)
 * @param mixed $text The tested string.
 * @return bool Returns `true` if every character in `text` will actually create output (including
 *     blanks). Returns `false` if `text` contains control characters or characters that do not have
 *     any output or control function at all.
 * @link https://www.php.net/manual/en/function.ctype-print.php
 */
function ctype_print(mixed $text): bool {}

/**
 * Check for any printable character which is not whitespace or an alphanumeric character
 * @param mixed $text The tested string.
 * @return bool Returns `true` if every character in `text` is printable, but neither letter,
 *     digit or blank, `false` otherwise.
 * @link https://www.php.net/manual/en/function.ctype-punct.php
 */
function ctype_punct(mixed $text): bool {}

/**
 * Check for whitespace character(s)
 * @param mixed $text The tested string.
 * @return bool Returns `true` if every character in `text` creates some sort of white space,
 *     `false` otherwise. Besides the blank character this also includes tab, vertical tab, line feed,
 *     carriage return and form feed characters.
 * @link https://www.php.net/manual/en/function.ctype-space.php
 */
function ctype_space(mixed $text): bool {}

/**
 * Check for uppercase character(s)
 * @param mixed $text The tested string.
 * @return bool Returns `true` if every character in `text` is an uppercase letter in the current
 *     locale.
 * @link https://www.php.net/manual/en/function.ctype-upper.php
 */
function ctype_upper(mixed $text): bool {}

/**
 * Check for character(s) representing a hexadecimal digit
 * @param mixed $text The tested string.
 * @return bool Returns `true` if every character in `text` is a hexadecimal 'digit', that is a
 *     decimal digit or a character from `[A-Fa-f]` , `false` otherwise.
 * @link https://www.php.net/manual/en/function.ctype-xdigit.php
 */
function ctype_xdigit(mixed $text): bool {}
