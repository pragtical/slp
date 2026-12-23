<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

namespace {
/**
 * This filter delegates the filtering to a user defined function. The `callable` is
 * passed via the `options` parameter as the value associated to the `'options'` key.
 * @var int
 */
const FILTER_CALLBACK = UNKNOWN;

/**
 * `FILTER_UNSAFE_RAW`.
 * @var int
 */
const FILTER_DEFAULT = UNKNOWN;

/**
 * Accept dot (`.`) character, which usually represents the separator between the
 * integer and fractional parts.
 * @var int
 */
const FILTER_FLAG_ALLOW_FRACTION = UNKNOWN;

/**
 * Allow integers in hexadecimal notation (`0x[0-9a-fA-F]+`).
 * @var int
 */
const FILTER_FLAG_ALLOW_HEX = UNKNOWN;

/**
 * Allow integers in octal notation (`0[0-7]+`).
 * @var int
 */
const FILTER_FLAG_ALLOW_OCTAL = UNKNOWN;

/**
 * Accept numbers in scientific notation by allowing the `e` and `E` characters.
 * @var int
 */
const FILTER_FLAG_ALLOW_SCIENTIFIC = UNKNOWN;

/**
 * Accept commas (`,`), which usually represent the thousand separator.
 * @var int
 */
const FILTER_FLAG_ALLOW_THOUSAND = UNKNOWN;

/**
 * Accepts Unicode characters in the local part. Available as of PHP 7.1.0.
 * @var int
 */
const FILTER_FLAG_EMAIL_UNICODE = UNKNOWN;

/**
 * If sanitizing a string results in an empty string, convert the value to `null`
 * @var int
 */
const FILTER_FLAG_EMPTY_STRING_NULL = UNKNOWN;

/**
 * Encode `&`.
 * @var int
 */
const FILTER_FLAG_ENCODE_AMP = UNKNOWN;

/**
 * Encode characters with ASCII value greater than 127.
 * @var int
 */
const FILTER_FLAG_ENCODE_HIGH = UNKNOWN;

/**
 * Encode characters with ASCII value less than 32.
 * @var int
 */
const FILTER_FLAG_ENCODE_LOW = UNKNOWN;

/**
 * Only allow global addresses. These can be found in RFC 6890 where the `Global`
 * attribute is `True`. Available as of PHP 8.2.0.
 * @var int
 */
const FILTER_FLAG_GLOBAL_RANGE = UNKNOWN;

/**
 * Require hostnames to start with an alphanumeric character and contain only
 * alphanumerics or hyphens.
 * @var int
 */
const FILTER_FLAG_HOSTNAME = UNKNOWN;

/**
 * Allow IPv4 address.
 * @var int
 */
const FILTER_FLAG_IPV4 = UNKNOWN;

/**
 * Allow IPv6 address.
 * @var int
 */
const FILTER_FLAG_IPV6 = UNKNOWN;

/**
 * No flags.
 * @var int
 */
const FILTER_FLAG_NONE = UNKNOWN;

/**
 * Single and double quotes (`'` and `"`) will not be encoded.
 * @var int
 */
const FILTER_FLAG_NO_ENCODE_QUOTES = UNKNOWN;

/**
 * Deny private addresses.
 * @var int
 */
const FILTER_FLAG_NO_PRIV_RANGE = UNKNOWN;

/**
 * Deny reserved addresses.
 * @var int
 */
const FILTER_FLAG_NO_RES_RANGE = UNKNOWN;

/**
 * Requires the URL to contain a path part.
 * @var int
 */
const FILTER_FLAG_PATH_REQUIRED = UNKNOWN;

/**
 * Requires the URL to contain a query part.
 * @var int
 */
const FILTER_FLAG_QUERY_REQUIRED = UNKNOWN;

/**
 * Strips backtick (```) characters.
 * @var int
 */
const FILTER_FLAG_STRIP_BACKTICK = UNKNOWN;

/**
 * Strip characters with ASCII value greater than 127.
 * @var int
 */
const FILTER_FLAG_STRIP_HIGH = UNKNOWN;

/**
 * Strip characters with ASCII value less than 32.
 * @var int
 */
const FILTER_FLAG_STRIP_LOW = UNKNOWN;

/**
 * This flag wraps scalar inputs into a one element `array` for filters which operate
 * on arrays.
 * @var int
 */
const FILTER_FORCE_ARRAY = UNKNOWN;

/**
 * Use `null` instead of `false` on failure.
 * @var int
 */
const FILTER_NULL_ON_FAILURE = UNKNOWN;

/**
 * Flag used to require the input of the filter to be an `array`.
 * @var int
 */
const FILTER_REQUIRE_ARRAY = UNKNOWN;

/**
 * Flag used to require the input of the filter to be a scalar.
 * @var int
 */
const FILTER_REQUIRE_SCALAR = UNKNOWN;

/**
 * Apply `addslashes` to the input. Available as of PHP 7.3.0.
 * @var int
 */
const FILTER_SANITIZE_ADD_SLASHES = UNKNOWN;

/**
 * Sanitize the string by removing all characters except latin letters (`[a-zA-Z]`),
 * digits (`[0-9]`), and the special characters `!#$%&'*+-=?^_`{|}~@.[]`.
 * @var int
 */
const FILTER_SANITIZE_EMAIL = UNKNOWN;

/**
 * This filter URL-encodes a string.
 * @var int
 */
const FILTER_SANITIZE_ENCODED = UNKNOWN;

/**
 * This filter is equivalent to calling `htmlspecialchars` with `ENT_QUOTES` set.
 * @var int
 */
const FILTER_SANITIZE_FULL_SPECIAL_CHARS = UNKNOWN;

/**
 * Sanitize the string by removing all characters except digits (`[0-9]`), plus sign
 * (`+`), and minus sign (`-`).
 * @var int
 */
const FILTER_SANITIZE_NUMBER_FLOAT = UNKNOWN;

/**
 * Sanitize the string by removing all characters except digits (`[0-9]`), plus sign
 * (`+`), and minus sign (`-`).
 * @var int
 */
const FILTER_SANITIZE_NUMBER_INT = UNKNOWN;

/**
 * This filter HTML-encodes `'` `"` `<` `>` `&` and characters with an ASCII value less
 * than 32. Unlike the `FILTER_SANITIZE_FULL_SPECIAL_CHARS` filter, the
 * `FILTER_SANITIZE_SPECIAL_CHARS` filter ignores the `FILTER_FLAG_NO_ENCODE_QUOTES`
 * flag.
 * @var int
 */
const FILTER_SANITIZE_SPECIAL_CHARS = UNKNOWN;

/**
 * This filter strips tags and HTML-encodes double and single quotes.
 * @var int
 */
const FILTER_SANITIZE_STRING = UNKNOWN;

/**
 * `FILTER_SANITIZE_STRING`.
 * @var int
 */
const FILTER_SANITIZE_STRIPPED = UNKNOWN;

/**
 * Sanitize the string by removing all characters except latin letters (`[a-zA-Z]`),
 * digits (`[0-9]`), and the special characters `$-_.+!*'(),{}|\\^~[]`<>#%";/?:@&=`.
 * @var int
 */
const FILTER_SANITIZE_URL = UNKNOWN;

/**
 * Throws a Filter\FilterFailedException when a validation filter fails, instead of
 * returning `false`.
 * @var int
 */
const FILTER_THROW_ON_FAILURE = UNKNOWN;

/**
 * This filter does nothing.
 * @var int
 */
const FILTER_UNSAFE_RAW = UNKNOWN;

/**
 * The filter compares the string representation of the value case-insensitively after
 * trimming leading and trailing whitespace.
 * @var int
 */
const FILTER_VALIDATE_BOOL = UNKNOWN;

/**
 * `FILTER_VALIDATE_BOOL`. The alias was available prior to the introduction of its
 * canonical name in PHP 8.0.0.
 * @var int
 */
const FILTER_VALIDATE_BOOLEAN = UNKNOWN;

/**
 * Validates whether the domain name is valid according to RFC 952, RFC 1034, RFC 1035,
 * RFC 1123, RFC 2732, and RFC 2181.
 * @var int
 */
const FILTER_VALIDATE_DOMAIN = UNKNOWN;

/**
 * Validates whether the value is a "valid" e-mail address.
 * @var int
 */
const FILTER_VALIDATE_EMAIL = UNKNOWN;

/**
 * Validates whether the value is a float, on success it is converted to type `float`.
 * @var int
 */
const FILTER_VALIDATE_FLOAT = UNKNOWN;

/**
 * Validates whether the value is an integer, on success it is converted to type `int`.
 * @var int
 */
const FILTER_VALIDATE_INT = UNKNOWN;

/**
 * Validates value as IP address.
 * @var int
 */
const FILTER_VALIDATE_IP = UNKNOWN;

/**
 * Validates whether the value is a MAC address.
 * @var int
 */
const FILTER_VALIDATE_MAC = UNKNOWN;

/**
 * Validates value against the regular expression provided by the `regexp` option.
 * @var int
 */
const FILTER_VALIDATE_REGEXP = UNKNOWN;

/**
 * Validates whether the URL is valid according to RFC 2396.
 * @var int
 */
const FILTER_VALIDATE_URL = UNKNOWN;

/**
 * COOKIE variables.
 * @var int
 */
const INPUT_COOKIE = UNKNOWN;

/**
 * ENV variables.
 * @var int
 */
const INPUT_ENV = UNKNOWN;

/**
 * GET variables.
 * @var int
 */
const INPUT_GET = UNKNOWN;

/**
 * POST variables.
 * @var int
 */
const INPUT_POST = UNKNOWN;

/**
 * SERVER variables.
 * @var int
 */
const INPUT_SERVER = UNKNOWN;

/**
 * Checks if a variable of the specified type exists
 * @param int $input_type One of `INPUT_GET`, `INPUT_POST`, `INPUT_COOKIE`, `INPUT_SERVER`, or
 *     `INPUT_ENV`.
 * @param string $var_name Name of a variable to check.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.filter-has-var.php
 */
function filter_has_var(int $input_type, string $var_name): bool {}

/**
 * Returns the filter ID belonging to a named filter
 * @param string $name Name of a filter to get.
 * @return int|false ID of a filter on success or `false` if filter doesn't exist.
 * @link https://www.php.net/manual/en/function.filter-id.php
 */
function filter_id(string $name): int|false {}

/**
 * Gets a specific external variable by name and optionally filters it
 * @param int $type One of the `INPUT_*` constants.
 * @param string $var_name Name of a variable to filter inside the corresponding `type`
 *     superglobal.
 * @return mixed Value of the requested variable on success, `false` if the filter fails, or
 *     `null` if the `var_name` variable is not set. If the flag `FILTER_NULL_ON_FAILURE` is used, it
 *     returns `false` if the variable is not set and `null` if the filter fails.
 * @link https://www.php.net/manual/en/function.filter-input.php
 */
function filter_input(int $type, string $var_name, int $filter = FILTER_DEFAULT, array|int $options = 0): mixed {}

/**
 * Gets external variables and optionally filters them
 * @param int $type One of the `INPUT_*` constants.
 * @return array|false|null On success, an `array` containing the values of the requested
 *     variables.
 * @link https://www.php.net/manual/en/function.filter-input-array.php
 */
function filter_input_array(int $type, array|int $options = FILTER_DEFAULT, bool $add_empty = true): array|false|null {}

/**
 * Returns a list of all supported filters
 * @return array Returns an array of names of all supported filters, empty array if there are no
 *     such filters. Indexes of this array are not filter IDs, they can be obtained with `filter_id`
 *     from a name instead.
 * @link https://www.php.net/manual/en/function.filter-list.php
 */
function filter_list(): array {}

/**
 * Filters a variable with a specified filter
 * @param mixed $value Value to filter.
 * @param int $filter The filter to apply. Can be a validation filter by using one of the
 *     `FILTER_VALIDATE_*` constants, a sanitization filter by using one of the `FILTER_SANITIZE_*` or
 *     `FILTER_UNSAFE_RAW`, or a custom filter by using `FILTER_CALLBACK`.
 * @param array|int $options Either an associative `array` of options, or a bitmask of filter flag
 *     constants `FILTER_FLAG_*`.
 * @return mixed On success returns the filtered data. On failure `false` is returned, unless the
 *     `FILTER_NULL_ON_FAILURE` flag is used, in which case `null` is returned.
 * @link https://www.php.net/manual/en/function.filter-var.php
 */
function filter_var(mixed $value, int $filter = FILTER_DEFAULT, array|int $options = 0): mixed {}

/**
 * Gets multiple variables and optionally filters them
 * @param array $array An associative `array` containing the data to filter.
 * @param array|int $options Either an associative `array` of options, or the filter to apply to
 *     each entry, which can either be a validation filter by using one of the `FILTER_VALIDATE_*`
 *     constants, or a sanitization filter by using one of the `FILTER_SANITIZE_*` constants.
 * @param bool $add_empty Add missing keys as `null` to the return value.
 * @return array|false|null On success, an `array` containing the values of the requested
 *     variables.
 * @link https://www.php.net/manual/en/function.filter-var-array.php
 */
function filter_var_array(array $array, array|int $options = FILTER_DEFAULT, bool $add_empty = true): array|false|null {}
}

/**
 * Exceptions reported by the filter extension. Catch `Filter\FilterFailedException` to
 * distinguish failed validation.
 */
namespace Filter {
/**
 * Signals filter exception during filter processing. Catch the exception to handle
 * invalid input separately.
 * @link https://www.php.net/manual/en/class.filter-filterexception.php
 */
class FilterException extends \Exception {}

/**
 * Signals filter failed exception during filter processing. Catch the exception to
 * handle invalid input separately.
 * @link https://www.php.net/manual/en/class.filter-filterfailedexception.php
 */
class FilterFailedException extends \Filter\FilterException {}
}
