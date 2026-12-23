<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * Decodes large integers as their original string value.
 * @var int
 */
const JSON_BIGINT_AS_STRING = UNKNOWN;

/**
 * Control character error, possibly incorrectly encoded
 * @var int
 */
const JSON_ERROR_CTRL_CHAR = UNKNOWN;

/**
 * The maximum stack depth has been exceeded
 * @var int
 */
const JSON_ERROR_DEPTH = UNKNOWN;

/**
 * One or more `NAN` or `INF` values in the value to be encoded
 * @var int
 */
const JSON_ERROR_INF_OR_NAN = UNKNOWN;

/**
 * A property name that cannot be encoded was given
 * @var int
 */
const JSON_ERROR_INVALID_PROPERTY_NAME = UNKNOWN;

/**
 * No error has occurred
 * @var int
 */
const JSON_ERROR_NONE = UNKNOWN;

/**
 * Value contains a non-backed enum which cannot be serialized
 * @var int
 */
const JSON_ERROR_NON_BACKED_ENUM = UNKNOWN;

/**
 * One or more recursive references in the value to be encoded
 * @var int
 */
const JSON_ERROR_RECURSION = UNKNOWN;

/**
 * Invalid or malformed JSON
 * @var int
 */
const JSON_ERROR_STATE_MISMATCH = UNKNOWN;

/**
 * Syntax error
 * @var int
 */
const JSON_ERROR_SYNTAX = UNKNOWN;

/**
 * A value of a type that cannot be encoded was given
 * @var int
 */
const JSON_ERROR_UNSUPPORTED_TYPE = UNKNOWN;

/**
 * Malformed UTF-16 characters, possibly incorrectly encoded
 * @var int
 */
const JSON_ERROR_UTF16 = UNKNOWN;

/**
 * Malformed UTF-8 characters, possibly incorrectly encoded
 * @var int
 */
const JSON_ERROR_UTF8 = UNKNOWN;

/**
 * Outputs an object rather than an array when a non-associative array is used.
 * Especially useful when the recipient of the output is expecting an object and the
 * array is empty.
 * @var int
 */
const JSON_FORCE_OBJECT = UNKNOWN;

/**
 * All & are converted to \u0026.
 * @var int
 */
const JSON_HEX_AMP = UNKNOWN;

/**
 * All ' are converted to \u0027.
 * @var int
 */
const JSON_HEX_APOS = UNKNOWN;

/**
 * All " are converted to \u0022.
 * @var int
 */
const JSON_HEX_QUOT = UNKNOWN;

/**
 * All < and > are converted to \u003C and \u003E.
 * @var int
 */
const JSON_HEX_TAG = UNKNOWN;

/**
 * Ignore invalid UTF-8 characters. Available as of PHP 7.2.0.
 * @var int
 */
const JSON_INVALID_UTF8_IGNORE = UNKNOWN;

/**
 * Convert invalid UTF-8 characters to \0xfffd (Unicode Character 'REPLACEMENT
 * CHARACTER') Available as of PHP 7.2.0.
 * @var int
 */
const JSON_INVALID_UTF8_SUBSTITUTE = UNKNOWN;

/**
 * Encodes numeric strings as numbers.
 * @var int
 */
const JSON_NUMERIC_CHECK = UNKNOWN;

/**
 * Decodes JSON objects as PHP array. This option can be added automatically by calling
 * `json_decode` with the second parameter equal to `true`.
 * @var int
 */
const JSON_OBJECT_AS_ARRAY = UNKNOWN;

/**
 * Substitute some unencodable values instead of failing.
 * @var int
 */
const JSON_PARTIAL_OUTPUT_ON_ERROR = UNKNOWN;

/**
 * Ensures that `float` values are always encoded as a float value.
 * @var int
 */
const JSON_PRESERVE_ZERO_FRACTION = UNKNOWN;

/**
 * Use whitespace in returned data to format it.
 * @var int
 */
const JSON_PRETTY_PRINT = UNKNOWN;

/**
 * Throws `JsonException` if an error occurs instead of setting the global error state
 * that is retrieved with `json_last_error` and `json_last_error_msg`.
 * `JSON_PARTIAL_OUTPUT_ON_ERROR` takes precedence over `JSON_THROW_ON_ERROR`.
 * Available as of PHP 7.3.0.
 * @var int
 */
const JSON_THROW_ON_ERROR = UNKNOWN;

/**
 * The line terminators are kept unescaped when `JSON_UNESCAPED_UNICODE` is supplied.
 * It uses the same behaviour as it was before PHP 7.1 without this constant. Available
 * as of PHP 7.1.0.
 * @var int
 */
const JSON_UNESCAPED_LINE_TERMINATORS = UNKNOWN;

/**
 * Don't escape `/`.
 * @var int
 */
const JSON_UNESCAPED_SLASHES = UNKNOWN;

/**
 * Encode multibyte Unicode characters literally (default is to escape as \uXXXX).
 * Control characters in the range U+0000 to U+001F are still escaped, as required by
 * JSON.
 * @var int
 */
const JSON_UNESCAPED_UNICODE = UNKNOWN;

/**
 * Exception thrown if `JSON_THROW_ON_ERROR` option is set for `json_encode` or `json_decode`.
 *     `code` contains the error type, for possible values see `json_last_error`.
 * @link https://www.php.net/manual/en/class.jsonexception.php
 */
class JsonException extends Exception {}

/**
 * Objects implementing JsonSerializable can customize their JSON representation when encoded with
 *     `json_encode`.
 * @link https://www.php.net/manual/en/class.jsonserializable.php
 */
interface JsonSerializable
{
    /**
     * Specify data which should be serialized to JSON
     * @return mixed Returns data which can be serialized by `json_encode`, which is a value of any
     *     type other than a `resource`.
     * @link https://www.php.net/manual/en/jsonserializable.jsonserialize.php
     */
    public function jsonSerialize(): mixed;
}

/**
 * Decode JSON. Set `$associative` to **true** to get arrays for JSON objects.
 * @param string $json The `json` `string` being decoded.
 * @param ?bool $associative When `true`, JSON objects will be returned as associative `array`s;
 *     when `false`, JSON objects will be returned as `object`s. When `null`, JSON objects will be
 *     returned as associative `array`s or `object`s depending on whether `JSON_OBJECT_AS_ARRAY` is
 *     set in the `flags`.
 * @param int $depth Maximum nesting depth of the structure being decoded. The value must be
 *     greater than `0`, and less than or equal to `2147483647`.
 * @param int $flags Bitmask of `JSON_BIGINT_AS_STRING`, `JSON_INVALID_UTF8_IGNORE`,
 *     `JSON_INVALID_UTF8_SUBSTITUTE`, `JSON_OBJECT_AS_ARRAY`, `JSON_THROW_ON_ERROR`. The behaviour of
 *     these constants is described on the JSON constants page.
 * @return mixed Returns the value encoded in `json` as an appropriate PHP type. Unquoted values
 *     `true`, `false` and `null` are returned as `true`, `false` and `null` respectively. `null` is
 *     returned if the `json` cannot be decoded or if the encoded data is deeper than the nesting
 *     limit.
 * @link https://www.php.net/manual/en/function.json-decode.php
 */
function json_decode(string $json, ?bool $associative = NULL, int $depth = 512, int $flags = 0): mixed {}

/**
 * Encode a value as JSON. Use `JSON_THROW_ON_ERROR` to report encoding errors as exceptions.
 * @param mixed $value The `value` being encoded. Can be any type except a `resource`.
 * @param int $depth Set the maximum depth. Must be greater than zero.
 * @return string|false Returns a JSON encoded `string` on success Returns false on failure..
 * @link https://www.php.net/manual/en/function.json-encode.php
 */
function json_encode(mixed $value, int $flags = 0, int $depth = 512): string|false {}

/**
 * Returns the last error occurred
 * @return int Returns an integer, the value can be one of the following constants:
 * @link https://www.php.net/manual/en/function.json-last-error.php
 */
function json_last_error(): int {}

/**
 * Returns the error string of the last json_validate(), json_encode() or json_decode() call
 * @return string Returns the error message on success, or `"No error"` if no error has occurred.
 * @link https://www.php.net/manual/en/function.json-last-error-msg.php
 */
function json_last_error_msg(): string {}

/**
 * Checks if a string contains valid JSON
 * @param string $json The string to validate.
 * @param int $depth Maximum nesting depth of the structure being decoded. The value must be
 *     greater than `0`, and less than or equal to `2147483647`.
 * @param int $flags Currently only `JSON_INVALID_UTF8_IGNORE` is accepted.
 * @return bool Returns `true` if the given string is syntactically valid JSON, otherwise returns
 *     `false`.
 * @link https://www.php.net/manual/en/function.json-validate.php
 */
function json_validate(string $json, int $depth = 512, int $flags = 0): bool {}
