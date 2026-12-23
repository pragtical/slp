<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * Abbreviated name of first day of the week.
 * @var int
 */
const ABDAY_1 = UNKNOWN;

/**
 * Abbreviated name of second day of the week.
 * @var int
 */
const ABDAY_2 = UNKNOWN;

/**
 * Abbreviated name of third day of the week.
 * @var int
 */
const ABDAY_3 = UNKNOWN;

/**
 * Abbreviated name of fourth day of the week.
 * @var int
 */
const ABDAY_4 = UNKNOWN;

/**
 * Abbreviated name of fifth day of the week.
 * @var int
 */
const ABDAY_5 = UNKNOWN;

/**
 * Abbreviated name of sixth day of the week.
 * @var int
 */
const ABDAY_6 = UNKNOWN;

/**
 * Abbreviated name of seventh day of the week.
 * @var int
 */
const ABDAY_7 = UNKNOWN;

/**
 * Abbreviated name of the first month of the year.
 * @var int
 */
const ABMON_1 = UNKNOWN;

/**
 * Abbreviated name of the tenth month of the year.
 * @var int
 */
const ABMON_10 = UNKNOWN;

/**
 * Abbreviated name of the eleventh month of the year.
 * @var int
 */
const ABMON_11 = UNKNOWN;

/**
 * Abbreviated name of the twelfth month of the year.
 * @var int
 */
const ABMON_12 = UNKNOWN;

/**
 * Abbreviated name of the second month of the year.
 * @var int
 */
const ABMON_2 = UNKNOWN;

/**
 * Abbreviated name of the third month of the year.
 * @var int
 */
const ABMON_3 = UNKNOWN;

/**
 * Abbreviated name of the fourth month of the year.
 * @var int
 */
const ABMON_4 = UNKNOWN;

/**
 * Abbreviated name of the fifth month of the year.
 * @var int
 */
const ABMON_5 = UNKNOWN;

/**
 * Abbreviated name of the sixth month of the year.
 * @var int
 */
const ABMON_6 = UNKNOWN;

/**
 * Abbreviated name of the seventh month of the year.
 * @var int
 */
const ABMON_7 = UNKNOWN;

/**
 * Abbreviated name of the eighth month of the year.
 * @var int
 */
const ABMON_8 = UNKNOWN;

/**
 * Abbreviated name of the ninth month of the year.
 * @var int
 */
const ABMON_9 = UNKNOWN;

/**
 * Alternative symbols for digits.
 * @var int
 */
const ALT_DIGITS = UNKNOWN;

/**
 * String for Ante meridian.
 * @var int
 */
const AM_STR = UNKNOWN;

/**
 * `ARRAY_FILTER_USE_BOTH` is used with `array_filter` to pass both value and key to
 * the given callback function.
 * @var int
 */
const ARRAY_FILTER_USE_BOTH = UNKNOWN;

/**
 * `ARRAY_FILTER_USE_KEY` is used with `array_filter` to pass each key as the first
 * argument to the given callback function.
 * @var int
 */
const ARRAY_FILTER_USE_KEY = UNKNOWN;

/**
 * Enable `assert` evaluation.
 * @var int
 */
const ASSERT_ACTIVE = UNKNOWN;

/**
 * Terminate execution on failed assertions.
 * @var int
 */
const ASSERT_BAIL = UNKNOWN;

/**
 * Callback to call on failed assertions.
 * @var int
 */
const ASSERT_CALLBACK = UNKNOWN;

/**
 * Throws an `AssertionError` for each failed assertion
 * @var int
 */
const ASSERT_EXCEPTION = UNKNOWN;

/**
 * Issues a PHP warning for each failed assertion
 * @var int
 */
const ASSERT_WARNING = UNKNOWN;

/**
 * `AssertionError` is thrown when an assertion made via `assert` fails.
 * @link https://www.php.net/manual/en/class.assertionerror.php
 */
class AssertionError extends Error {}

/**
 * `CASE_LOWER` is used with `array_change_key_case` and is used to convert array keys
 * to lower case. This is also the default case for `array_change_key_case`. As of PHP
 * 8.2.0, only ASCII characters will be converted.
 * @var int
 */
const CASE_LOWER = UNKNOWN;

/**
 * `CASE_UPPER` is used with `array_change_key_case` and is used to convert array keys
 * to upper case. As of PHP 8.2.0, only ASCII characters will be converted.
 * @var int
 */
const CASE_UPPER = UNKNOWN;

/**
 * Maximum value of a C `char` on the target platform. Locale functions can use this
 * as an unavailable-value sentinel.
 * @var int
 */
const CHAR_MAX = UNKNOWN;

/**
 * Return a string with the name of the character encoding.
 * @var int
 */
const CODESET = UNKNOWN;

/**
 * Flag returned by `connection_status()` for aborted connection state.
 * @var int
 */
const CONNECTION_ABORTED = UNKNOWN;

/**
 * Flag returned by `connection_status()` for normal connection state.
 * @var int
 */
const CONNECTION_NORMAL = UNKNOWN;

/**
 * Flag returned by `connection_status()` for timeout connection state.
 * @var int
 */
const CONNECTION_TIMEOUT = UNKNOWN;

/**
 * Count only the entries at the top level of the array.
 * @var int
 */
const COUNT_NORMAL = UNKNOWN;

/**
 * Include the entries of nested arrays in `count()`. Self-references can produce a
 * warning.
 * @var int
 */
const COUNT_RECURSIVE = UNKNOWN;

/**
 * All the credits, equivalent to using: `CREDITS_DOCS | CREDITS_GENERAL |
 * CREDITS_GROUP | CREDITS_MODULES | CREDITS_QA | CREDITS_FULLPAGE`. It generates a
 * complete stand-alone HTML page with the appropriate tags. This is the default value.
 * @var int
 */
const CREDITS_ALL = UNKNOWN;

/**
 * The credits for the documentation team.
 * @var int
 */
const CREDITS_DOCS = UNKNOWN;

/**
 * Usually used in combination with the other flags. Indicates that a complete
 * stand-alone HTML page needs to be printed including the information indicated by the
 * other flags.
 * @var int
 */
const CREDITS_FULLPAGE = UNKNOWN;

/**
 * General credits: Language design and concept, PHP authors and SAPI module.
 * @var int
 */
const CREDITS_GENERAL = UNKNOWN;

/**
 * A list of the core developers
 * @var int
 */
const CREDITS_GROUP = UNKNOWN;

/**
 * A list of the extension modules for PHP, and their authors.
 * @var int
 */
const CREDITS_MODULES = UNKNOWN;

/**
 * The credits for the quality assurance team.
 * @var int
 */
const CREDITS_QA = UNKNOWN;

/**
 * A list of the server API modules for PHP, and their authors.
 * @var int
 */
const CREDITS_SAPI = UNKNOWN;

/**
 * Same value as `CURRENCY_SYMBOL`.
 * @var int
 */
const CRNCYSTR = UNKNOWN;

/**
 * Indicates whether Blowfish hashes are supported in `crypt`. Always `1`.
 * @var int
 */
const CRYPT_BLOWFISH = UNKNOWN;

/**
 * Indicates whether extended DES-based hashes are supported in `crypt`. Always `1`.
 * @var int
 */
const CRYPT_EXT_DES = UNKNOWN;

/**
 * Indicates whether MD5 hashes are supported in `crypt`. Always `1`.
 * @var int
 */
const CRYPT_MD5 = UNKNOWN;

/**
 * Maximum salt length supported by the available `crypt()` implementation.
 * @var int
 */
const CRYPT_SALT_LENGTH = UNKNOWN;

/**
 * Indicates whether SHA-256 hashes are supported in `crypt`. Always `1`.
 * @var int
 */
const CRYPT_SHA256 = UNKNOWN;

/**
 * Indicates whether SHA-512 hashes are supported in `crypt`. Always `1`.
 * @var int
 */
const CRYPT_SHA512 = UNKNOWN;

/**
 * Indicates whether standard DES-based hashes are supported in `crypt`. Always `1`.
 * @var int
 */
const CRYPT_STD_DES = UNKNOWN;

/**
 * Local currency symbol.
 * @var int
 */
const CURRENCY_SYMBOL = UNKNOWN;

/**
 * Name of the first day of the week.
 * @var int
 */
const DAY_1 = UNKNOWN;

/**
 * Name of the second day of the week.
 * @var int
 */
const DAY_2 = UNKNOWN;

/**
 * Name of the third day of the week.
 * @var int
 */
const DAY_3 = UNKNOWN;

/**
 * Name of the fourth day of the week.
 * @var int
 */
const DAY_4 = UNKNOWN;

/**
 * Name of the fifth day of the week.
 * @var int
 */
const DAY_5 = UNKNOWN;

/**
 * Name of the sixth day of the week.
 * @var int
 */
const DAY_6 = UNKNOWN;

/**
 * Name of the seventh day of the week.
 * @var int
 */
const DAY_7 = UNKNOWN;

/**
 * Decimal point character.
 * @var int
 */
const DECIMAL_POINT = UNKNOWN;

/**
 * Native separator between path components. Use `PATH_SEPARATOR` for lists of search
 * paths.
 * @var string
 */
const DIRECTORY_SEPARATOR = UNKNOWN;

/**
 * IPv4 Address Resource.
 * @var int
 */
const DNS_A = UNKNOWN;

/**
 * Defined as part of early IPv6, but downgraded to historic by RFC 6563.
 * @var int
 */
const DNS_A6 = UNKNOWN;

/**
 * IPv6 Address Resource.
 * @var int
 */
const DNS_AAAA = UNKNOWN;

/**
 * Iteratively query the name server for each available record type.
 * @var int
 */
const DNS_ALL = UNKNOWN;

/**
 * Any Resource Record. On most systems this returns all resource records, however due
 * to eccentricities in the performance of `libresolv` between platforms this is not
 * guaranteed.
 * @var int
 */
const DNS_ANY = UNKNOWN;

/**
 * Certification Authority Authorization Resource. Available as of PHP 7.0.16 and
 * 7.1.2.
 * @var int
 */
const DNS_CAA = UNKNOWN;

/**
 * Alias (Canonical Name) Resource.
 * @var int
 */
const DNS_CNAME = UNKNOWN;

/**
 * Host Info Resource. For more explanations and meanings of these values, visit IANA's
 * page on Operating System Names.
 * @var int
 */
const DNS_HINFO = UNKNOWN;

/**
 * Mail Exchanger Resource.
 * @var int
 */
const DNS_MX = UNKNOWN;

/**
 * Naming Authority Pointer.
 * @var int
 */
const DNS_NAPTR = UNKNOWN;

/**
 * Authoritative Name Server Resource.
 * @var int
 */
const DNS_NS = UNKNOWN;

/**
 * Pointer Resource.
 * @var int
 */
const DNS_PTR = UNKNOWN;

/**
 * Start of Authority Resource.
 * @var int
 */
const DNS_SOA = UNKNOWN;

/**
 * Service locator.
 * @var int
 */
const DNS_SRV = UNKNOWN;

/**
 * Text Resource.
 * @var int
 */
const DNS_TXT = UNKNOWN;

/**
 * String that can be used as the format string for `strftime` to represent date.
 * @var int
 */
const D_FMT = UNKNOWN;

/**
 * String that can be used as the format string for `strftime` to represent time and
 * date.
 * @var int
 */
const D_T_FMT = UNKNOWN;

/**
 * Instances of `Directory` are created by calling the `dir` function, not by the new operator.
 * @link https://www.php.net/manual/en/class.directory.php
 */
class Directory
{
    /**
     * Can be used with other directory functions such as `readdir`, `rewinddir`
     * and `closedir`.
     * @var mixed
     */
    public $handle;

    /**
     * The directory that was opened.
     * @var string
     */
    public $path;

    /**
     * Close directory handle
     * @link https://www.php.net/manual/en/directory.close.php
     */
    public function close(): void {}

    /**
     * Read entry from directory handle
     * @link https://www.php.net/manual/en/directory.read.php
     */
    public function read(): string|false {}

    /**
     * Rewind directory handle
     * @link https://www.php.net/manual/en/directory.rewind.php
     */
    public function rewind(): void {}
}

/**
 * Convert double quotes while leaving single quotes unchanged when escaping HTML.
 * @var int
 */
const ENT_COMPAT = UNKNOWN;

/**
 * Replace code points disallowed by the selected document type with the Unicode
 * replacement character.
 * @var int
 */
const ENT_DISALLOWED = UNKNOWN;

/**
 * Select the HTML401 document rules for character entities in `htmlentities()` and
 * related functions.
 * @var int
 */
const ENT_HTML401 = UNKNOWN;

/**
 * Select the HTML5 document rules for character entities in `htmlentities()` and
 * related functions.
 * @var int
 */
const ENT_HTML5 = UNKNOWN;

/**
 * Silently drop invalid sequences while encoding. Prefer `ENT_SUBSTITUTE` to retain
 * a visible marker.
 * @var int
 */
const ENT_IGNORE = UNKNOWN;

/**
 * Leave both single and double quotes unchanged when escaping HTML.
 * @var int
 */
const ENT_NOQUOTES = UNKNOWN;

/**
 * Encode both single and double quotes when escaping HTML.
 * @var int
 */
const ENT_QUOTES = UNKNOWN;

/**
 * Replace invalid code unit sequences with the Unicode replacement character when
 * escaping.
 * @var int
 */
const ENT_SUBSTITUTE = UNKNOWN;

/**
 * Select the XHTML document rules for character entities in `htmlentities()` and
 * related functions.
 * @var int
 */
const ENT_XHTML = UNKNOWN;

/**
 * Select the XML1 document rules for character entities in `htmlentities()` and
 * related functions.
 * @var int
 */
const ENT_XML1 = UNKNOWN;

/**
 * Alternate era.
 * @var int
 */
const ERA = UNKNOWN;

/**
 * Date in alternate era format (string can be used in `strftime`).
 * @var int
 */
const ERA_D_FMT = UNKNOWN;

/**
 * Date and time in alternate era format (string can be used in `strftime`).
 * @var int
 */
const ERA_D_T_FMT = UNKNOWN;

/**
 * Time in alternate era format (string can be used in `strftime`).
 * @var int
 */
const ERA_T_FMT = UNKNOWN;

/**
 * Year in alternate era format.
 * @var int
 */
const ERA_YEAR = UNKNOWN;

/**
 * Only overwrite the variable if it already exists in the current symbol table,
 * otherwise do nothing. This is useful for defining a list of valid variables and then
 * extracting only those variables you have defined out of `$_REQUEST`, for example.
 * @var int
 */
const EXTR_IF_EXISTS = UNKNOWN;

/**
 * If there is a collision, overwrite the existing variable.
 * @var int
 */
const EXTR_OVERWRITE = UNKNOWN;

/**
 * Prefix all variable names with `prefix`.
 * @var int
 */
const EXTR_PREFIX_ALL = UNKNOWN;

/**
 * Only create prefixed variable names if the non-prefixed version of the same variable
 * exists in the current symbol table.
 * @var int
 */
const EXTR_PREFIX_IF_EXISTS = UNKNOWN;

/**
 * Only prefix invalid/numeric variable names with `prefix`.
 * @var int
 */
const EXTR_PREFIX_INVALID = UNKNOWN;

/**
 * If there is a collision, prefix the variable name with `prefix`.
 * @var int
 */
const EXTR_PREFIX_SAME = UNKNOWN;

/**
 * Extracts variables as references. This effectively means that the values of the
 * imported variables are still referencing the values of the `array` parameter. You
 * can use this flag on its own or combine it with any other flag by OR'ing the
 * `flags`.
 * @var int
 */
const EXTR_REFS = UNKNOWN;

/**
 * If there is a collision, don't overwrite the existing variable.
 * @var int
 */
const EXTR_SKIP = UNKNOWN;

/**
 * Append content to existing file.
 * @var int
 */
const FILE_APPEND = UNKNOWN;

/**
 * Binary mode. This constant has no effect, and is deprecated as of PHP 8.1.0.
 * @var int
 */
const FILE_BINARY = UNKNOWN;

/**
 * Omit newline at the end of each array element.
 * @var int
 */
const FILE_IGNORE_NEW_LINES = UNKNOWN;

/**
 * Don't use the default context.
 * @var int
 */
const FILE_NO_DEFAULT_CONTEXT = UNKNOWN;

/**
 * Skip empty lines.
 * @var int
 */
const FILE_SKIP_EMPTY_LINES = UNKNOWN;

/**
 * Text mode. This constant has no effect, and is deprecated as of PHP 8.1.0.
 * @var int
 */
const FILE_TEXT = UNKNOWN;

/**
 * Search for the file in the include_path.
 * @var int
 */
const FILE_USE_INCLUDE_PATH = UNKNOWN;

/**
 * Caseless match. Part of the GNU extension.
 * @var int
 */
const FNM_CASEFOLD = UNKNOWN;

/**
 * Disable backslash escaping.
 * @var int
 */
const FNM_NOESCAPE = UNKNOWN;

/**
 * Slash in string only matches slash in the given pattern.
 * @var int
 */
const FNM_PATHNAME = UNKNOWN;

/**
 * Leading period in string must be exactly matched by period in the given pattern.
 * @var int
 */
const FNM_PERIOD = UNKNOWN;

/**
 * Local fractional digits.
 * @var int
 */
const FRAC_DIGITS = UNKNOWN;

/**
 * All `GLOB_*` flags combined. Equivalent to `0` | `GLOB_BRACE` | `GLOB_MARK` |
 * `GLOB_NOSORT` | `GLOB_NOCHECK` | `GLOB_NOESCAPE` | `GLOB_ERR` | `GLOB_ONLYDIR`
 * @var int
 */
const GLOB_AVAILABLE_FLAGS = UNKNOWN;

/**
 * Expands {a,b,c} to match 'a', 'b', or 'c'
 * @var int
 */
const GLOB_BRACE = UNKNOWN;

/**
 * Stop on read errors (like unreadable directories), by default errors are ignored.
 * @var int
 */
const GLOB_ERR = UNKNOWN;

/**
 * Adds a slash (a backslash on Windows) to each directory returned
 * @var int
 */
const GLOB_MARK = UNKNOWN;

/**
 * Return the search pattern if no files matching it were found
 * @var int
 */
const GLOB_NOCHECK = UNKNOWN;

/**
 * Backslashes do not quote metacharacters
 * @var int
 */
const GLOB_NOESCAPE = UNKNOWN;

/**
 * Return files as they appear in the directory (no sorting). When this flag is not
 * used, the pathnames are sorted alphabetically
 * @var int
 */
const GLOB_NOSORT = UNKNOWN;

/**
 * Return only directory entries which match the pattern
 * @var int
 */
const GLOB_ONLYDIR = UNKNOWN;

/**
 * Locale item for the digit grouping pattern. Query with `nl_langinfo()`.
 * @var int
 */
const GROUPING = UNKNOWN;

/**
 * Select HTML entities in the translation table returned by
 * `get_html_translation_table()`.
 * @var int
 */
const HTML_ENTITIES = UNKNOWN;

/**
 * Select HTML specialchars in the translation table returned by
 * `get_html_translation_table()`.
 * @var int
 */
const HTML_SPECIALCHARS = UNKNOWN;

/**
 * (Available as of PHP 8.1.0)
 * @var int
 */
const IMAGETYPE_AVIF = UNKNOWN;

/**
 * Image type identifier for BMP in the third element of `getimagesize()`. Use
 * `image_type_to_mime_type()` for the media type.
 * @var int
 */
const IMAGETYPE_BMP = UNKNOWN;

/**
 * The number of image type constants (including the "unknown" type) supported by the
 * `image_type_to_mime_type` and `image_type_to_extension` functions
 * @var int
 */
const IMAGETYPE_COUNT = UNKNOWN;

/**
 * Image type identifier for GIF in the third element of `getimagesize()`. Use
 * `image_type_to_mime_type()` for the media type.
 * @var int
 */
const IMAGETYPE_GIF = UNKNOWN;

/**
 * (Available as of PHP 8.5.0)
 * @var int
 */
const IMAGETYPE_HEIF = UNKNOWN;

/**
 * Image type identifier for ICO in the third element of `getimagesize()`. Use
 * `image_type_to_mime_type()` for the media type.
 * @var int
 */
const IMAGETYPE_ICO = UNKNOWN;

/**
 * Image type identifier for IFF in the third element of `getimagesize()`. Use
 * `image_type_to_mime_type()` for the media type.
 * @var int
 */
const IMAGETYPE_IFF = UNKNOWN;

/**
 * Image type identifier for JB2 in the third element of `getimagesize()`. Use
 * `image_type_to_mime_type()` for the media type.
 * @var int
 */
const IMAGETYPE_JB2 = UNKNOWN;

/**
 * Image type identifier for JP2 in the third element of `getimagesize()`. Use
 * `image_type_to_mime_type()` for the media type.
 * @var int
 */
const IMAGETYPE_JP2 = UNKNOWN;

/**
 * Image type identifier for JPC in the third element of `getimagesize()`. Use
 * `image_type_to_mime_type()` for the media type.
 * @var int
 */
const IMAGETYPE_JPC = UNKNOWN;

/**
 * Image type identifier for JPEG in the third element of `getimagesize()`. Use
 * `image_type_to_mime_type()` for the media type.
 * @var int
 */
const IMAGETYPE_JPEG = UNKNOWN;

/**
 * Image type identifier for JPEG2000 in the third element of `getimagesize()`. Use
 * `image_type_to_mime_type()` for the media type.
 * @var int
 */
const IMAGETYPE_JPEG2000 = UNKNOWN;

/**
 * Image type identifier for JPX in the third element of `getimagesize()`. Use
 * `image_type_to_mime_type()` for the media type.
 * @var int
 */
const IMAGETYPE_JPX = UNKNOWN;

/**
 * Image type identifier for PNG in the third element of `getimagesize()`. Use
 * `image_type_to_mime_type()` for the media type.
 * @var int
 */
const IMAGETYPE_PNG = UNKNOWN;

/**
 * Image type identifier for PSD in the third element of `getimagesize()`. Use
 * `image_type_to_mime_type()` for the media type.
 * @var int
 */
const IMAGETYPE_PSD = UNKNOWN;

/**
 * (Available as of PHP 8.5.0, only if the libxml extension is loaded)
 * @var int
 */
const IMAGETYPE_SVG = UNKNOWN;

/**
 * Image type identifier for SWC in the third element of `getimagesize()`. Use
 * `image_type_to_mime_type()` for the media type.
 * @var int
 */
const IMAGETYPE_SWC = UNKNOWN;

/**
 * Image type identifier for SWF in the third element of `getimagesize()`. Use
 * `image_type_to_mime_type()` for the media type.
 * @var int
 */
const IMAGETYPE_SWF = UNKNOWN;

/**
 * Image type identifier for TIFF II in the third element of `getimagesize()`. Use
 * `image_type_to_mime_type()` for the media type.
 * @var int
 */
const IMAGETYPE_TIFF_II = UNKNOWN;

/**
 * Image type identifier for TIFF MM in the third element of `getimagesize()`. Use
 * `image_type_to_mime_type()` for the media type.
 * @var int
 */
const IMAGETYPE_TIFF_MM = UNKNOWN;

/**
 * Image type identifier for UNKNOWN in the third element of `getimagesize()`. Use
 * `image_type_to_mime_type()` for the media type.
 * @var int
 */
const IMAGETYPE_UNKNOWN = UNKNOWN;

/**
 * Image type identifier for WBMP in the third element of `getimagesize()`. Use
 * `image_type_to_mime_type()` for the media type.
 * @var int
 */
const IMAGETYPE_WBMP = UNKNOWN;

/**
 * (Available as of PHP 7.1.0)
 * @var int
 */
const IMAGETYPE_WEBP = UNKNOWN;

/**
 * Image type identifier for XBM in the third element of `getimagesize()`. Use
 * `image_type_to_mime_type()` for the media type.
 * @var int
 */
const IMAGETYPE_XBM = UNKNOWN;

/**
 * Infinity
 * @var float
 */
const INF = UNKNOWN;

/**
 * Shows all of the above. This is the default value.
 * @var int
 */
const INFO_ALL = UNKNOWN;

/**
 * Current Local and Master values for PHP directives. See also `ini_get`.
 * @var int
 */
const INFO_CONFIGURATION = UNKNOWN;

/**
 * PHP Credits. See also `phpcredits`.
 * @var int
 */
const INFO_CREDITS = UNKNOWN;

/**
 * Environment Variable information that's also available in `$_ENV`.
 * @var int
 */
const INFO_ENVIRONMENT = UNKNOWN;

/**
 * The configuration line, location, build date, Web Server, System and more.
 * @var int
 */
const INFO_GENERAL = UNKNOWN;

/**
 * PHP License information. See also the license faq.
 * @var int
 */
const INFO_LICENSE = UNKNOWN;

/**
 * Loaded modules and their respective settings.
 * @var int
 */
const INFO_MODULES = UNKNOWN;

/**
 * Shows all predefined variables from `EGPCS` (Environment, GET, POST, Cookie,
 * Server).
 * @var int
 */
const INFO_VARIABLES = UNKNOWN;

/**
 * Entry can be set anywhere
 * @var int
 */
const INI_ALL = UNKNOWN;

/**
 * Entry can be set in , , or
 * @var int
 */
const INI_PERDIR = UNKNOWN;

/**
 * Normal INI scanner mode.
 * @var int
 */
const INI_SCANNER_NORMAL = UNKNOWN;

/**
 * Raw INI scanner mode.
 * @var int
 */
const INI_SCANNER_RAW = UNKNOWN;

/**
 * Typed INI scanner mode.
 * @var int
 */
const INI_SCANNER_TYPED = UNKNOWN;

/**
 * Entry can be set in or
 * @var int
 */
const INI_SYSTEM = UNKNOWN;

/**
 * Entry can be set in user scripts (like with `ini_set`) or in the Windows registry.
 * Entry can be set in
 * @var int
 */
const INI_USER = UNKNOWN;

/**
 * International currency symbol.
 * @var int
 */
const INT_CURR_SYMBOL = UNKNOWN;

/**
 * International fractional digits.
 * @var int
 */
const INT_FRAC_DIGITS = UNKNOWN;

/**
 * Affects all functions that any of the other `LC_*` constants affect.
 * @var int
 */
const LC_ALL = UNKNOWN;

/**
 * String comparison affected by locale setting.
 * @var int
 */
const LC_COLLATE = UNKNOWN;

/**
 * Character classification and conversion affected by locale setting.
 * @var int
 */
const LC_CTYPE = UNKNOWN;

/**
 * System responses affected by locale setting. Available if PHP was compiled with
 * `libintl`.
 * @var int
 */
const LC_MESSAGES = UNKNOWN;

/**
 * Monetary formatting affected by locale setting.
 * @var int
 */
const LC_MONETARY = UNKNOWN;

/**
 * Decimal separator affected by locale setting.
 * @var int
 */
const LC_NUMERIC = UNKNOWN;

/**
 * Date and time formatting affected by locale setting.
 * @var int
 */
const LC_TIME = UNKNOWN;

/**
 * Request an exclusive writer lock with `flock()`. It waits for existing holders
 * unless `LOCK_NB` is set.
 * @var int
 */
const LOCK_EX = UNKNOWN;

/**
 * Combine with `LOCK_SH` or `LOCK_EX` to fail immediately if the lock would block.
 * @var int
 */
const LOCK_NB = UNKNOWN;

/**
 * Request a shared reader lock with `flock()`. Other shared holders may coexist.
 * @var int
 */
const LOCK_SH = UNKNOWN;

/**
 * Release a previously acquired `flock()` lock on the stream.
 * @var int
 */
const LOCK_UN = UNKNOWN;

/**
 * Alert, immediate action is required. For example, a corrupted system database.
 * @var int
 */
const LOG_ALERT = UNKNOWN;

/**
 * For security/authorization messages.
 * @var int
 */
const LOG_AUTH = UNKNOWN;

/**
 * For private security/authorization messages.
 * @var int
 */
const LOG_AUTHPRIV = UNKNOWN;

/**
 * If there is an error while sending data to the system logger, write directly to the
 * system console.
 * @var int
 */
const LOG_CONS = UNKNOWN;

/**
 * Critical, action is required. For example, a hard device errors.
 * @var int
 */
const LOG_CRIT = UNKNOWN;

/**
 * For clock daemon messages. For example cron or at.
 * @var int
 */
const LOG_CRON = UNKNOWN;

/**
 * For system daemon messages.
 * @var int
 */
const LOG_DAEMON = UNKNOWN;

/**
 * Debugging messages that contain information normally of use only when debugging a
 * program.
 * @var int
 */
const LOG_DEBUG = UNKNOWN;

/**
 * Emergency, the system is unusable. This corresponds to a panic condition. Usually
 * broadcast to all processes.
 * @var int
 */
const LOG_EMERG = UNKNOWN;

/**
 * Errors messages.
 * @var int
 */
const LOG_ERR = UNKNOWN;

/**
 * Informational messages.
 * @var int
 */
const LOG_INFO = UNKNOWN;

/**
 * For kernel messages.
 * @var int
 */
const LOG_KERN = UNKNOWN;

/**
 * Reserved for local use.
 * @var int
 */
const LOG_LOCAL0 = UNKNOWN;

/**
 * Reserved for local use.
 * @var int
 */
const LOG_LOCAL1 = UNKNOWN;

/**
 * Reserved for local use.
 * @var int
 */
const LOG_LOCAL2 = UNKNOWN;

/**
 * Reserved for local use.
 * @var int
 */
const LOG_LOCAL3 = UNKNOWN;

/**
 * Reserved for local use.
 * @var int
 */
const LOG_LOCAL4 = UNKNOWN;

/**
 * Reserved for local use.
 * @var int
 */
const LOG_LOCAL5 = UNKNOWN;

/**
 * Reserved for local use.
 * @var int
 */
const LOG_LOCAL6 = UNKNOWN;

/**
 * Reserved for local use.
 * @var int
 */
const LOG_LOCAL7 = UNKNOWN;

/**
 * For messages from the line printer subsystem.
 * @var int
 */
const LOG_LPR = UNKNOWN;

/**
 * For messages from the mail subsystem.
 * @var int
 */
const LOG_MAIL = UNKNOWN;

/**
 * Open the connection to the logger immediately.
 * @var int
 */
const LOG_NDELAY = UNKNOWN;

/**
 * For messages from the USENET news subsystem.
 * @var int
 */
const LOG_NEWS = UNKNOWN;

/**
 * Notice messages, corresponds to conditions that are not error conditions, but that
 * may require special handling.
 * @var int
 */
const LOG_NOTICE = UNKNOWN;

/**
 * Request that `openlog()` leave child process reaping to the application.
 * @var int
 */
const LOG_NOWAIT = UNKNOWN;

/**
 * Delay opening the connection until the first message is logged. This is the default
 * behaviour.
 * @var int
 */
const LOG_ODELAY = UNKNOWN;

/**
 * Additionally log messages to `STDERR`.
 * @var int
 */
const LOG_PERROR = UNKNOWN;

/**
 * Include the PID with each log message.
 * @var int
 */
const LOG_PID = UNKNOWN;

/**
 * For messages generated internally by syslogd.
 * @var int
 */
const LOG_SYSLOG = UNKNOWN;

/**
 * For generic user-level messages.
 * @var int
 */
const LOG_USER = UNKNOWN;

/**
 * For messages from the UUCP subsystem.
 * @var int
 */
const LOG_UUCP = UNKNOWN;

/**
 * Warning messages.
 * @var int
 */
const LOG_WARNING = UNKNOWN;

/**
 * Name of the first month of the year.
 * @var int
 */
const MON_1 = UNKNOWN;

/**
 * Name of the tenth month of the year.
 * @var int
 */
const MON_10 = UNKNOWN;

/**
 * Name of the eleventh month of the year.
 * @var int
 */
const MON_11 = UNKNOWN;

/**
 * Name of the twelfth month of the year.
 * @var int
 */
const MON_12 = UNKNOWN;

/**
 * Name of the second month of the year.
 * @var int
 */
const MON_2 = UNKNOWN;

/**
 * Name of the third month of the year.
 * @var int
 */
const MON_3 = UNKNOWN;

/**
 * Name of the fourth month of the year.
 * @var int
 */
const MON_4 = UNKNOWN;

/**
 * Name of the fifth month of the year.
 * @var int
 */
const MON_5 = UNKNOWN;

/**
 * Name of the sixth month of the year.
 * @var int
 */
const MON_6 = UNKNOWN;

/**
 * Name of the seventh month of the year.
 * @var int
 */
const MON_7 = UNKNOWN;

/**
 * Name of the eighth month of the year.
 * @var int
 */
const MON_8 = UNKNOWN;

/**
 * Name of the ninth month of the year.
 * @var int
 */
const MON_9 = UNKNOWN;

/**
 * Decimal point character.
 * @var int
 */
const MON_DECIMAL_POINT = UNKNOWN;

/**
 * Like `"grouping"` element.
 * @var int
 */
const MON_GROUPING = UNKNOWN;

/**
 * Thousands separator (groups of three digits).
 * @var int
 */
const MON_THOUSANDS_SEP = UNKNOWN;

/**
 * Approximation of `1/π` (`0.31830988618379067154`).
 * @var float
 */
const M_1_PI = UNKNOWN;

/**
 * Approximation of `2/π` (`0.63661977236758134308`).
 * @var float
 */
const M_2_PI = UNKNOWN;

/**
 * Approximation of `2/sqrt(π)` (`1.12837916709551257390`).
 * @var float
 */
const M_2_SQRTPI = UNKNOWN;

/**
 * Approximation of Euler's number `e` (`2.7182818284590452354`).
 * @var float
 */
const M_E = UNKNOWN;

/**
 * Approximation of Euler's constant γ (`0.57721566490153286061`).
 * @var float
 */
const M_EULER = UNKNOWN;

/**
 * Approximation of `ln(10)` (`2.30258509299404568402`).
 * @var float
 */
const M_LN10 = UNKNOWN;

/**
 * Approximation of `ln(2)` (`0.69314718055994530942`).
 * @var float
 */
const M_LN2 = UNKNOWN;

/**
 * Approximation of `ln(π)` (`1.14472988584940017414`).
 * @var float
 */
const M_LNPI = UNKNOWN;

/**
 * Approximation of `log10(e)` (`0.43429448190325182765`).
 * @var float
 */
const M_LOG10E = UNKNOWN;

/**
 * Approximation of `log2(e)` (`1.4426950408889634074`).
 * @var float
 */
const M_LOG2E = UNKNOWN;

/**
 * Approximation of the number π (pi). (`3.14159265358979323846`).
 * @var float
 */
const M_PI = UNKNOWN;

/**
 * Approximation of `π/2` (`1.57079632679489661923`).
 * @var float
 */
const M_PI_2 = UNKNOWN;

/**
 * Approximation of `π/4` (`0.78539816339744830962`).
 * @var float
 */
const M_PI_4 = UNKNOWN;

/**
 * Approximation of `1/sqrt(2)` (`0.70710678118654752440`).
 * @var float
 */
const M_SQRT1_2 = UNKNOWN;

/**
 * Approximation of `sqrt(2)` (`1.41421356237309504880`).
 * @var float
 */
const M_SQRT2 = UNKNOWN;

/**
 * Approximation of `sqrt(3)` (`1.73205080756887729352`).
 * @var float
 */
const M_SQRT3 = UNKNOWN;

/**
 * Approximation of `sqrt(π)` (`1.77245385090551602729`).
 * @var float
 */
const M_SQRTPI = UNKNOWN;

/**
 * Not A Number
 * @var float
 */
const NAN = UNKNOWN;

/**
 * Sign for negative values.
 * @var int
 */
const NEGATIVE_SIGN = UNKNOWN;

/**
 * Regex string for matching `"no"` input.
 * @var int
 */
const NOEXPR = UNKNOWN;

/**
 * Output string for `"no"`.
 * @var int
 */
const NOSTR = UNKNOWN;

/**
 * Returns 1 if `CURRENCY_SYMBOL` precedes a negative value.
 * @var int
 */
const N_CS_PRECEDES = UNKNOWN;

/**
 * Returns 1 if a space separates `CURRENCY_SYMBOL` from a negative value.
 * @var int
 */
const N_SEP_BY_SPACE = UNKNOWN;

/**
 * Locale item describing where the negative sign appears in monetary amounts.
 * @var int
 */
const N_SIGN_POSN = UNKNOWN;

/**
 * `PASSWORD_ARGON2I` is used to create new password hashes using the Argon2i
 * algorithm.
 * @var string
 */
const PASSWORD_ARGON2I = UNKNOWN;

/**
 * `PASSWORD_ARGON2ID` is used to create new password hashes using the Argon2id
 * algorithm. It supports the same options as `PASSWORD_ARGON2I`.
 * @var string
 */
const PASSWORD_ARGON2ID = UNKNOWN;

/**
 * Default amount of memory in kibibytes (KiB) that will be used to compute a hash.
 * @var int
 */
const PASSWORD_ARGON2_DEFAULT_MEMORY_COST = UNKNOWN;

/**
 * Default number of threads that Argon2lib will use. Not available with libsodium
 * implementation.
 * @var int
 */
const PASSWORD_ARGON2_DEFAULT_THREADS = UNKNOWN;

/**
 * Default number of iterations (passes) used to compute a hash.
 * @var int
 */
const PASSWORD_ARGON2_DEFAULT_TIME_COST = UNKNOWN;

/**
 * Identifies the library supplying Argon2 support in this PHP build.
 * @var string
 */
const PASSWORD_ARGON2_PROVIDER = UNKNOWN;

/**
 * `PASSWORD_BCRYPT` is used to create new password hashes using the `CRYPT_BLOWFISH`
 * algorithm.
 * @var string
 */
const PASSWORD_BCRYPT = UNKNOWN;

/**
 * Default algorithmic cost used by `password_hash` when hashing passwords with
 * `PASSWORD_BCRYPT`.
 * @var int
 */
const PASSWORD_BCRYPT_DEFAULT_COST = UNKNOWN;

/**
 * The default algorithm to use for hashing if no algorithm is provided. This may
 * change in newer PHP releases when newer, stronger hashing algorithms are supported.
 * @var string
 */
const PASSWORD_DEFAULT = UNKNOWN;

/**
 * All parts of the pathinfo returned as an associative array.
 * @var int
 */
const PATHINFO_ALL = UNKNOWN;

/**
 * The name of the directory or the name and extension of the file.
 * @var int
 */
const PATHINFO_BASENAME = UNKNOWN;

/**
 * The path of the directory or file.
 * @var int
 */
const PATHINFO_DIRNAME = UNKNOWN;

/**
 * The extension of the file.
 * @var int
 */
const PATHINFO_EXTENSION = UNKNOWN;

/**
 * The name of the file (without the extension) or directory.
 * @var int
 */
const PATHINFO_FILENAME = UNKNOWN;

/**
 * Semicolon on Windows, colon otherwise.
 * @var string
 */
const PATH_SEPARATOR = UNKNOWN;

/**
 * Encoding is performed per RFC 1738 and the `application/x-www-form-urlencoded` media
 * type, which implies that spaces are encoded as plus (`+`) signs.
 * @var int
 */
const PHP_QUERY_RFC1738 = UNKNOWN;

/**
 * Encoding is performed according to RFC 3986, and spaces will be percent encoded
 * (`%20`).
 * @var int
 */
const PHP_QUERY_RFC3986 = UNKNOWN;

/**
 * Rounding half toward zero.
 * @var int
 */
const PHP_ROUND_HALF_DOWN = UNKNOWN;

/**
 * Round halves to even numbers
 * @var int
 */
const PHP_ROUND_HALF_EVEN = UNKNOWN;

/**
 * Round halves to odd numbers
 * @var int
 */
const PHP_ROUND_HALF_ODD = UNKNOWN;

/**
 * Rounding half away from zero.
 * @var int
 */
const PHP_ROUND_HALF_UP = UNKNOWN;

/**
 * Outputs the fragment (string after the hashmark #) of the URL parsed.
 * @var int
 */
const PHP_URL_FRAGMENT = UNKNOWN;

/**
 * Outputs the hostname of the URL parsed.
 * @var int
 */
const PHP_URL_HOST = UNKNOWN;

/**
 * Outputs the password of the URL parsed.
 * @var int
 */
const PHP_URL_PASS = UNKNOWN;

/**
 * Outputs the path of the URL parsed.
 * @var int
 */
const PHP_URL_PATH = UNKNOWN;

/**
 * Outputs the port of the URL parsed.
 * @var int
 */
const PHP_URL_PORT = UNKNOWN;

/**
 * Outputs the query string of the URL parsed.
 * @var int
 */
const PHP_URL_QUERY = UNKNOWN;

/**
 * Select just the scheme from `parse_url()`, for example `https`.
 * @var int
 */
const PHP_URL_SCHEME = UNKNOWN;

/**
 * Outputs the user of the URL parsed.
 * @var int
 */
const PHP_URL_USER = UNKNOWN;

/**
 * String for Post meridian.
 * @var int
 */
const PM_STR = UNKNOWN;

/**
 * Sign for positive values.
 * @var int
 */
const POSITIVE_SIGN = UNKNOWN;

/**
 * Return value indicating that the userspace filter encountered an unrecoverable
 * error. (i.e. Invalid data received.)
 * @var int
 */
const PSFS_ERR_FATAL = UNKNOWN;

/**
 * Return value indicating that the userspace filter did not return buckets in `out`.
 * (i.e. No data available.)
 * @var int
 */
const PSFS_FEED_ME = UNKNOWN;

/**
 * Final flush prior to closing.
 * @var int
 */
const PSFS_FLAG_FLUSH_CLOSE = UNKNOWN;

/**
 * An incremental flush.
 * @var int
 */
const PSFS_FLAG_FLUSH_INC = UNKNOWN;

/**
 * Regular read/write.
 * @var int
 */
const PSFS_FLAG_NORMAL = UNKNOWN;

/**
 * Return value indicating that the userspace filter returned buckets in `out`.
 * @var int
 */
const PSFS_PASS_ON = UNKNOWN;

/**
 * Returns 1 if `CURRENCY_SYMBOL` precedes a positive value.
 * @var int
 */
const P_CS_PRECEDES = UNKNOWN;

/**
 * Returns 1 if a space separates `CURRENCY_SYMBOL` from a positive value.
 * @var int
 */
const P_SEP_BY_SPACE = UNKNOWN;

/**
 * Returns 0 if parentheses surround the quantity and `CURRENCY_SYMBOL`. Returns 1 if
 * the sign string precedes the quantity and `CURRENCY_SYMBOL`. Returns 2 if the sign
 * string follows the quantity and `CURRENCY_SYMBOL`. Returns 3 if the sign string
 * immediately precedes the `CURRENCY_SYMBOL`.
 * @var int
 */
const P_SIGN_POSN = UNKNOWN;

/**
 * Same value as `DECIMAL_POINT`.
 * @var int
 */
const RADIXCHAR = UNKNOWN;

/**
 * Controls the direction and tie-breaking rule for rounding. Supply the case as the
 * mode argument of `round()`.
 * @link https://www.php.net/manual/en/enum.roundingmode.php
 */
class RoundingMode
{
    /**
     * Name of this enum case as written in its declaration. This can differ from the
     * backing value.
     * @var string
     */
    public $name;

    /**
     * Round away from zero. Pass this mode to `round()` to control how the last digit is
     * chosen.
     * @var RoundingMode
     */
    public const AwayFromZero = UNKNOWN;

    /**
     * Round ties away from zero. Pass this mode to `round()` to control how the last
     * digit is chosen.
     * @var RoundingMode
     */
    public const HalfAwayFromZero = UNKNOWN;

    /**
     * Round ties to the nearest even integer. Pass this mode to `round()` to control how
     * the last digit is chosen.
     * @var RoundingMode
     */
    public const HalfEven = UNKNOWN;

    /**
     * Round ties to the nearest odd integer. Pass this mode to `round()` to control how
     * the last digit is chosen.
     * @var RoundingMode
     */
    public const HalfOdd = UNKNOWN;

    /**
     * Round ties toward zero. Pass this mode to `round()` to control how the last digit
     * is chosen.
     * @var RoundingMode
     */
    public const HalfTowardsZero = UNKNOWN;

    /**
     * Round toward negative infinity. Pass this mode to `round()` to control how the
     * last digit is chosen.
     * @var RoundingMode
     */
    public const NegativeInfinity = UNKNOWN;

    /**
     * Round toward positive infinity. Pass this mode to `round()` to control how the
     * last digit is chosen.
     * @var RoundingMode
     */
    public const PositiveInfinity = UNKNOWN;

    /**
     * Round toward zero. Pass this mode to `round()` to control how the last digit is
     * chosen.
     * @var RoundingMode
     */
    public const TowardsZero = UNKNOWN;

    /**
     * Return the enum cases in declaration order.
     */
    public static function cases(): array {}
}

/**
 * Sort names in ascending order. Pass as the second argument to `scandir()`.
 * @var int
 */
const SCANDIR_SORT_ASCENDING = UNKNOWN;

/**
 * Sort names in descending order. Pass as the second argument to `scandir()`.
 * @var int
 */
const SCANDIR_SORT_DESCENDING = UNKNOWN;

/**
 * Keep the directory iteration order. Pass as the second argument to `scandir()`.
 * @var int
 */
const SCANDIR_SORT_NONE = UNKNOWN;

/**
 * Interpret the `fseek()` offset relative to the current stream position.
 * @var int
 */
const SEEK_CUR = UNKNOWN;

/**
 * Interpret the `fseek()` offset relative to the end of the stream. Negative offsets
 * move backwards.
 * @var int
 */
const SEEK_END = UNKNOWN;

/**
 * Interpret the `fseek()` offset relative to the beginning of the stream.
 * @var int
 */
const SEEK_SET = UNKNOWN;

/**
 * `SORT_ASC` is used with `array_multisort` to sort in ascending order.
 * @var int
 */
const SORT_ASC = UNKNOWN;

/**
 * `SORT_DESC` is used with `array_multisort` to sort in descending order.
 * @var int
 */
const SORT_DESC = UNKNOWN;

/**
 * `SORT_FLAG_CASE` can be combined (bitwise OR) with `SORT_STRING` or `SORT_NATURAL`
 * to sort strings case-insensitively. As of PHP 8.2.0, only ASCII case folding will be
 * done.
 * @var int
 */
const SORT_FLAG_CASE = UNKNOWN;

/**
 * `SORT_LOCALE_STRING` is used to compare items as strings, based on the current
 * locale.
 * @var int
 */
const SORT_LOCALE_STRING = UNKNOWN;

/**
 * `SORT_NATURAL` is used to compare items as strings using "natural ordering" like
 * `natsort`.
 * @var int
 */
const SORT_NATURAL = UNKNOWN;

/**
 * `SORT_NUMERIC` is used to compare items numerically.
 * @var int
 */
const SORT_NUMERIC = UNKNOWN;

/**
 * `SORT_REGULAR` is used to compare items normally.
 * @var int
 */
const SORT_REGULAR = UNKNOWN;

/**
 * `SORT_STRING` is used to compare items as strings.
 * @var int
 */
const SORT_STRING = UNKNOWN;

/**
 * Full buffering.
 * @var int
 */
const STREAM_BUFFER_FULL = UNKNOWN;

/**
 * Line buffering.
 * @var int
 */
const STREAM_BUFFER_LINE = UNKNOWN;

/**
 * No buffering.
 * @var int
 */
const STREAM_BUFFER_NONE = UNKNOWN;

/**
 * Indicates that `streamWrapper::stream_cast` was called by any method other than
 * `streamWrapper::stream_select`.
 * @var int
 */
const STREAM_CAST_AS_STREAM = UNKNOWN;

/**
 * Indicates that `streamWrapper::stream_cast` was called by
 * `streamWrapper::stream_select`.
 * @var int
 */
const STREAM_CAST_FOR_SELECT = UNKNOWN;

/**
 * Open client socket asynchronously. This option must be used together with the
 * `STREAM_CLIENT_CONNECT` flag.
 * @var int
 */
const STREAM_CLIENT_ASYNC_CONNECT = UNKNOWN;

/**
 * Open client socket connection. Client sockets should always include this flag.
 * @var int
 */
const STREAM_CLIENT_CONNECT = UNKNOWN;

/**
 * Client socket should remain persistent between page loads.
 * @var int
 */
const STREAM_CLIENT_PERSISTENT = UNKNOWN;

/**
 * Any TLS or SSL version on a client stream.
 * @var int
 */
const STREAM_CRYPTO_METHOD_ANY_CLIENT = UNKNOWN;

/**
 * Any TLS or SSL version on a server stream.
 * @var int
 */
const STREAM_CRYPTO_METHOD_ANY_SERVER = UNKNOWN;

/**
 * TLS 1.0, 1.1 or 1.2 on a client stream.
 * @var int
 */
const STREAM_CRYPTO_METHOD_SSLv23_CLIENT = UNKNOWN;

/**
 * TLS 1.0, 1.1 or 1.2 on a server stream.
 * @var int
 */
const STREAM_CRYPTO_METHOD_SSLv23_SERVER = UNKNOWN;

/**
 * SSL 2 on a client stream.
 * @var int
 */
const STREAM_CRYPTO_METHOD_SSLv2_CLIENT = UNKNOWN;

/**
 * SSL 2 on a server stream.
 * @var int
 */
const STREAM_CRYPTO_METHOD_SSLv2_SERVER = UNKNOWN;

/**
 * SSL 3 on a client stream.
 * @var int
 */
const STREAM_CRYPTO_METHOD_SSLv3_CLIENT = UNKNOWN;

/**
 * SSL 3 on a server stream.
 * @var int
 */
const STREAM_CRYPTO_METHOD_SSLv3_SERVER = UNKNOWN;

/**
 * Any TLS version on a client stream: TLS 1.0, 1.1 or 1.2, and also TLS 1.3 as of PHP
 * 7.4.0. Prior to PHP 7.2.0, this was TLS 1.0 only.
 * @var int
 */
const STREAM_CRYPTO_METHOD_TLS_CLIENT = UNKNOWN;

/**
 * Any TLS version on a server stream: TLS 1.0, 1.1 or 1.2, and also TLS 1.3 as of PHP
 * 7.4.0. Prior to PHP 7.2.0, this was TLS 1.0 only.
 * @var int
 */
const STREAM_CRYPTO_METHOD_TLS_SERVER = UNKNOWN;

/**
 * TLS 1.0 on a client stream.
 * @var int
 */
const STREAM_CRYPTO_METHOD_TLSv1_0_CLIENT = UNKNOWN;

/**
 * TLS 1.0 on a server stream.
 * @var int
 */
const STREAM_CRYPTO_METHOD_TLSv1_0_SERVER = UNKNOWN;

/**
 * TLS 1.1 on a client stream.
 * @var int
 */
const STREAM_CRYPTO_METHOD_TLSv1_1_CLIENT = UNKNOWN;

/**
 * TLS 1.1 on a server stream.
 * @var int
 */
const STREAM_CRYPTO_METHOD_TLSv1_1_SERVER = UNKNOWN;

/**
 * TLS 1.2 on a client stream.
 * @var int
 */
const STREAM_CRYPTO_METHOD_TLSv1_2_CLIENT = UNKNOWN;

/**
 * TLS 1.2 on a server stream.
 * @var int
 */
const STREAM_CRYPTO_METHOD_TLSv1_2_SERVER = UNKNOWN;

/**
 * TLS 1.3 on a client stream.
 * @var int
 */
const STREAM_CRYPTO_METHOD_TLSv1_3_CLIENT = UNKNOWN;

/**
 * TLS 1.3 on a server stream.
 * @var int
 */
const STREAM_CRYPTO_METHOD_TLSv1_3_SERVER = UNKNOWN;

/**
 * `STREAM_CRYPTO_METHOD_SSLv3_SERVER`.
 * @var int
 */
const STREAM_CRYPTO_PROTO_SSLv3 = UNKNOWN;

/**
 * `STREAM_CRYPTO_METHOD_TLSv1_0_SERVER`.
 * @var int
 */
const STREAM_CRYPTO_PROTO_TLSv1_0 = UNKNOWN;

/**
 * `STREAM_CRYPTO_METHOD_TLSv1_1_SERVER`.
 * @var int
 */
const STREAM_CRYPTO_PROTO_TLSv1_1 = UNKNOWN;

/**
 * `STREAM_CRYPTO_METHOD_TLSv1_2_SERVER`.
 * @var int
 */
const STREAM_CRYPTO_PROTO_TLSv1_2 = UNKNOWN;

/**
 * `STREAM_CRYPTO_METHOD_TLSv1_3_SERVER`.
 * @var int
 */
const STREAM_CRYPTO_PROTO_TLSv1_3 = UNKNOWN;

/**
 * Equivalent to `STREAM_FILTER_READ | STREAM_FILTER_WRITE`.
 * @var int
 */
const STREAM_FILTER_ALL = UNKNOWN;

/**
 * Indicate that the specified filter should only be applied when reading.
 * @var int
 */
const STREAM_FILTER_READ = UNKNOWN;

/**
 * Indicate that the specified filter should only be applied when writing.
 * @var int
 */
const STREAM_FILTER_WRITE = UNKNOWN;

/**
 * Do not use plugin wrappers.
 * @var int
 */
const STREAM_IGNORE_URL = UNKNOWN;

/**
 * Provides a ICMP socket.
 * @var int
 */
const STREAM_IPPROTO_ICMP = UNKNOWN;

/**
 * Provides a IP socket.
 * @var int
 */
const STREAM_IPPROTO_IP = UNKNOWN;

/**
 * Provides a RAW socket.
 * @var int
 */
const STREAM_IPPROTO_RAW = UNKNOWN;

/**
 * Provides a TCP socket.
 * @var int
 */
const STREAM_IPPROTO_TCP = UNKNOWN;

/**
 * Provides a UDP socket.
 * @var int
 */
const STREAM_IPPROTO_UDP = UNKNOWN;

/**
 * Indicates that the stream wrapper protocol is a URL protocol.
 * @var int
 */
const STREAM_IS_URL = UNKNOWN;

/**
 * Indicates a call to `chmod`.
 * @var int
 */
const STREAM_META_ACCESS = UNKNOWN;

/**
 * Indicates a call to `chgrp`.
 * @var int
 */
const STREAM_META_GROUP = UNKNOWN;

/**
 * Indicates a call to `chgrp`.
 * @var int
 */
const STREAM_META_GROUP_NAME = UNKNOWN;

/**
 * Indicates a call to `chown`.
 * @var int
 */
const STREAM_META_OWNER = UNKNOWN;

/**
 * Indicates a call to `chown`.
 * @var int
 */
const STREAM_META_OWNER_NAME = UNKNOWN;

/**
 * Indicates a call to `touch`.
 * @var int
 */
const STREAM_META_TOUCH = UNKNOWN;

/**
 * Recursive flag for the options parameters of `mkdir` and `rmdir`.
 * @var int
 */
const STREAM_MKDIR_RECURSIVE = UNKNOWN;

/**
 * Ensure stream is seekable. This may result in a copy of the stream being created.
 * @var int
 */
const STREAM_MUST_SEEK = UNKNOWN;

/**
 * Additional authorization is required to access the specified resource.
 * @var int
 */
const STREAM_NOTIFY_AUTH_REQUIRED = UNKNOWN;

/**
 * Authorization has been completed (with or without success).
 * @var int
 */
const STREAM_NOTIFY_AUTH_RESULT = UNKNOWN;

/**
 * There is no more data available on the stream. (First implemented as of PHP 8.3.0.)
 * @var int
 */
const STREAM_NOTIFY_COMPLETED = UNKNOWN;

/**
 * A connection with an external resource has been established.
 * @var int
 */
const STREAM_NOTIFY_CONNECT = UNKNOWN;

/**
 * A generic error occurred on the stream.
 * @var int
 */
const STREAM_NOTIFY_FAILURE = UNKNOWN;

/**
 * The `size` of the resource has been discovered.
 * @var int
 */
const STREAM_NOTIFY_FILE_SIZE_IS = UNKNOWN;

/**
 * The `mime-type` of resource has been identified.
 * @var int
 */
const STREAM_NOTIFY_MIME_TYPE_IS = UNKNOWN;

/**
 * Indicates current progress of the stream transfer in `bytes_transferred` and
 * possibly `bytes_max` as well.
 * @var int
 */
const STREAM_NOTIFY_PROGRESS = UNKNOWN;

/**
 * The external resource has redirected the stream to an alternate location.
 * @var int
 */
const STREAM_NOTIFY_REDIRECTED = UNKNOWN;

/**
 * A remote address required for this stream has been resolved, or the resolution
 * failed.
 * @var int
 */
const STREAM_NOTIFY_RESOLVE = UNKNOWN;

/**
 * A critical error occurred. Processing cannot continue.
 * @var int
 */
const STREAM_NOTIFY_SEVERITY_ERR = UNKNOWN;

/**
 * Normal, non-error related, notification.
 * @var int
 */
const STREAM_NOTIFY_SEVERITY_INFO = UNKNOWN;

/**
 * Non critical error condition. Processing may continue.
 * @var int
 */
const STREAM_NOTIFY_SEVERITY_WARN = UNKNOWN;

/**
 * Process OOB (`out-of-band`) data.
 * @var int
 */
const STREAM_OOB = UNKNOWN;

/**
 * Set blocking/non-blocking mode on a stream.
 * @var int
 */
const STREAM_OPTION_BLOCKING = UNKNOWN;

/**
 * Set read file buffering on a stream.
 * @var int
 */
const STREAM_OPTION_READ_BUFFER = UNKNOWN;

/**
 * Set read file buffering on a stream.
 * @var int
 */
const STREAM_OPTION_READ_TIMEOUT = UNKNOWN;

/**
 * Set write file buffering on a stream.
 * @var int
 */
const STREAM_OPTION_WRITE_BUFFER = UNKNOWN;

/**
 * Retrieve data from the socket, but do not consume the buffer.
 * @var int
 */
const STREAM_PEEK = UNKNOWN;

/**
 * Internet Protocol Version 4 (IPv4).
 * @var int
 */
const STREAM_PF_INET = UNKNOWN;

/**
 * Internet Protocol Version 6 (IPv6).
 * @var int
 */
const STREAM_PF_INET6 = UNKNOWN;

/**
 * Unix system internal protocols.
 * @var int
 */
const STREAM_PF_UNIX = UNKNOWN;

/**
 * Flag indicating that the stream wrapper should report errors. If the flag is not
 * set, no errors should be reported.
 * @var int
 */
const STREAM_REPORT_ERRORS = UNKNOWN;

/**
 * Indicates that a stream should bind to the specified target. Server sockets should
 * always include this flag.
 * @var int
 */
const STREAM_SERVER_BIND = UNKNOWN;

/**
 * Indicates that a stream bound using `STREAM_SERVER_BIND` flag to start listening to
 * the socket. Connection-orientated transports (such as TCP) must use this flag,
 * otherwise the server socket will not be enabled. Using this flag for connect-less
 * transports (such as UDP) is an error.
 * @var int
 */
const STREAM_SERVER_LISTEN = UNKNOWN;

/**
 * Disable further receptions.
 * @var int
 */
const STREAM_SHUT_RD = UNKNOWN;

/**
 * Disable further receptions and transmissions.
 * @var int
 */
const STREAM_SHUT_RDWR = UNKNOWN;

/**
 * Disable further transmissions.
 * @var int
 */
const STREAM_SHUT_WR = UNKNOWN;

/**
 * Provides datagrams, which are connectionless messages. For example: UDP.
 * @var int
 */
const STREAM_SOCK_DGRAM = UNKNOWN;

/**
 * Provides a raw socket, which provides access to internal network protocols and
 * interfaces. Usually this type of socket is just available to the root user.
 * @var int
 */
const STREAM_SOCK_RAW = UNKNOWN;

/**
 * Provides a RDM (Reliably-delivered messages) socket.
 * @var int
 */
const STREAM_SOCK_RDM = UNKNOWN;

/**
 * Provides a sequenced packet stream socket.
 * @var int
 */
const STREAM_SOCK_SEQPACKET = UNKNOWN;

/**
 * Provides sequenced, two-way byte streams with a transmission mechanism for
 * out-of-band data. For example: TCP.
 * @var int
 */
const STREAM_SOCK_STREAM = UNKNOWN;

/**
 * Only information about the link itself should be returned, not the resource pointed
 * to by the link.
 * @var int
 */
const STREAM_URL_STAT_LINK = UNKNOWN;

/**
 * The wrapper should not raise any errors.
 * @var int
 */
const STREAM_URL_STAT_QUIET = UNKNOWN;

/**
 * Flag indicating that relative paths should use the include path to locate the
 * resource.
 * @var int
 */
const STREAM_USE_PATH = UNKNOWN;

/**
 * Place padding on both sides of the input in `str_pad()`. Lengths are measured in
 * bytes.
 * @var int
 */
const STR_PAD_BOTH = UNKNOWN;

/**
 * Place padding on the left in `str_pad()`. Lengths are measured in bytes.
 * @var int
 */
const STR_PAD_LEFT = UNKNOWN;

/**
 * Place padding on the right in `str_pad()`. Lengths are measured in bytes.
 * @var int
 */
const STR_PAD_RIGHT = UNKNOWN;

/**
 * Chunk of stream data processed by a stream filter. Inspect `data` and `datalen`
 * before forwarding it.
 * @link https://www.php.net/manual/en/class.streambucket.php
 */
class StreamBucket
{
    /**
     * A `userfilter.bucket` resource.
     * @var mixed
     */
    public $bucket;

    /**
     * The current string in the bucket.
     * @var string
     */
    public $data;

    /**
     * The length of the string in the bucket.
     * @var int
     */
    public $dataLength;

    /**
     * The length of the string in the bucket. Deprecated as of PHP 8.4 in favor of
     * `StreamBucket::$dataLength`.
     * @var int
     */
    public $datalen;
}

/**
 * Separator character for thousands (groups of three digits).
 * @var int
 */
const THOUSANDS_SEP = UNKNOWN;

/**
 * Same value as `THOUSANDS_SEP`.
 * @var int
 */
const THOUSEP = UNKNOWN;

/**
 * String that can be used as the format string for `strftime` to represent time.
 * @var int
 */
const T_FMT = UNKNOWN;

/**
 * String that can be used as the format string for `strftime` to represent time in
 * 12-hour format with ante/post meridian.
 * @var int
 */
const T_FMT_AMPM = UNKNOWN;

/**
 * Regex string for matching `"yes"` input.
 * @var int
 */
const YESEXPR = UNKNOWN;

/**
 * Output string for `"yes"`.
 * @var int
 */
const YESSTR = UNKNOWN;

/**
 * Created by `unserialize` when trying to unserialize an undefined class or a class that is not
 *     listed in the `allowed_classes` of `unserialize`'s `options` array.
 * @link https://www.php.net/manual/en/class.php-incomplete-class.php
 */
class __PHP_Incomplete_Class {}

/**
 * Absolute value
 * @param int|float $num The numeric value to process
 * @return int|float The absolute value of `num`. If the argument `num` is of type `float`, the
 *     return type is also `float`, otherwise it is `int` (as `float` usually has a bigger value range
 *     than `int`).
 * @link https://www.php.net/manual/en/function.abs.php
 */
function abs(int|float $num): int|float {}

/**
 * Arc cosine
 * @param float $num The argument to process
 * @return float The arc cosine of `num` in radians.
 * @link https://www.php.net/manual/en/function.acos.php
 */
function acos(float $num): float {}

/**
 * Inverse hyperbolic cosine
 * @param float $num The value to process
 * @return float The inverse hyperbolic cosine of `num`
 * @link https://www.php.net/manual/en/function.acosh.php
 */
function acosh(float $num): float {}

/**
 * Quote string with slashes in a C style
 * @param string $string The string to be escaped.
 * @param string $characters A list of characters to be escaped. If `characters` contains
 *     characters `\n`, `\r` etc., they are converted in C-like style, while other non-alphanumeric
 *     characters with ASCII codes lower than 32 and higher than 126 converted to octal
 *     representation.
 * @return string Returns the escaped string.
 * @link https://www.php.net/manual/en/function.addcslashes.php
 */
function addcslashes(string $string, string $characters): string {}

/**
 * Quote string with slashes
 * @param string $string The string to be escaped.
 * @return string Returns the escaped string.
 * @link https://www.php.net/manual/en/function.addslashes.php
 */
function addslashes(string $string): string {}

/**
 * Checks if all `array` elements satisfy a callback function
 * @param array $array The `array` that should be searched.
 * @param callable $callback The callback function to call to check each element, which must be of
 *     the following signature: `bool``callback` `mixed``value` `mixed``key` If this function returns
 *     `false`, `false` is returned from `array_all` and the callback will not be called for further
 *     elements.
 * @return bool The function returns `true`, if `callback` returns `true` for all elements.
 *     Otherwise the function returns `false`.
 * @link https://www.php.net/manual/en/function.array-all.php
 */
function array_all(array $array, callable $callback): bool {}

/**
 * Checks if at least one `array` element satisfies a callback function
 * @param array $array The `array` that should be searched.
 * @param callable $callback The callback function to call to check each element, which must be of
 *     the following signature: `bool``callback` `mixed``value` `mixed``key` If this function returns
 *     `true`, `true` is returned from `array_any` and the callback will not be called for further
 *     elements.
 * @return bool The function returns `true`, if there is at least one element for which `callback`
 *     returns `true`. Otherwise the function returns `false`.
 * @link https://www.php.net/manual/en/function.array-any.php
 */
function array_any(array $array, callable $callback): bool {}

/**
 * Changes the case of all keys in an array
 * @param array $array The array to work on
 * @param int $case Either `CASE_UPPER` or `CASE_LOWER` (default)
 * @return array Returns an array with its keys lower or uppercased.
 * @link https://www.php.net/manual/en/function.array-change-key-case.php
 */
function array_change_key_case(array $array, int $case = CASE_LOWER): array {}

/**
 * Split an array into chunks
 * @param array $array The array to work on
 * @param int $length The size of each chunk
 * @param bool $preserve_keys When set to `true` keys will be preserved. Default is `false` which
 *     will reindex the chunk numerically
 * @return array Returns a multidimensional numerically indexed array, starting with zero, with
 *     each dimension containing `length` elements.
 * @link https://www.php.net/manual/en/function.array-chunk.php
 */
function array_chunk(array $array, int $length, bool $preserve_keys = false): array {}

/**
 * Return the values from a single column in the input array
 * @param array $array A list whose rows are arrays or objects, from which a column of values is
 *     pulled. If a row is an object, public properties are read directly.
 * @param string|int|null $column_key The column of values to return. This value may be an integer
 *     key of the column to retrieve, or it may be a string key name for an associative array or
 *     property name. It may also be `null` to return complete rows (this is useful together with
 *     `index_key` to reindex the array).
 * @param string|int|null $index_key The column to use as the index/keys for the returned array.
 *     This value may be the integer key of the column, or it may be the string key name. The value is
 *     cast as usual for array keys (however, prior to PHP 8.0.0, objects supporting conversion to
 *     string were also allowed).
 * @return array Returns an array of values representing a single column from the input array. If
 *     `column_key` is `null`, the rows themselves are returned.
 * @link https://www.php.net/manual/en/function.array-column.php
 */
function array_column(array $array, string|int|null $column_key, string|int|null $index_key = NULL): array {}

/**
 * Creates an array by using one array for keys and another for its values
 * @param array $keys Array of keys to be used. Illegal values for key will be converted to
 *     `string`.
 * @param array $values `Array` of values to be used
 * @return array Returns the combined `array`.
 * @link https://www.php.net/manual/en/function.array-combine.php
 */
function array_combine(array $keys, array $values): array {}

/**
 * Counts the occurrences of each distinct value in an array
 * @param array $array The array of values to count
 * @return array Returns an associative array of values from `array` as keys and their count as
 *     value.
 * @link https://www.php.net/manual/en/function.array-count-values.php
 */
function array_count_values(array $array): array {}

/**
 * Computes the difference of arrays
 * @param array $array The array to compare from
 * @param array $arrays Arrays to compare against
 * @return array Returns an `array` containing all the entries from `array` that are not present
 *     in any of the other arrays. Keys in the `array` array are preserved.
 * @link https://www.php.net/manual/en/function.array-diff.php
 */
function array_diff(array $array, array ...$arrays): array {}

/**
 * Computes the difference of arrays with additional index check
 * @param array $array The array to compare from
 * @param array $arrays Arrays to compare against
 * @return array Returns an `array` containing all the values from `array` that are not present in
 *     any of the other arrays.
 * @link https://www.php.net/manual/en/function.array-diff-assoc.php
 */
function array_diff_assoc(array $array, array ...$arrays): array {}

/**
 * Computes the difference of arrays using keys for comparison
 * @param array $array The array to compare from
 * @param array $arrays Arrays to compare against
 * @return array Returns an `array` containing all the entries from `array` whose keys are absent
 *     from all of the other arrays.
 * @link https://www.php.net/manual/en/function.array-diff-key.php
 */
function array_diff_key(array $array, array ...$arrays): array {}

/**
 * Computes the difference of arrays with additional index check which is performed by a user
 *     supplied callback function
 * @param array $array The array to compare from
 * @return array Returns an `array` containing all the entries from `array` that are not present
 *     in any of the other arrays.
 * @link https://www.php.net/manual/en/function.array-diff-uassoc.php
 */
function array_diff_uassoc(array $array, ...$rest): array {}

/**
 * Computes the difference of arrays using a callback function on the keys for comparison
 * @param array $array The array to compare from
 * @return array Returns an `array` containing all the entries from `array` that are not present
 *     in any of the other arrays.
 * @link https://www.php.net/manual/en/function.array-diff-ukey.php
 */
function array_diff_ukey(array $array, ...$rest): array {}

/**
 * Fill an array with values
 * @param int $start_index The first index of the returned array.
 * @param int $count Number of elements to insert. Must be greater than or equal to zero, and less
 *     than or equal to `2147483647`.
 * @param mixed $value Value to use for filling
 * @return array Returns the filled array
 * @link https://www.php.net/manual/en/function.array-fill.php
 */
function array_fill(int $start_index, int $count, mixed $value): array {}

/**
 * Fill an array with values, specifying keys
 * @param array $keys Array of values that will be used as keys. Illegal values for key will be
 *     converted to `string`.
 * @param mixed $value Value to use for filling
 * @return array Returns the filled array
 * @link https://www.php.net/manual/en/function.array-fill-keys.php
 */
function array_fill_keys(array $keys, mixed $value): array {}

/**
 * Keep the entries that pass `$callback`. Original keys are preserved.
 * @param array $array The array to iterate over
 * @param ?callable $callback The callback function to use
 * @return array Returns the filtered array.
 * @link https://www.php.net/manual/en/function.array-filter.php
 */
function array_filter(array $array, ?callable $callback = NULL, int $mode = 0): array {}

/**
 * Returns the first element satisfying a callback function
 * @param array $array The `array` that should be searched.
 * @param callable $callback The callback function to call to check each element, which must be of
 *     the following signature: `bool``callback` `mixed``value` `mixed``key` If this function returns
 *     `true`, the value is returned from `array_find` and the callback will not be called for further
 *     elements.
 * @return mixed The function returns the value of the first element for which the `callback`
 *     returns `true`. If no matching element is found the function returns `null`.
 * @link https://www.php.net/manual/en/function.array-find.php
 */
function array_find(array $array, callable $callback): mixed {}

/**
 * Returns the key of the first element satisfying a callback function
 * @param array $array The `array` that should be searched.
 * @param callable $callback The callback function to call to check each element, which must be of
 *     the following signature: `bool``callback` `mixed``value` `mixed``key` If this function returns
 *     `true`, the key is returned from `array_find_key` and the callback will not be called for
 *     further elements.
 * @return mixed The function returns the key of the first element for which the `callback`
 *     returns `true`. If no matching element is found the function returns `null`.
 * @link https://www.php.net/manual/en/function.array-find-key.php
 */
function array_find_key(array $array, callable $callback): mixed {}

/**
 * Gets the first value of an array
 * @param array $array An array.
 * @return mixed Returns the first value of `array` if the array is not empty; `null` otherwise.
 * @link https://www.php.net/manual/en/function.array-first.php
 */
function array_first(array $array): mixed {}

/**
 * Exchanges all keys with their associated values in an array
 * @param array $array An array of key/value pairs to be flipped.
 * @return array Returns the flipped array.
 * @link https://www.php.net/manual/en/function.array-flip.php
 */
function array_flip(array $array): array {}

/**
 * Computes the intersection of arrays
 * @param array $array The array with master values to check.
 * @param array $arrays Arrays to compare values against.
 * @return array Returns an array containing all of the values in `array` whose values exist in
 *     all of the parameters.
 * @link https://www.php.net/manual/en/function.array-intersect.php
 */
function array_intersect(array $array, array ...$arrays): array {}

/**
 * Computes the intersection of arrays with additional index check
 * @param array $array The array with master values to check.
 * @param array $arrays Arrays to compare values against.
 * @return array Returns an associative array containing all the values in `array` that are
 *     present in all of the arguments.
 * @link https://www.php.net/manual/en/function.array-intersect-assoc.php
 */
function array_intersect_assoc(array $array, array ...$arrays): array {}

/**
 * Computes the intersection of arrays using keys for comparison
 * @param array $array The array with master keys to check.
 * @param array $arrays Arrays to compare keys against.
 * @return array Returns an associative array containing all the entries of `array` which have
 *     keys that are present in all arguments.
 * @link https://www.php.net/manual/en/function.array-intersect-key.php
 */
function array_intersect_key(array $array, array ...$arrays): array {}

/**
 * Computes the intersection of arrays with additional index check, compares indexes by a callback
 *     function
 * @param array $array Initial array for comparison of the arrays.
 * @return array Returns the values of `array` whose values exist in all of the arguments.
 * @link https://www.php.net/manual/en/function.array-intersect-uassoc.php
 */
function array_intersect_uassoc(array $array, ...$rest): array {}

/**
 * Computes the intersection of arrays using a callback function on the keys for comparison
 * @param array $array Initial array for comparison of the arrays.
 * @return array Returns the values of `array` whose keys exist in all the arguments.
 * @link https://www.php.net/manual/en/function.array-intersect-ukey.php
 */
function array_intersect_ukey(array $array, ...$rest): array {}

/**
 * Checks whether a given `array` is a list
 * @param array $array The `array` being evaluated.
 * @return bool Returns `true` if `array` is a list, `false` otherwise.
 * @link https://www.php.net/manual/en/function.array-is-list.php
 */
function array_is_list(array $array): bool {}

/**
 * Checks if the given key or index exists in the array
 * @param mixed $key Value to check.
 * @param array $array An array with keys to check.
 * @return bool Returns `true` if the `key` exists in the `array`, even if its value is `null`.
 *     Returns `false` if the key does not exist.
 * @link https://www.php.net/manual/en/function.array-key-exists.php
 */
function array_key_exists($key, array $array): bool {}

/**
 * Gets the first key of an array
 * @param array $array An array.
 * @return string|int|null Returns the first key of `array` if the array is not empty; `null`
 *     otherwise.
 * @link https://www.php.net/manual/en/function.array-key-first.php
 */
function array_key_first(array $array): string|int|null {}

/**
 * Gets the last key of an array
 * @param array $array An array.
 * @return string|int|null Returns the last key of `array` if the array is not empty; `null`
 *     otherwise.
 * @link https://www.php.net/manual/en/function.array-key-last.php
 */
function array_key_last(array $array): string|int|null {}

/**
 * Return all the keys or a subset of the keys of an array
 * @param array $array An array containing keys to return.
 * @param mixed $filter_value If specified, then only keys containing this value are returned.
 *     Values are compared using loose comparison (`==`) unless `strict` is set.
 * @param bool $strict Determines if strict comparison (===) should be used during the search.
 * @return array Returns an array of all the keys in `array`.
 * @link https://www.php.net/manual/en/function.array-keys.php
 */
function array_keys(array $array, mixed $filter_value = null, bool $strict = false): array {}

/**
 * Gets the last value of an array
 * @param array $array An array.
 * @return mixed Returns the last value of `array` if the array is not empty; `null` otherwise.
 * @link https://www.php.net/manual/en/function.array-last.php
 */
function array_last(array $array): mixed {}

/**
 * Call `$callback` on corresponding elements of the arrays.
 *
 * A single input array keeps its keys.
 * @param ?callable $callback A `callable` to run for each element in each array.
 * @param array $array An array to run through the `callback` function.
 * @param array $arrays Supplementary variable list of array arguments to run through the
 *     `callback` function.
 * @return array Returns an array containing the results of applying the `callback` function to
 *     the corresponding value of `array` (and `arrays` if more arrays are provided) used as arguments
 *     for the callback.
 * @link https://www.php.net/manual/en/function.array-map.php
 */
function array_map(?callable $callback, array $array, array ...$arrays): array {}

/**
 * Merge one or more arrays
 * @param array $arrays Variable list of arrays to merge.
 * @return array Returns the resulting array. If called without any arguments, returns an empty
 *     `array`.
 * @link https://www.php.net/manual/en/function.array-merge.php
 */
function array_merge(array ...$arrays): array {}

/**
 * Merge one or more arrays recursively
 * @param array $arrays Variable list of arrays to recursively merge.
 * @return array An array of values resulted from merging the arguments together. If called
 *     without any arguments, returns an empty `array`.
 * @link https://www.php.net/manual/en/function.array-merge-recursive.php
 */
function array_merge_recursive(array ...$arrays): array {}

/**
 * Sort multiple or multi-dimensional arrays
 * @param mixed $rest Additional arrays, each optionally followed by a sort order and sort flags.
 *     When both are specified for an array, they can be given in either order.
 * @link https://www.php.net/manual/en/function.array-multisort.php
 */
function array_multisort(&$array, &...$rest): true {}

/**
 * Pad array to the specified length with a value
 * @param array $array Initial array of values to pad.
 * @param int $length New size of the array.
 * @param mixed $value Value to pad if `array` is less than `length`.
 * @return array Returns a copy of the `array` padded to size specified by `length` with value
 *     `value`. If `length` is positive then the array is padded on the right, if it's negative then
 *     on the left. If the absolute value of `length` is less than or equal to the length of the
 *     `array` then no padding takes place.
 * @link https://www.php.net/manual/en/function.array-pad.php
 */
function array_pad(array $array, int $length, mixed $value): array {}

/**
 * Pop the element off the end of array
 * @param array $array The array to get the value from.
 * @return mixed Returns the value of the last element of `array`. If `array` is empty, `null`
 *     will be returned.
 * @link https://www.php.net/manual/en/function.array-pop.php
 */
function array_pop(array &$array): mixed {}

/**
 * Calculate the product of values in an array
 * @param array $array The array.
 * @return int|float Returns the product as an integer or float.
 * @link https://www.php.net/manual/en/function.array-product.php
 */
function array_product(array $array): int|float {}

/**
 * Push one or more elements onto the end of array
 * @param array $array The input array.
 * @param mixed $values The values to push onto the end of the `array`.
 * @return int Returns the new number of elements in the array.
 * @link https://www.php.net/manual/en/function.array-push.php
 */
function array_push(array &$array, mixed ...$values): int {}

/**
 * Pick one or more random keys out of an array
 * @param array $array The input array. Cannot be empty.
 * @param int $num Specifies how many entries should be picked. Must be greater than zero, and
 *     less than or equal to the length of `array`
 * @return array|string|int When picking only one entry, `array_rand` returns the key for a random
 *     entry. Otherwise, an array of keys for the random entries is returned. This is done so that
 *     random keys can be picked from the array as well as random values.
 * @link https://www.php.net/manual/en/function.array-rand.php
 */
function array_rand(array $array, int $num = 1): array|string|int {}

/**
 * Iteratively reduce the array to a single value using a callback function
 * @param array $array The input array.
 * @param mixed $initial If the optional `initial` is available, it will be used at the beginning
 *     of the process, or as a final result in case the array is empty.
 * @return mixed Returns the resulting value.
 * @link https://www.php.net/manual/en/function.array-reduce.php
 */
function array_reduce(array $array, callable $callback, mixed $initial = NULL): mixed {}

/**
 * Replaces elements from passed arrays into the first array
 * @param array $array The array in which elements are replaced.
 * @param array $replacements Arrays from which elements will be extracted. Values from later
 *     arrays overwrite the previous values.
 * @return array Returns an `array`.
 * @link https://www.php.net/manual/en/function.array-replace.php
 */
function array_replace(array $array, array ...$replacements): array {}

/**
 * Replaces elements from passed arrays into the first array recursively
 * @param array $array The array in which elements are replaced.
 * @param array $replacements Arrays from which elements will be extracted.
 * @return array Returns an `array`.
 * @link https://www.php.net/manual/en/function.array-replace-recursive.php
 */
function array_replace_recursive(array $array, array ...$replacements): array {}

/**
 * Return an array with elements in reverse order
 * @param array $array The input array.
 * @param bool $preserve_keys If set to `true` numeric keys are preserved. Non-numeric keys are
 *     not affected by this setting and will always be preserved.
 * @return array Returns the reversed array.
 * @link https://www.php.net/manual/en/function.array-reverse.php
 */
function array_reverse(array $array, bool $preserve_keys = false): array {}

/**
 * Searches the array for a given value and returns the first corresponding key if successful
 * @param mixed $needle The searched value.
 * @param array $haystack The array.
 * @param bool $strict If the third parameter `strict` is set to `true` then the `array_search`
 *     function will search for identical elements in the `haystack`. This means it will also perform
 *     a strict type comparison of the `needle` in the `haystack`, and objects must be the same
 *     instance.
 * @return string|int|false Returns the key for `needle` if it is found in the array, `false`
 *     otherwise.
 * @link https://www.php.net/manual/en/function.array-search.php
 */
function array_search(mixed $needle, array $haystack, bool $strict = false): string|int|false {}

/**
 * Shift an element off the beginning of array
 * @param array $array The input array.
 * @return mixed Returns the shifted value, or `null` if `array` is empty or is not an array.
 * @link https://www.php.net/manual/en/function.array-shift.php
 */
function array_shift(array &$array): mixed {}

/**
 * Extract a slice of the array
 * @param array $array The input array.
 * @param int $offset If `offset` is non-negative, the sequence will start at that offset in the
 *     `array`.
 * @param ?int $length If `length` is given and is positive, then the sequence will have up to
 *     that many elements in it.
 * @return array Returns the slice. If the offset is larger than the size of the array, an empty
 *     array is returned.
 * @link https://www.php.net/manual/en/function.array-slice.php
 */
function array_slice(array $array, int $offset, ?int $length = NULL, bool $preserve_keys = false): array {}

/**
 * Remove a portion of the array and replace it with something else
 * @param array $array The input array.
 * @param int $offset If `offset` is positive then the start of the removed portion is at that
 *     offset from the beginning of the `array` array.
 * @param ?int $length If `length` is omitted, removes everything from `offset` to the end of the
 *     array.
 * @param mixed $replacement If `replacement` array is specified, then the removed elements are
 *     replaced with elements from this array.
 * @return array Returns an array consisting of the extracted elements.
 * @link https://www.php.net/manual/en/function.array-splice.php
 */
function array_splice(array &$array, int $offset, ?int $length = NULL, mixed $replacement = []): array {}

/**
 * Calculate the sum of values in an array
 * @param array $array The input array.
 * @return int|float Returns the sum of values as an integer or float; `0` if the `array` is
 *     empty.
 * @link https://www.php.net/manual/en/function.array-sum.php
 */
function array_sum(array $array): int|float {}

/**
 * Computes the difference of arrays by using a callback function for data comparison
 * @param array $array The first array.
 * @return array Returns an array containing all the values of `array` that are not present in any
 *     of the other arguments.
 * @link https://www.php.net/manual/en/function.array-udiff.php
 */
function array_udiff(array $array, ...$rest): array {}

/**
 * Computes the difference of arrays with additional index check, compares data by a callback
 *     function
 * @param array $array The first array.
 * @return array `array_udiff_assoc` returns an `array` containing all the values from `array`
 *     that are not present in any of the other arguments. Note that the keys are used in the
 *     comparison unlike `array_diff` and `array_udiff`. The comparison of arrays' data is performed
 *     by using an user-supplied callback.
 * @link https://www.php.net/manual/en/function.array-udiff-assoc.php
 */
function array_udiff_assoc(array $array, ...$rest): array {}

/**
 * Computes the difference of arrays with additional index check, compares data and indexes by a
 *     callback function
 * @param array $array The first array.
 * @return array Returns an `array` containing all the values from `array` that are not present in
 *     any of the other arguments.
 * @link https://www.php.net/manual/en/function.array-udiff-uassoc.php
 */
function array_udiff_uassoc(array $array, ...$rest): array {}

/**
 * Computes the intersection of arrays, compares data by a callback function
 * @param array $array The first array.
 * @return array Returns an array containing all the values of `array` that are present in all the
 *     arguments.
 * @link https://www.php.net/manual/en/function.array-uintersect.php
 */
function array_uintersect(array $array, ...$rest): array {}

/**
 * Computes the intersection of arrays with additional index check, compares data by a callback
 *     function
 * @param array $array The first array.
 * @return array Returns an array containing all the values of `array` that are present in all the
 *     arguments.
 * @link https://www.php.net/manual/en/function.array-uintersect-assoc.php
 */
function array_uintersect_assoc(array $array, ...$rest): array {}

/**
 * Computes the intersection of arrays with additional index check, compares data and indexes by
 *     separate callback functions
 * @param array $array The first array.
 * @return array Returns an array containing all the values of `array` that are present in all the
 *     arguments.
 * @link https://www.php.net/manual/en/function.array-uintersect-uassoc.php
 */
function array_uintersect_uassoc(array $array, ...$rest): array {}

/**
 * Removes duplicate values from an array
 * @param array $array The input array.
 * @param int $flags The optional second parameter `flags` may be used to modify the comparison
 *     behavior using these values:
 * @return array Returns the filtered array.
 * @link https://www.php.net/manual/en/function.array-unique.php
 */
function array_unique(array $array, int $flags = SORT_STRING): array {}

/**
 * Prepend one or more elements to the beginning of an array
 * @param array $array The input array.
 * @param mixed $values The values to prepend.
 * @return int Returns the new number of elements in the `array`.
 * @link https://www.php.net/manual/en/function.array-unshift.php
 */
function array_unshift(array &$array, mixed ...$values): int {}

/**
 * Return all the values of an array
 * @param array $array The array.
 * @return array Returns an indexed array of values.
 * @link https://www.php.net/manual/en/function.array-values.php
 */
function array_values(array $array): array {}

/**
 * Apply a user supplied function to every member of an array
 * @param object|array $array The input array.
 * @param callable $callback Typically, `callback` takes on two parameters. The `array`
 *     parameter's value being the first, and the key/index second.
 * @param mixed $arg If the optional `arg` parameter is supplied, it will be passed as the third
 *     parameter to the `callback`.
 * @link https://www.php.net/manual/en/function.array-walk.php
 */
function array_walk(object|array &$array, callable $callback, mixed $arg = null): true {}

/**
 * Apply a user function recursively to every member of an array
 * @param object|array $array The input array.
 * @param callable $callback Typically, `callback` takes on two parameters. The `array`
 *     parameter's value being the first, and the key/index second.
 * @param mixed $arg If the optional `arg` parameter is supplied, it will be passed as the third
 *     parameter to the `callback`.
 * @link https://www.php.net/manual/en/function.array-walk-recursive.php
 */
function array_walk_recursive(object|array &$array, callable $callback, mixed $arg = null): true {}

/**
 * Sort an array in descending order and maintain index association
 * @param array $array The input array.
 * @link https://www.php.net/manual/en/function.arsort.php
 */
function arsort(array &$array, int $flags = SORT_REGULAR): true {}

/**
 * Arc sine
 * @param float $num The argument to process
 * @return float The arc sine of `num` in radians
 * @link https://www.php.net/manual/en/function.asin.php
 */
function asin(float $num): float {}

/**
 * Inverse hyperbolic sine
 * @param float $num The argument to process
 * @return float The inverse hyperbolic sine of `num`
 * @link https://www.php.net/manual/en/function.asinh.php
 */
function asinh(float $num): float {}

/**
 * Sort an array in ascending order and maintain index association
 * @param array $array The input array.
 * @link https://www.php.net/manual/en/function.asort.php
 */
function asort(array &$array, int $flags = SORT_REGULAR): true {}

/**
 * Checks an assertion
 * @param mixed $assertion This is any expression that returns a value, which will be executed and
 *     the result is used to indicate whether the assertion succeeded or failed.
 * @param Throwable|string|null $description If `description` is an instance of Throwable, it will
 *     be thrown only if the `assertion` is executed and fails. As of PHP 8.0.0, this is done prior to
 *     calling the potentially defined assertion callback. As of PHP 8.0.0, the `object` will be
 *     thrown regardless of the configuration of assert.exception.
 * @return bool `assert` will always return `true` if at least one of the following is true:
 * @link https://www.php.net/manual/en/function.assert.php
 */
function assert(mixed $assertion, Throwable|string|null $description = NULL): bool {}

/**
 * **Deprecated since 8.3.** 
 * Set/get the various assert flags
 * @param mixed $value An optional new value for the option.
 * @return mixed Returns the original setting of any option.
 * @link https://www.php.net/manual/en/function.assert-options.php
 */
function assert_options(int $option, mixed $value = null): mixed {}

/**
 * Arc tangent
 * @param float $num The argument to process
 * @return float The arc tangent of `num` in radians.
 * @link https://www.php.net/manual/en/function.atan.php
 */
function atan(float $num): float {}

/**
 * Arc tangent of two variables
 * @param float $y Dividend parameter
 * @param float $x Divisor parameter
 * @return float The signed angle in radians from the positive x-axis to the point (`x`, `y`). The
 *     signs of both arguments determine the quadrant.
 * @link https://www.php.net/manual/en/function.atan2.php
 */
function atan2(float $y, float $x): float {}

/**
 * Inverse hyperbolic tangent
 * @param float $num The argument to process
 * @return float Inverse hyperbolic tangent of `num`
 * @link https://www.php.net/manual/en/function.atanh.php
 */
function atanh(float $num): float {}

/**
 * Decodes data encoded with MIME base64
 * @param string $string The encoded data.
 * @param bool $strict If the `strict` parameter is set to `true` then the `base64_decode`
 *     function will return `false` if the input contains character from outside the base64 alphabet.
 *     Otherwise invalid characters will be silently discarded.
 * @return string|false Returns the decoded dataReturns false on failure.. The returned data may
 *     be binary.
 * @link https://www.php.net/manual/en/function.base64-decode.php
 */
function base64_decode(string $string, bool $strict = false): string|false {}

/**
 * Encodes data with MIME base64
 * @param string $string The data to encode.
 * @return string The encoded data, as a string.
 * @link https://www.php.net/manual/en/function.base64-encode.php
 */
function base64_encode(string $string): string {}

/**
 * Convert a number between arbitrary bases
 * @param string $num The number to convert. Any invalid characters in `num` are silently ignored.
 *     As of PHP 7.4.0 supplying any invalid characters is deprecated.
 * @param int $from_base The base `num` is in
 * @param int $to_base The base to convert `num` to
 * @return string `num` converted to base `to_base`
 * @link https://www.php.net/manual/en/function.base-convert.php
 */
function base_convert(string $num, int $from_base, int $to_base): string {}

/**
 * Returns trailing name component of path
 * @param string $path A path.
 * @param string $suffix If the name component ends in `suffix` this will also be cut off.
 * @return string Returns the base name of the given `path`.
 * @link https://www.php.net/manual/en/function.basename.php
 */
function basename(string $path, string $suffix = ''): string {}

/**
 * Convert binary data into hexadecimal representation
 * @param string $string A string.
 * @return string Returns the hexadecimal representation of the given string.
 * @link https://www.php.net/manual/en/function.bin2hex.php
 */
function bin2hex(string $string): string {}

/**
 * Binary to decimal
 * @param string $binary_string The binary string to convert. Any invalid characters in
 *     `binary_string` are silently ignored. As of PHP 7.4.0 supplying any invalid characters is
 *     deprecated. A leading `0b` or `0B` prefix, and leading or trailing whitespace (such as spaces,
 *     tabs and newlines), are accepted and are not treated as invalid characters.
 * @return int|float The decimal value of `binary_string`
 * @link https://www.php.net/manual/en/function.bindec.php
 */
function bindec(string $binary_string): int|float {}

/**
 * Get the boolean value of a variable
 * @param mixed $value The scalar value being converted to a `bool`.
 * @return bool The `bool` value of `value`.
 * @link https://www.php.net/manual/en/function.boolval.php
 */
function boolval(mixed $value): bool {}

/**
 * Call the callback given by the first parameter
 * @param callable $callback The `callable` to be called.
 * @param mixed $args Zero or more parameters to be passed to the callback.
 * @return mixed Returns the return value of the callback.
 * @link https://www.php.net/manual/en/function.call-user-func.php
 */
function call_user_func(callable $callback, mixed ...$args): mixed {}

/**
 * Call a callback with an array of parameters
 * @param callable $callback The `callable` to be called.
 * @param array $args The parameters to be passed to the callback, as an array.
 * @return mixed Returns the return value of the callback, or `false` on error.
 * @link https://www.php.net/manual/en/function.call-user-func-array.php
 */
function call_user_func_array(callable $callback, array $args): mixed {}

/**
 * Round fractions up
 * @param int|float $num The value to round
 * @return float `num` rounded up to the next highest integer. The return value of `ceil` is still
 *     of type `float` as the value range of `float` is usually bigger than that of `int`.
 * @link https://www.php.net/manual/en/function.ceil.php
 */
function ceil(int|float $num): float {}

/**
 * Change directory
 * @param string $directory The new current directory
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.chdir.php
 */
function chdir(string $directory): bool {}

/**
 * Check DNS records corresponding to a given Internet host name or IP address
 * @param string $hostname `hostname` may either be the IP address in dotted-quad notation or the
 *     host name.
 * @param string $type `type` may be any one of: A, MX, NS, SOA, PTR, CNAME, AAAA, A6, SRV, NAPTR,
 *     TXT or ANY.
 * @return bool Returns `true` if any records are found; returns `false` if no records were found
 *     or if an error occurred.
 * @link https://www.php.net/manual/en/function.checkdnsrr.php
 */
function checkdnsrr(string $hostname, string $type = 'MX'): bool {}

/**
 * Changes file group
 * @param string $filename Path to the file.
 * @param string|int $group A group name or number.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.chgrp.php
 */
function chgrp(string $filename, string|int $group): bool {}

/**
 * Changes file mode
 * @param string $filename Path to the file.
 * @param int $permissions Note that `permissions` is not automatically assumed to be an octal
 *     value, so to ensure the expected operation, you need to prefix `permissions` with a zero (0).
 *     Strings such as "g+w" will not work properly.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.chmod.php
 */
function chmod(string $filename, int $permissions): bool {}

/**
 * `rtrim`
 * @link https://www.php.net/manual/en/function.chop.php
 */
function chop(string $string, string $characters = ' 
	' . "\0" . ''): string {}

/**
 * Changes file owner
 * @param string $filename Path to the file.
 * @param string|int $user A user name or number.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.chown.php
 */
function chown(string $filename, string|int $user): bool {}

/**
 * Generate a single-byte string from a number
 * @param int $codepoint An integer between 0 and 255.
 * @return string A single-character string containing the specified byte.
 * @link https://www.php.net/manual/en/function.chr.php
 */
function chr(int $codepoint): string {}

/**
 * Change the root directory
 * @param string $directory The path to change the root directory to.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.chroot.php
 */
function chroot(string $directory): bool {}

/**
 * Split a string into smaller chunks
 * @param string $string The string to be chunked.
 * @param int $length The chunk length.
 * @param string $separator The line ending sequence.
 * @return string Returns the chunked string.
 * @link https://www.php.net/manual/en/function.chunk-split.php
 */
function chunk_split(string $string, int $length = 76, string $separator = '
'): string {}

/**
 * Clears file status cache
 * @param bool $clear_realpath_cache Whether to also clear the realpath cache.
 * @param string $filename Clear the realpath cache for a specific filename only; only used if
 *     `clear_realpath_cache` is `true`. Only the entry for this exact path is removed: the entries
 *     for its parent directories and for the paths below it are kept.
 * @link https://www.php.net/manual/en/function.clearstatcache.php
 */
function clearstatcache(bool $clear_realpath_cache = false, string $filename = ''): void {}

/**
 * Returns the current process title
 * @return ?string Return a string with the current process title or `null` on error.
 * @link https://www.php.net/manual/en/function.cli-get-process-title.php
 */
function cli_get_process_title(): ?string {}

/**
 * Sets the process title
 * @param string $title The new title.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.cli-set-process-title.php
 */
function cli_set_process_title(string $title): bool {}

/**
 * Close directory handle
 * @param mixed $dir_handle A directory handle `resource` previously opened with `opendir`. If
 *     `dir_handle` is `null` the last handle opened using `opendir` will be used.
 * @link https://www.php.net/manual/en/function.closedir.php
 */
function closedir($dir_handle = NULL): void {}

/**
 * Close connection to system logger
 * @link https://www.php.net/manual/en/function.closelog.php
 */
function closelog(): true {}

/**
 * Create array containing variables and their values
 * @param mixed $var_name `compact` takes a variable number of parameters. Each parameter can be
 *     either a string containing the name of the variable, or an array of variable names. The array
 *     can contain other arrays of variable names inside it; `compact` handles it recursively.
 * @return array Returns the output array with all the variables added to it.
 * @link https://www.php.net/manual/en/function.compact.php
 */
function compact($var_name, ...$var_names): array {}

/**
 * Check whether client disconnected
 * @return int Returns 1 if client disconnected, 0 otherwise.
 * @link https://www.php.net/manual/en/function.connection-aborted.php
 */
function connection_aborted(): int {}

/**
 * Returns connection status bitfield
 * @return int Returns the connection status bitfield, which can be used against the
 *     `CONNECTION_*` constants to determine the connection status.
 * @link https://www.php.net/manual/en/function.connection-status.php
 */
function connection_status(): int {}

/**
 * Returns the value of a constant
 * @param string $name The constant name.
 * @return mixed Returns the value of the constant.
 * @link https://www.php.net/manual/en/function.constant.php
 */
function constant(string $name): mixed {}

/**
 * Decode a uuencoded string
 * @param string $string The uuencoded data.
 * @return string|false Returns the decoded data as a string Returns false on failure..
 * @link https://www.php.net/manual/en/function.convert-uudecode.php
 */
function convert_uudecode(string $string): string|false {}

/**
 * Uuencode a string
 * @param string $string The data to be encoded.
 * @return string Returns the uuencoded data.
 * @link https://www.php.net/manual/en/function.convert-uuencode.php
 */
function convert_uuencode(string $string): string {}

/**
 * Copies file
 * @param string $from Path to the source file.
 * @param string $to The destination path. If `to` is a URL, the copy operation may fail if the
 *     wrapper does not support overwriting of existing files.
 * @param mixed $context A valid context resource created with `stream_context_create`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.copy.php
 */
function copy(string $from, string $to, $context = NULL): bool {}

/**
 * Cosine
 * @param float $num An angle in radians
 * @return float The cosine of `num`
 * @link https://www.php.net/manual/en/function.cos.php
 */
function cos(float $num): float {}

/**
 * Hyperbolic cosine
 * @param float $num The argument to process
 * @return float The hyperbolic cosine of `num`
 * @link https://www.php.net/manual/en/function.cosh.php
 */
function cosh(float $num): float {}

/**
 * Count the elements of an array or an object implementing `Countable`.
 * @param Countable|array $value An array or Countable object.
 * @param int $mode If the optional `mode` parameter is set to `COUNT_RECURSIVE` (or 1), `count`
 *     will recursively count the array. This is particularly useful for counting all the elements of
 *     a multidimensional array.
 * @return int Returns the number of elements in `value`. Prior to PHP 8.0.0, if the parameter was
 *     neither an `array` nor an `object` that implements the Countable interface, `1` would be
 *     returned, unless `value` was `null`, in which case `0` would be returned.
 * @link https://www.php.net/manual/en/function.count.php
 */
function count(Countable|array $value, int $mode = COUNT_NORMAL): int {}

/**
 * Return information about characters used in a string
 * @param string $string The examined string.
 * @param int $mode See return values.
 * @return array|string Depending on `mode` `count_chars` returns one of the following: 0 - an
 *     array with the byte-value as key and the frequency of every byte as value. 1 - same as 0 but
 *     only byte-values with a frequency greater than zero are listed. 2 - same as 0 but only
 *     byte-values with a frequency equal to zero are listed.
 * @link https://www.php.net/manual/en/function.count-chars.php
 */
function count_chars(string $string, int $mode = 0): array|string {}

/**
 * Calculates the crc32 polynomial of a string
 * @param string $string The data.
 * @return int Returns the crc32 checksum of `string` as an integer.
 * @link https://www.php.net/manual/en/function.crc32.php
 */
function crc32(string $string): int {}

/**
 * One-way string hashing
 * @param string $string The string to be hashed.
 * @param string $salt A salt string to base the hashing on. If not provided, the behaviour is
 *     defined by the algorithm implementation and can lead to unexpected results.
 * @return string Returns the hashed string or a string that is shorter than 13 characters and is
 *     guaranteed to differ from the salt on failure.
 * @link https://www.php.net/manual/en/function.crypt.php
 */
function crypt(string $string, string $salt): string {}

/**
 * Return the current element in an array
 * @param object|array $array The array.
 * @return mixed The `current` function simply returns the value of the array element that's
 *     currently being pointed to by the internal pointer. It does not move the pointer in any way. If
 *     the internal pointer points beyond the end of the elements list or the array is empty,
 *     `current` returns `false`.
 * @link https://www.php.net/manual/en/function.current.php
 */
function current(object|array $array): mixed {}

/**
 * Dumps a string representation of an internal zval structure to output
 * @param mixed $value The variable or value to dump.
 * @param mixed $values Further variables or values to dump.
 * @link https://www.php.net/manual/en/function.debug-zval-dump.php
 */
function debug_zval_dump(mixed $value, mixed ...$values): void {}

/**
 * Decimal to binary
 * @param int $num Decimal value to convert
 * @return string Binary string representation of `num`
 * @link https://www.php.net/manual/en/function.decbin.php
 */
function decbin(int $num): string {}

/**
 * Decimal to hexadecimal
 * @param int $num The decimal value to convert.
 * @return string Hexadecimal string representation of `num`.
 * @link https://www.php.net/manual/en/function.dechex.php
 */
function dechex(int $num): string {}

/**
 * Decimal to octal
 * @param int $num Decimal value to convert
 * @return string Octal string representation of `num`
 * @link https://www.php.net/manual/en/function.decoct.php
 */
function decoct(int $num): string {}

/**
 * Converts the number in degrees to the radian equivalent
 * @param float $num Angular value in degrees
 * @return float The radian equivalent of `num`
 * @link https://www.php.net/manual/en/function.deg2rad.php
 */
function deg2rad(float $num): float {}

/**
 * Return an instance of the Directory class
 * @param string $directory Directory to open
 * @return Directory|false Returns an instance of `Directory`, or `false` in case of error.
 * @link https://www.php.net/manual/en/function.dir.php
 */
function dir(string $directory, $context = NULL): Directory|false {}

/**
 * Returns a parent directory's path
 * @param string $path A path.
 * @param int $levels The number of parent directories to go up.
 * @return string Returns the path of a parent directory. If there are no slashes in `path`, a dot
 *     ('`.`') is returned, indicating the current directory. Otherwise, the returned string is `path`
 *     with any trailing `/component` removed.
 * @link https://www.php.net/manual/en/function.dirname.php
 */
function dirname(string $path, int $levels = 1): string {}

/**
 * Returns available space on filesystem or disk partition
 * @param string $directory A directory of the filesystem or disk partition.
 * @return float|false Returns the number of available bytes as a float Returns false on failure..
 * @link https://www.php.net/manual/en/function.disk-free-space.php
 */
function disk_free_space(string $directory): float|false {}

/**
 * Returns the total size of a filesystem or disk partition
 * @param string $directory A directory of the filesystem or disk partition.
 * @return float|false Returns the total number of bytes as a float Returns false on failure..
 * @link https://www.php.net/manual/en/function.disk-total-space.php
 */
function disk_total_space(string $directory): float|false {}

/**
 * `disk_free_space`
 * @link https://www.php.net/manual/en/function.diskfreespace.php
 */
function diskfreespace(string $directory): float|false {}

/**
 * Loads a PHP extension at runtime
 * @param string $extension_filename This parameter is only the filename of the extension to load
 *     which also depends on your platform. For example, the sockets extension (if compiled as a
 *     shared module, not the default!) would be called sockets.so on Unix platforms whereas it is
 *     called php_sockets.dll on the Windows platform.
 * @return bool Returns true on success or false on failure. If the functionality of loading
 *     modules is not available or has been disabled (by setting enable_dl off in ) an `E_WARNING` is
 *     emitted and `false` is returned.
 * @link https://www.php.net/manual/en/function.dl.php
 */
function dl(string $extension_filename): bool {}

/**
 * `checkdnsrr`
 * @link https://www.php.net/manual/en/function.dns-check-record.php
 */
function dns_check_record(string $hostname, string $type = 'MX'): bool {}

/**
 * `getmxrr`
 * @link https://www.php.net/manual/en/function.dns-get-mx.php
 */
function dns_get_mx(string $hostname, &$hosts, &$weights = NULL): bool {}

/**
 * Fetch DNS Resource Records associated with a hostname
 * @param string $hostname `hostname` should be a valid DNS hostname such as "`www.example.com`".
 *     Reverse lookups can be generated using `in-addr.arpa` notation, but `gethostbyaddr` is more
 *     suitable for the majority of reverse lookups.
 * @param int $type By default, `dns_get_record` will search for any resource records associated
 *     with `hostname`. To limit the query, use one of the `DNS_*` constants.
 * @param mixed $authoritative_name_servers Passed by reference and, if given, will be populated
 *     with Resource Records for the Authoritative Name Servers.
 * @param mixed $additional_records Passed by reference and, if given, will be populated with any
 *     Additional Records.
 * @param bool $raw The `type` will be interpreted as a raw DNS type ID (the `DNS_*` constants
 *     cannot be used). The return value will contain a `data` key, which needs to be manually parsed.
 * @return array|false This function returns an array of associative arrays, Returns false on
 *     failure.. Each associative array contains at minimum the following keys: Basic DNS attributes
 *     Attribute Meaning host The record in the DNS namespace to which the rest of the associated data
 *     refers.
 * @link https://www.php.net/manual/en/function.dns-get-record.php
 */
function dns_get_record(string $hostname, int $type = DNS_ANY, &$authoritative_name_servers = NULL, &$additional_records = NULL, bool $raw = false): array|false {}

/**
 * `floatval`
 * @link https://www.php.net/manual/en/function.doubleval.php
 */
function doubleval(mixed $value): float {}

/**
 * Set the internal pointer of an array to its last element
 * @param object|array $array The array. This array is passed by reference because it is modified
 *     by the function. This means you must pass it a real variable and not a function returning an
 *     array because only actual variables may be passed by reference.
 * @return mixed Returns the value of the last element or `false` for empty array.
 * @link https://www.php.net/manual/en/function.end.php
 */
function end(object|array &$array): mixed {}

/**
 * Clear the most recent error
 * @return void Clears the most recent errors, making it unable to be retrieved with
 *     `error_get_last`.
 * @link https://www.php.net/manual/en/function.error-clear-last.php
 */
function error_clear_last(): void {}

/**
 * Get the last occurred error
 * @return ?array Returns an associative array describing the last error with keys "type",
 *     "message", "file" and "line". If the error has been caused by a PHP internal function then the
 *     "message" begins with its name. Returns `null` if there hasn't been an error yet.
 * @link https://www.php.net/manual/en/function.error-get-last.php
 */
function error_get_last(): ?array {}

/**
 * Send an error message to the defined error handling routines
 * @param string $message The error message that should be logged.
 * @param int $message_type Says where the error should go. The possible message types are as
 *     follows:
 * @param ?string $destination The destination. Its meaning depends on the `message_type`
 *     parameter as described above.
 * @param ?string $additional_headers The extra headers. It's used when the `message_type`
 *     parameter is set to `1`. This message type uses the same internal function as `mail` does.
 * @return bool Returns true on success or false on failure. If `message_type` is zero, this
 *     function always returns `true`, regardless of whether the error could be logged or not.
 * @link https://www.php.net/manual/en/function.error-log.php
 */
function error_log(string $message, int $message_type = 0, ?string $destination = NULL, ?string $additional_headers = NULL): bool {}

/**
 * Escape a string to be used as a shell argument
 * @param string $arg The argument that will be escaped.
 * @return string The escaped string.
 * @link https://www.php.net/manual/en/function.escapeshellarg.php
 */
function escapeshellarg(string $arg): string {}

/**
 * Escape shell metacharacters
 * @param string $command The command that will be escaped.
 * @return string The escaped string.
 * @link https://www.php.net/manual/en/function.escapeshellcmd.php
 */
function escapeshellcmd(string $command): string {}

/**
 * Execute an external program
 * @param string $command The command that will be executed.
 * @param mixed $output If the `output` argument is present, then the specified array will be
 *     filled with every line of output from the command. Trailing whitespace, such as `\n`, is not
 *     included in this array. Note that if the array already contains some elements, `exec` will
 *     append to the end of the array.
 * @param mixed $result_code If the `result_code` argument is present along with the `output`
 *     argument, then the return status of the executed command will be written to this variable.
 * @return string|false The last line from the result of the command. If you need to execute a
 *     command and have all the data from the command passed directly back without any interference,
 *     use the `passthru` function.
 * @link https://www.php.net/manual/en/function.exec.php
 */
function exec(string $command, &$output = NULL, &$result_code = NULL): string|false {}

/**
 * Calculates the exponent of `e`
 * @param float $num The argument to process
 * @return float 'e' raised to the power of `num`
 * @link https://www.php.net/manual/en/function.exp.php
 */
function exp(float $num): float {}

/**
 * Split a string by a string
 * @param string $separator The boundary string.
 * @param string $string The input string.
 * @param int $limit If `limit` is set and positive, the returned array will contain a maximum of
 *     `limit` elements with the last element containing the rest of `string`.
 * @return array Returns an `array` of `string`s created by splitting the `string` parameter on
 *     boundaries formed by the `separator`.
 * @link https://www.php.net/manual/en/function.explode.php
 */
function explode(string $separator, string $string, int $limit = PHP_INT_MAX): array {}

/**
 * Returns `exp($num) - 1`, computed in a way that is accurate even when the value of number is
 *     close to zero
 * @param float $num The argument to process
 * @return float `e` to the power of `num`, minus one.
 * @link https://www.php.net/manual/en/function.expm1.php
 */
function expm1(float $num): float {}

/**
 * Import variables into the current symbol table from an array
 * @param array $array An associative array. This function treats keys as variable names and
 *     values as variable values. For each key/value pair it will create a variable in the current
 *     symbol table, subject to `flags` and `prefix` parameters.
 * @param int $flags The way invalid/numeric keys and collisions are treated is determined by the
 *     extraction `flags`. It can be one of the following values: `EXTR_OVERWRITE` If there is a
 *     collision, overwrite the existing variable. `EXTR_SKIP` If there is a collision, don't
 *     overwrite the existing variable.
 * @param string $prefix Note that `prefix` is only required if `flags` is `EXTR_PREFIX_SAME`,
 *     `EXTR_PREFIX_ALL`, `EXTR_PREFIX_INVALID` or `EXTR_PREFIX_IF_EXISTS`. If the prefixed result is
 *     not a valid variable name, it is not imported into the symbol table. Prefixes are automatically
 *     separated from the array key by an underscore character.
 * @return int Returns the number of variables successfully imported into the symbol table.
 * @link https://www.php.net/manual/en/function.extract.php
 */
function extract(array &$array, int $flags = EXTR_OVERWRITE, string $prefix = ''): int {}

/**
 * Closes an open file pointer
 * @param mixed $stream The file pointer must be valid, and must point to a file successfully
 *     opened by `fopen` or `fsockopen`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.fclose.php
 */
function fclose($stream): bool {}

/**
 * Synchronizes data (but not meta-data) to the file
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.fdatasync.php
 */
function fdatasync($stream): bool {}

/**
 * Divides two numbers, according to IEEE 754
 * @param float $num1 The dividend (numerator)
 * @param float $num2 The divisor
 * @return float The floating point result of `num1`/`num2`
 * @link https://www.php.net/manual/en/function.fdiv.php
 */
function fdiv(float $num1, float $num2): float {}

/**
 * Tests for end-of-file on a file pointer
 * @return bool Returns `true` if the file pointer is at EOF or an error occurs (including socket
 *     timeout); otherwise returns `false`.
 * @link https://www.php.net/manual/en/function.feof.php
 */
function feof($stream): bool {}

/**
 * Flushes the output to a file
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.fflush.php
 */
function fflush($stream): bool {}

/**
 * Gets character from file pointer
 * @return string|false Returns a string containing a single character read from the file pointed
 *     to by `stream`. Returns `false` on EOF.
 * @link https://www.php.net/manual/en/function.fgetc.php
 */
function fgetc($stream): string|false {}

/**
 * Gets line from file pointer and parse for CSV fields
 * @param mixed $stream A valid file pointer to a file successfully opened by `fopen`, `popen`, or
 *     `fsockopen`.
 * @param ?int $length Must be greater than the longest line (in characters) to be found in the
 *     CSV file (allowing for trailing line-end characters). Otherwise the line is split in chunks of
 *     `length` characters, unless the split would occur inside an enclosure.
 * @param string $separator The `separator` parameter sets the field separator. It must be a
 *     single byte character.
 * @param string $enclosure The `enclosure` parameter sets the field enclosure character. It must
 *     be a single byte character.
 * @param string $escape The `escape` parameter sets the escape character. It must be a single
 *     byte character or the empty string. The empty string (`""`) disables the proprietary escape
 *     mechanism.
 * @return array|false Returns an indexed array containing the fields read on success, Returns
 *     false on failure..
 * @link https://www.php.net/manual/en/function.fgetcsv.php
 */
function fgetcsv($stream, ?int $length = NULL, string $separator = ',', string $enclosure = '"', string $escape = '\\'): array|false {}

/**
 * Gets line from file pointer
 * @param ?int $length Reading ends when `length` - 1 bytes have been read, or a newline (which is
 *     included in the return value), or an EOF (whichever comes first). If no length is specified, it
 *     will keep reading from the stream until it reaches the end of the line.
 * @return string|false Returns a string of up to `length` - 1 bytes read from the file pointed to
 *     by `stream`. If there is no more data to read in the file pointer, then `false` is returned.
 * @link https://www.php.net/manual/en/function.fgets.php
 */
function fgets($stream, ?int $length = NULL): string|false {}

/**
 * Reads entire file into an array
 * @param string $filename Path to the file.
 * @param int $flags The optional parameter `flags` can be one, or more, of the following
 *     constants: `FILE_USE_INCLUDE_PATH` Search for the file in the include_path.
 *     `FILE_IGNORE_NEW_LINES` Omit newline at the end of each array element. `FILE_SKIP_EMPTY_LINES`
 *     Skip empty lines. `FILE_NO_DEFAULT_CONTEXT` Don't use the default context.
 * @return array|false Returns the file in an array. Each element of the array corresponds to a
 *     line in the file, with the newline still attached. Upon failure, `file` returns `false`.
 * @link https://www.php.net/manual/en/function.file.php
 */
function file(string $filename, int $flags = 0, $context = NULL): array|false {}

/**
 * Checks whether a file or directory exists
 * @param string $filename Path to the file or directory.
 * @return bool Returns `true` if the file or directory specified by `filename` exists; `false`
 *     otherwise.
 * @link https://www.php.net/manual/en/function.file-exists.php
 */
function file_exists(string $filename): bool {}

/**
 * Read a file into a string. Check for failure with `=== false` to distinguish an empty file.
 * @param string $filename Name of the file to read.
 * @param mixed $context A valid context resource created with `stream_context_create`. If you
 *     don't need to use a custom context, you can skip this parameter by `null`.
 * @param int $offset The offset where the reading starts on the original stream. Negative offsets
 *     count from the end of the stream.
 * @param ?int $length Maximum length of data read. The default is to read until end of file is
 *     reached. Note that this parameter is applied to the stream processed by the filters.
 * @return string|false The function returns the read data Returns false on failure..
 * @link https://www.php.net/manual/en/function.file-get-contents.php
 */
function file_get_contents(string $filename, bool $use_include_path = false, $context = NULL, int $offset = 0, ?int $length = NULL): string|false {}

/**
 * Write data to a file
 * @param string $filename Path to the file where to write the data.
 * @param mixed $data The data to write. Can be either a `string`, an `array` or a `stream`
 *     resource.
 * @param int $flags The value of `flags` can be any combination of the following flags, joined
 *     with the binary OR (`|`) operator.
 * @param mixed $context A valid context resource created with `stream_context_create`.
 * @return int|false This function returns the number of bytes that were written to the file, or
 *     `false` on failure.
 * @link https://www.php.net/manual/en/function.file-put-contents.php
 */
function file_put_contents(string $filename, mixed $data, int $flags = 0, $context = NULL): int|false {}

/**
 * Gets last access time of file
 * @param string $filename Path to the file.
 * @return int|false Returns the time the file was last accessed, Returns false on failure.. The
 *     time is returned as a Unix timestamp.
 * @link https://www.php.net/manual/en/function.fileatime.php
 */
function fileatime(string $filename): int|false {}

/**
 * Gets inode change time of file
 * @param string $filename Path to the file.
 * @return int|false Returns the time the file was last changed, Returns false on failure.. The
 *     time is returned as a Unix timestamp.
 * @link https://www.php.net/manual/en/function.filectime.php
 */
function filectime(string $filename): int|false {}

/**
 * Gets file group
 * @param string $filename Path to the file.
 * @return int|false Returns the group ID of the file, or `false` if an error occurs. The group ID
 *     is returned in numerical format, use `posix_getgrgid` to resolve it to a group name. Upon
 *     failure, `false` is returned.
 * @link https://www.php.net/manual/en/function.filegroup.php
 */
function filegroup(string $filename): int|false {}

/**
 * Gets file inode
 * @param string $filename Path to the file.
 * @return int|false Returns the inode number of the file, Returns false on failure..
 * @link https://www.php.net/manual/en/function.fileinode.php
 */
function fileinode(string $filename): int|false {}

/**
 * Gets file modification time
 * @param string $filename Path to the file.
 * @return int|false Returns the time the file was last modified, Returns false on failure.. The
 *     time is returned as a Unix timestamp, which is suitable for the `date` function.
 * @link https://www.php.net/manual/en/function.filemtime.php
 */
function filemtime(string $filename): int|false {}

/**
 * Gets file owner
 * @param string $filename Path to the file.
 * @return int|false Returns the user ID of the owner of the file, Returns false on failure.. The
 *     user ID is returned in numerical format, use `posix_getpwuid` to resolve it to a username.
 * @link https://www.php.net/manual/en/function.fileowner.php
 */
function fileowner(string $filename): int|false {}

/**
 * Gets file permissions
 * @param string $filename Path to the file.
 * @return int|false Returns the file's permissions as a numeric mode. Lower bits of this mode are
 *     the same as the permissions expected by `chmod`, however on most platforms the return value
 *     will also include information on the type of file given as `filename`.
 * @link https://www.php.net/manual/en/function.fileperms.php
 */
function fileperms(string $filename): int|false {}

/**
 * Gets file size
 * @param string $filename Path to the file.
 * @return int|false Returns the size of the file in bytes, or `false` (and generates an error of
 *     level `E_WARNING`) in case of an error.
 * @link https://www.php.net/manual/en/function.filesize.php
 */
function filesize(string $filename): int|false {}

/**
 * Gets file type
 * @param string $filename Path to the file.
 * @return string|false Returns the type of the file. Possible values are fifo, char, dir, block,
 *     link, file, socket and unknown.
 * @link https://www.php.net/manual/en/function.filetype.php
 */
function filetype(string $filename): string|false {}

/**
 * Get float value of a variable
 * @param mixed $value May be any scalar type. `floatval` should not be used on objects, as doing
 *     so will emit an `E_WARNING` level error and return 1.
 * @return float The float value of the given variable. Empty arrays return 0, non-empty arrays
 *     return 1.
 * @link https://www.php.net/manual/en/function.floatval.php
 */
function floatval(mixed $value): float {}

/**
 * Portable advisory file locking
 * @param int $operation `operation` is one of the following: `LOCK_SH` to acquire a shared lock
 *     (reader). `LOCK_EX` to acquire an exclusive lock (writer). `LOCK_UN` to release a lock (shared
 *     or exclusive).
 * @param mixed $would_block The optional third argument is set to 1 if the lock would block
 *     (EWOULDBLOCK errno condition).
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.flock.php
 */
function flock($stream, int $operation, &$would_block = NULL): bool {}

/**
 * Round fractions down
 * @param int|float $num The numeric value to round
 * @return float `num` rounded to the next lowest integer. The return value of `floor` is still of
 *     type `float`.
 * @link https://www.php.net/manual/en/function.floor.php
 */
function floor(int|float $num): float {}

/**
 * Flush system output buffer
 * @link https://www.php.net/manual/en/function.flush.php
 */
function flush(): void {}

/**
 * Returns the floating point remainder (modulo) of the division of the arguments
 * @param float $num1 The dividend
 * @param float $num2 The divisor
 * @return float The floating point remainder of `num1`/`num2`. `NAN` (`float`) if the second
 *     argument is 0.
 * @link https://www.php.net/manual/en/function.fmod.php
 */
function fmod(float $num1, float $num2): float {}

/**
 * Match filename against a pattern
 * @param string $pattern The `pattern` to match against. Usually, the `pattern` will contain
 *     wildcards like `'?'` and `'*'`. Wildcards to be used in `pattern` parameter Wildcard `?`
 *     Question mark will match any single character. For example, pattern `"file?.txt"` will match
 *     `"file1.txt"` and `"fileA.txt"`, but will not match `"file10.txt"`.
 * @param string $filename The tested string. This function is especially useful for filenames,
 *     but may also be used on regular strings.
 * @param int $flags The value of `flags` can be any combination of the following flags, joined
 *     with the binary OR (|) operator. A list of possible flags for `fnmatch` `Flag` Description
 *     `FNM_NOESCAPE` Disable backslash escaping. `FNM_PATHNAME` Slash in string only matches slash in
 *     the given pattern.
 * @return bool Returns `true` if there is a match, `false` otherwise.
 * @link https://www.php.net/manual/en/function.fnmatch.php
 */
function fnmatch(string $pattern, string $filename, int $flags = 0): bool {}

/**
 * Opens file or URL
 * @param string $filename If `filename` is of the form "scheme://...", it is assumed to be a URL
 *     and PHP will search for a protocol handler (also known as a wrapper) for that scheme.
 * @param string $mode The `mode` parameter specifies the type of access you require to the
 *     stream. It may be any of the following: A list of possible modes for `fopen` using `mode`
 *     `mode` Description `'r'` Open for reading only; place the file pointer at the beginning of the
 *     file.
 * @param bool $use_include_path The optional third `use_include_path` parameter can be set to
 *     `true` if you want to search for the file in the include_path, too.
 * @return mixed Returns a file pointer resource on success, Returns false on failure.
 * @link https://www.php.net/manual/en/function.fopen.php
 */
function fopen(string $filename, string $mode, bool $use_include_path = false, $context = NULL) {}

/**
 * Call a callback while preserving the current called class
 * @param callable $callback The function or method to be called. This parameter may be an array,
 *     with the name of the class, and the method, or a string, with a function name.
 * @param mixed $args Zero or more parameters to be passed to the callback.
 * @return mixed Returns the function result, or `false` on error.
 * @link https://www.php.net/manual/en/function.forward-static-call.php
 */
function forward_static_call(callable $callback, mixed ...$args): mixed {}

/**
 * Call a callback with an array of parameters, preserving the current called class
 * @param callable $callback The function or method to be called. This parameter may be an
 *     `array`, with the name of the class, and the method, or a `string`, with a function name.
 * @param array $args The parameters to be passed to the callback, as an array.
 * @return mixed Returns the function result, or `false` on error.
 * @link https://www.php.net/manual/en/function.forward-static-call-array.php
 */
function forward_static_call_array(callable $callback, array $args): mixed {}

/**
 * Output all remaining data on a file pointer
 * @return int Returns the number of characters read from `stream` and passed through to the
 *     output.
 * @link https://www.php.net/manual/en/function.fpassthru.php
 */
function fpassthru($stream): int {}

/**
 * Raise one number to the power of another, according to IEEE 754
 * @param float $num The base to use.
 * @param float $exponent The exponent.
 * @return float Returns a `float` corresponding to `$num$exponent`.
 * @link https://www.php.net/manual/en/function.fpow.php
 */
function fpow(float $num, float $exponent): float {}

/**
 * Write a formatted string to a stream
 * @return int Returns the length of the string written.
 * @link https://www.php.net/manual/en/function.fprintf.php
 */
function fprintf($stream, string $format, mixed ...$values): int {}

/**
 * Format line as CSV and write to file pointer
 * @param array $fields An array of `string`s.
 * @param string $eol The optional `eol` parameter sets a custom End of Line sequence.
 * @return int|false Returns the length of the written string Returns false on failure..
 * @link https://www.php.net/manual/en/function.fputcsv.php
 */
function fputcsv($stream, array $fields, string $separator = ',', string $enclosure = '"', string $escape = '\\', string $eol = '
'): int|false {}

/**
 * `fwrite`
 * @link https://www.php.net/manual/en/function.fputs.php
 */
function fputs($stream, string $data, ?int $length = NULL): int|false {}

/**
 * Binary-safe file read
 * @param int $length Up to `length` number of bytes read.
 * @return string|false Returns the read string Returns false on failure..
 * @link https://www.php.net/manual/en/function.fread.php
 */
function fread($stream, int $length): string|false {}

/**
 * Parses input from a file according to a format
 * @param mixed $vars The optional assigned values.
 * @return array|int|false|null If only two parameters were passed to this function, the values
 *     parsed will be returned as an `array`. Otherwise, if optional parameters are passed, the
 *     function will return the number of assigned values. The optional parameters must be passed by
 *     reference.
 * @link https://www.php.net/manual/en/function.fscanf.php
 */
function fscanf($stream, string $format, mixed &...$vars): array|int|false|null {}

/**
 * Seeks on a file pointer
 * @param int $offset The offset.
 * @param int $whence `whence` values are: `SEEK_SET` - Set position equal to `offset` bytes from
 *     the start of the file. `SEEK_CUR` - Set position to current location plus `offset` bytes.
 *     `SEEK_END` - Set position to end-of-file plus `offset` bytes.
 * @return int Upon success, returns `0`; otherwise, returns `-1`.
 * @link https://www.php.net/manual/en/function.fseek.php
 */
function fseek($stream, int $offset, int $whence = SEEK_SET): int {}

/**
 * Open Internet or Unix domain socket connection
 * @param string $hostname If OpenSSL support is installed, you may prefix the `hostname` with
 *     either `ssl://` or `tls://` to use an SSL or TLS client connection over TCP/IP to connect to
 *     the remote host.
 * @param int $port The port number. This can be omitted and skipped with `-1` for transports that
 *     do not use ports, such as `unix://`.
 * @param mixed $error_code If provided, holds the system level error number that occurred in the
 *     system-level `connect()` call.
 * @param mixed $error_message The error message as a string.
 * @param ?float $timeout The connection timeout, in seconds. When `null`, the
 *     default_socket_timeout setting is used.
 * @return mixed `fsockopen` returns a file pointer which may be used together with the other file
 *     functions (such as `fgets`, `fgetss`, `fwrite`, `fclose`, and `feof`). If the call fails, it
 *     will return `false`
 * @link https://www.php.net/manual/en/function.fsockopen.php
 */
function fsockopen(string $hostname, int $port = -1, &$error_code = NULL, &$error_message = NULL, ?float $timeout = NULL) {}

/**
 * Gets information about a file using an open file pointer
 * @return array|false Returns an array with the statistics of the file; the format of the array
 *     is described in detail on the `stat` manual page. Returns `false` on failure.
 * @link https://www.php.net/manual/en/function.fstat.php
 */
function fstat($stream): array|false {}

/**
 * Synchronizes changes to the file (including meta-data)
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.fsync.php
 */
function fsync($stream): bool {}

/**
 * Returns the current position of the file read/write pointer
 * @param mixed $stream The file pointer must be valid, and must point to a file successfully
 *     opened by `fopen` or `popen`. `ftell` gives undefined results for append-only streams (opened
 *     with "a" flag).
 * @return int|false Returns the position of the file pointer referenced by `stream` as an
 *     integer; i.e., its offset into the file stream.
 * @link https://www.php.net/manual/en/function.ftell.php
 */
function ftell($stream): int|false {}

/**
 * Convert a pathname and a project identifier to a System V IPC key
 * @param string $filename Path to an accessible file.
 * @param string $project_id Project identifier. This must be a one character string.
 * @return int On success the return value will be the created key value, otherwise `-1` is
 *     returned.
 * @link https://www.php.net/manual/en/function.ftok.php
 */
function ftok(string $filename, string $project_id): int {}

/**
 * Truncates a file to a given length
 * @param mixed $stream The file pointer.
 * @param int $size The size to truncate to.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.ftruncate.php
 */
function ftruncate($stream, int $size): bool {}

/**
 * Binary-safe file write
 * @param string $data The string that is to be written.
 * @param ?int $length If `length` is an `integer`, writing will stop after `length` bytes have
 *     been written or the end of `data` is reached, whichever comes first.
 * @return int|false `fwrite` returns the number of bytes written, Returns false on failure..
 * @link https://www.php.net/manual/en/function.fwrite.php
 */
function fwrite($stream, string $data, ?int $length = NULL): int|false {}

/**
 * Tells what the user's browser is capable of
 * @param ?string $user_agent The User Agent to be analyzed. By default, the value of HTTP
 *     User-Agent header is used; however, you can alter this (i.e., look up another browser's info)
 *     by passing this parameter.
 * @param bool $return_array If set to `true`, this function will return an `array` instead of an
 *     `object`.
 * @return object|array|false The information is returned in an object or an array which will
 *     contain various data elements representing, for instance, the browser's major and minor version
 *     numbers and ID string; `true`/`false` values for features such as frames, JavaScript, and
 *     cookies; and so forth.
 * @link https://www.php.net/manual/en/function.get-browser.php
 */
function get_browser(?string $user_agent = NULL, bool $return_array = false): object|array|false {}

/**
 * Gets the value of a PHP configuration option
 * @param string $option The configuration option name.
 * @return array|string|false Returns the current value of the PHP configuration variable
 *     specified by `option`, or `false` if an error occurs.
 * @link https://www.php.net/manual/en/function.get-cfg-var.php
 */
function get_cfg_var(string $option): array|string|false {}

/**
 * Gets the name of the owner of the current PHP script
 * @return string Returns the username of the script owner, or an empty string if PHP cannot
 *     determine it. For example, code run with php -r has no script file.
 * @link https://www.php.net/manual/en/function.get-current-user.php
 */
function get_current_user(): string {}

/**
 * Gets the type name of a variable in a way that is suitable for debugging
 * @param mixed $value The variable being type checked.
 * @link https://www.php.net/manual/en/function.get-debug-type.php
 */
function get_debug_type(mixed $value): string {}

/**
 * Fetches all the headers sent by the server in response to an HTTP request
 * @param string $url The target URL.
 * @param bool $associative If the optional `associative` parameter is set to true, `get_headers`
 *     parses the response and sets the array's keys.
 * @param mixed $context A valid context resource created with `stream_context_create`, or `null`
 *     to use the default context.
 * @return array|false Returns an indexed or associative array with the headers, or `false` on
 *     failure.
 * @link https://www.php.net/manual/en/function.get-headers.php
 */
function get_headers(string $url, bool $associative = false, $context = NULL): array|false {}

/**
 * Returns the translation table used by `htmlspecialchars` and `htmlentities`
 * @param int $table Which table to return. Either `HTML_ENTITIES` or `HTML_SPECIALCHARS`.
 * @param int $flags A bitmask of one or more of the following flags, which specify which quotes
 *     the table will contain as well as which document type the table is for. The default is
 *     `ENT_QUOTES | ENT_SUBSTITUTE | ENT_HTML401`.
 * @param string $encoding Encoding to use. If omitted, the default value for this argument is
 *     UTF-8.
 * @return array Returns the translation table as an array, with the original characters as keys
 *     and entities as values.
 * @link https://www.php.net/manual/en/function.get-html-translation-table.php
 */
function get_html_translation_table(int $table = HTML_SPECIALCHARS, int $flags = 11, string $encoding = 'UTF-8'): array {}

/**
 * Gets the current include_path configuration option
 * @return string|false Returns the path, as a string, Returns false on failure..
 * @link https://www.php.net/manual/en/function.get-include-path.php
 */
function get_include_path(): string|false {}

/**
 * Extracts all meta tag content attributes from a file and returns an array
 * @param string $filename The path to the HTML file, as a string. This can be a local file or an
 *     URL.
 * @param bool $use_include_path Setting `use_include_path` to `true` will result in PHP trying to
 *     open the file along the standard include path as per the include_path directive. This is used
 *     for local files, not URLs.
 * @return array|false Returns an array with all the parsed meta tags.
 * @link https://www.php.net/manual/en/function.get-meta-tags.php
 */
function get_meta_tags(string $filename, bool $use_include_path = false): array|false {}

/**
 * Gets the current working directory
 * @return string|false Returns the current working directory on success, or `false` on failure.
 * @link https://www.php.net/manual/en/function.getcwd.php
 */
function getcwd(): string|false {}

/**
 * Gets the value of a single or all environment variables
 * @param ?string $name The variable name as a `string` or `null`.
 * @param bool $local_only When set to `true`, only local environment variables are returned, set
 *     by the operating system or putenv. It only has an effect when `name` is a `string`.
 * @return array|string|false Returns the value of the environment variable `name`, or `false` if
 *     the environment variable `name` does not exist. If `name` is `null`, all environment variables
 *     are returned as an associative `array`.
 * @link https://www.php.net/manual/en/function.getenv.php
 */
function getenv(?string $name = NULL, bool $local_only = false): array|string|false {}

/**
 * Get the Internet host name corresponding to a given IP address
 * @param string $ip The host IP address.
 * @return string|false Returns the host name on success, the unmodified `ip` on failure, or
 *     `false` on malformed input.
 * @link https://www.php.net/manual/en/function.gethostbyaddr.php
 */
function gethostbyaddr(string $ip): string|false {}

/**
 * Get the IPv4 address corresponding to a given Internet host name
 * @param string $hostname The host name.
 * @return string Returns the IPv4 address or a string containing the unmodified `hostname` on
 *     failure.
 * @link https://www.php.net/manual/en/function.gethostbyname.php
 */
function gethostbyname(string $hostname): string {}

/**
 * Get a list of IPv4 addresses corresponding to a given Internet host name
 * @param string $hostname The host name.
 * @return array|false Returns an array of IPv4 addresses or `false` if `hostname` could not be
 *     resolved.
 * @link https://www.php.net/manual/en/function.gethostbynamel.php
 */
function gethostbynamel(string $hostname): array|false {}

/**
 * Gets the host name
 * @return string|false Returns a string with the hostname on success, otherwise `false` is
 *     returned.
 * @link https://www.php.net/manual/en/function.gethostname.php
 */
function gethostname(): string|false {}

/**
 * Get the size of an image
 * @param string $filename This parameter specifies the file you wish to retrieve information
 *     about. It can reference a local file or (configuration permitting) a remote file using one of
 *     the supported streams.
 * @param mixed $image_info This optional parameter allows you to extract some extended
 *     information from the image file. Currently, this will return the different JPG APP markers as
 *     an associative array. Some programs use these APP markers to embed text information in images.
 *     A very common one is to embed IPTC information in the APP13 marker.
 * @return array|false Returns an array with up to 9 elements. Not all image types will include
 *     the `channels` and `bits` elements.
 * @link https://www.php.net/manual/en/function.getimagesize.php
 */
function getimagesize(string $filename, &$image_info = NULL): array|false {}

/**
 * Get the size of an image from a string
 * @param string $string The image data, as a string.
 * @param mixed $image_info See `getimagesize`.
 * @return array|false See `getimagesize`.
 * @link https://www.php.net/manual/en/function.getimagesizefromstring.php
 */
function getimagesizefromstring(string $string, &$image_info = NULL): array|false {}

/**
 * Gets time of last page modification
 * @return int|false Returns the time of the last modification of the current page. The value
 *     returned is a Unix timestamp, suitable for feeding to `date`. Returns `false` on error.
 * @link https://www.php.net/manual/en/function.getlastmod.php
 */
function getlastmod(): int|false {}

/**
 * Get MX records corresponding to a given Internet host name
 * @param string $hostname The Internet host name.
 * @param mixed $hosts A list of the MX records found is placed into the array `hosts`.
 * @param mixed $weights If the `weights` array is given, it will be filled with the weight
 *     information gathered.
 * @return bool Returns `true` if any records are found; returns `false` if no records were found
 *     or if an error occurred.
 * @link https://www.php.net/manual/en/function.getmxrr.php
 */
function getmxrr(string $hostname, &$hosts, &$weights = NULL): bool {}

/**
 * Get PHP script owner's GID
 * @return int|false Returns the group ID of the current script, or `false` on error.
 * @link https://www.php.net/manual/en/function.getmygid.php
 */
function getmygid(): int|false {}

/**
 * Gets the inode of the current script
 * @return int|false Returns the current script's inode as an integer, or `false` on error.
 * @link https://www.php.net/manual/en/function.getmyinode.php
 */
function getmyinode(): int|false {}

/**
 * Gets PHP's process ID
 * @return int|false Returns the current PHP process ID, or `false` on error.
 * @link https://www.php.net/manual/en/function.getmypid.php
 */
function getmypid(): int|false {}

/**
 * Gets PHP script owner's UID
 * @return int|false Returns the user ID of the current script, or `false` on error.
 * @link https://www.php.net/manual/en/function.getmyuid.php
 */
function getmyuid(): int|false {}

/**
 * Gets options from the command line argument list
 * @param string $short_options Each character in this string will be used as option characters
 *     and matched against options passed to the script starting with a single hyphen (`-`).
 * @param array $long_options An array of options. Each element in this array will be used as
 *     option strings and matched against options passed to the script starting with two hyphens
 *     (`--`).
 * @param mixed $rest_index If the `rest_index` parameter is present, then the index where
 *     argument parsing stopped will be written to this variable.
 * @return array|false This function will return an array of option / argument pairs, Returns
 *     false on failure..
 * @link https://www.php.net/manual/en/function.getopt.php
 */
function getopt(string $short_options, array $long_options = [], &$rest_index = NULL): array|false {}

/**
 * Get protocol number associated with protocol name
 * @param string $protocol The protocol name.
 * @return int|false Returns the protocol number, Returns false on failure..
 * @link https://www.php.net/manual/en/function.getprotobyname.php
 */
function getprotobyname(string $protocol): int|false {}

/**
 * Get protocol name associated with protocol number
 * @param int $protocol The protocol number.
 * @return string|false Returns the protocol name as a string, Returns false on failure..
 * @link https://www.php.net/manual/en/function.getprotobynumber.php
 */
function getprotobynumber(int $protocol): string|false {}

/**
 * Gets the current resource usages
 * @param int $mode If `mode` is 1, getrusage will be called with `RUSAGE_CHILDREN`.
 * @return array|false Returns an associative array containing the data returned from the system
 *     call. All entries are accessible by using their documented field names. Returns `false` on
 *     failure.
 * @link https://www.php.net/manual/en/function.getrusage.php
 */
function getrusage(int $mode = 0): array|false {}

/**
 * Get port number associated with an Internet service and protocol
 * @param string $service The Internet service name, as a string.
 * @param string $protocol `protocol` is either `"tcp"` or `"udp"` (in lowercase).
 * @return int|false Returns the port number, or `false` if `service` or `protocol` is not found.
 * @link https://www.php.net/manual/en/function.getservbyname.php
 */
function getservbyname(string $service, string $protocol): int|false {}

/**
 * Get Internet service which corresponds to port and protocol
 * @param int $port The port number.
 * @param string $protocol `protocol` is either `"tcp"` or `"udp"` (in lowercase).
 * @return string|false Returns the Internet service name as a string, Returns false on failure..
 * @link https://www.php.net/manual/en/function.getservbyport.php
 */
function getservbyport(int $port, string $protocol): string|false {}

/**
 * Get current time
 * @param bool $as_float When set to `true`, a float instead of an array is returned.
 * @return array|float By default an `array` is returned. If `as_float` is set, then a `float` is
 *     returned.
 * @link https://www.php.net/manual/en/function.gettimeofday.php
 */
function gettimeofday(bool $as_float = false): array|float {}

/**
 * Get the type of a variable
 * @param mixed $value The variable being type checked.
 * @return string Possible values for the returned string are: `"boolean"` `"integer"` `"double"`
 *     (for historical reasons `"double"` is returned in case of a `float`, and not simply `"float"`)
 *     `"string"` `"array"` `"object"` `"resource"` `"resource (closed)"` as of PHP 7.2.0 `"NULL"`
 *     `"unknown type"`
 * @link https://www.php.net/manual/en/function.gettype.php
 */
function gettype(mixed $value): string {}

/**
 * Find pathnames matching a pattern
 * @param string $pattern The pattern. No tilde expansion or parameter substitution is done.
 * @param int $flags Any of the `GLOB_*` constants.
 * @return array|false Returns an array containing the matched files/directories, an empty array
 *     if no file matched or `false` on error. Unless `GLOB_NOSORT` was used, the names will be sorted
 *     alphanumerically.
 * @link https://www.php.net/manual/en/function.glob.php
 */
function glob(string $pattern, int $flags = 0): array|false {}

/**
 * Send a raw HTTP header
 * @param string $header The header string.
 * @param bool $replace The optional `replace` parameter indicates whether the header should
 *     replace a previous similar header, or add a second header of the same type. By default it will
 *     replace, but if you pass in `false` as the second argument you can force multiple headers of
 *     the same type. For example:
 * @param int $response_code Forces the HTTP response code to the specified value. Note that this
 *     parameter only has an effect if the `header` is not empty.
 * @link https://www.php.net/manual/en/function.header.php
 */
function header(string $header, bool $replace = true, int $response_code = 0): void {}

/**
 * Call a header function
 * @param callable $callback Function called just before the headers are sent. It gets no
 *     parameters and the return value is ignored.
 * @link https://www.php.net/manual/en/function.header-register-callback.php
 */
function header_register_callback(callable $callback): bool {}

/**
 * Remove previously set headers
 * @param ?string $name The header name to be removed. When `null`, all previously set headers are
 *     removed.
 * @link https://www.php.net/manual/en/function.header-remove.php
 */
function header_remove(?string $name = NULL): void {}

/**
 * Returns a list of response headers sent (or ready to send)
 * @return array Returns a numerically indexed array of headers.
 * @link https://www.php.net/manual/en/function.headers-list.php
 */
function headers_list(): array {}

/**
 * Checks if or where headers have been sent
 * @param mixed $filename If the optional `filename` and `line` parameters are set, `headers_sent`
 *     will put the PHP source file name and line number where output started in the `filename` and
 *     `line` variables.
 * @param mixed $line The line number where the output started.
 * @return bool `headers_sent` will return `false` if no HTTP headers have already been sent or
 *     `true` otherwise.
 * @link https://www.php.net/manual/en/function.headers-sent.php
 */
function headers_sent(&$filename = NULL, &$line = NULL): bool {}

/**
 * Convert logical Hebrew text to visual text
 * @param string $string A Hebrew input string.
 * @param int $max_chars_per_line This optional parameter indicates maximum number of characters
 *     per line that will be returned.
 * @return string Returns the visual string.
 * @link https://www.php.net/manual/en/function.hebrev.php
 */
function hebrev(string $string, int $max_chars_per_line = 0): string {}

/**
 * Decodes a hexadecimally encoded binary string
 * @param string $string Hexadecimal representation of data.
 * @return string|false Returns the binary representation of the given data Returns false on
 *     failure..
 * @link https://www.php.net/manual/en/function.hex2bin.php
 */
function hex2bin(string $string): string|false {}

/**
 * Hexadecimal to decimal
 * @param string $hex_string The hexadecimal string to convert
 * @return int|float The decimal representation of `hex_string`
 * @link https://www.php.net/manual/en/function.hexdec.php
 */
function hexdec(string $hex_string): int|float {}

/**
 * Syntax highlighting of a file
 * @param string $filename Path to the PHP file to be highlighted.
 * @param bool $return Set this parameter to `true` to make this function return the highlighted
 *     code.
 * @return string|bool If `return` is set to `true`, returns the highlighted code as a string
 *     instead of printing it out. Otherwise, it will return `true` on success, `false` on failure.
 * @link https://www.php.net/manual/en/function.highlight-file.php
 */
function highlight_file(string $filename, bool $return = false): string|bool {}

/**
 * Syntax highlighting of a string
 * @param string $string The PHP code to be highlighted. This should include the opening tag.
 * @param bool $return Set this parameter to `true` to make this function return the highlighted
 *     code.
 * @return string|true If `return` is set to `true`, returns the highlighted code as a string
 *     instead of printing it out. Otherwise, it will return `true`.
 * @link https://www.php.net/manual/en/function.highlight-string.php
 */
function highlight_string(string $string, bool $return = false): string|true {}

/**
 * Get the system's high resolution time
 * @param bool $as_number Whether the high resolution time should be returned as `array` or
 *     number.
 * @return array|int|float|false Returns an array of integers in the form [seconds, nanoseconds],
 *     if the parameter `as_number` is false. Otherwise the nanoseconds are returned as `int` (64bit
 *     platforms) or `float` (32bit platforms). Returns `false` on failure.
 * @link https://www.php.net/manual/en/function.hrtime.php
 */
function hrtime(bool $as_number = false): array|int|float|false {}

/**
 * Convert HTML entities to their corresponding characters
 * @param string $string The input string.
 * @param int $flags A bitmask of one or more of the following flags, which specify how to handle
 *     quotes and which document type to use. The default is `ENT_QUOTES | ENT_SUBSTITUTE |
 *     ENT_HTML401`. Available `flags` constants Constant Name Description `ENT_COMPAT` Will convert
 *     double-quotes and leave single-quotes alone.
 * @return string Returns the decoded string.
 * @link https://www.php.net/manual/en/function.html-entity-decode.php
 */
function html_entity_decode(string $string, int $flags = 11, ?string $encoding = NULL): string {}

/**
 * Convert all applicable characters to HTML entities
 * @param string $string The input string.
 * @param int $flags A bitmask of one or more of the following flags, which specify how to handle
 *     quotes, invalid code unit sequences and the used document type. The default is `ENT_QUOTES |
 *     ENT_SUBSTITUTE | ENT_HTML401`.
 * @param bool $double_encode When `double_encode` is turned off PHP will not encode existing html
 *     entities. The default is to convert everything.
 * @return string Returns the encoded string.
 * @link https://www.php.net/manual/en/function.htmlentities.php
 */
function htmlentities(string $string, int $flags = 11, ?string $encoding = NULL, bool $double_encode = true): string {}

/**
 * Convert special characters to HTML entities
 * @param string $string The `string` being converted.
 * @param int $flags A bitmask of one or more of the following flags, which specify how to handle
 *     quotes, invalid code unit sequences and the used document type. The default is `ENT_QUOTES |
 *     ENT_SUBSTITUTE | ENT_HTML401`.
 * @param ?string $encoding For the purposes of this function, the encodings `ISO-8859-1`,
 *     `ISO-8859-15`, `UTF-8`, `cp866`, `cp1251`, `cp1252`, and `KOI8-R` are effectively equivalent,
 *     provided the `string` itself is valid for the encoding, as the characters affected by
 *     `htmlspecialchars` occupy the same positions in all of these encodings.
 * @param bool $double_encode When `double_encode` is turned off PHP will not encode existing html
 *     entities, the default is to convert everything.
 * @return string The converted `string`.
 * @link https://www.php.net/manual/en/function.htmlspecialchars.php
 */
function htmlspecialchars(string $string, int $flags = 11, ?string $encoding = NULL, bool $double_encode = true): string {}

/**
 * Convert special HTML entities back to characters
 * @param string $string The string to decode.
 * @param int $flags A bitmask of one or more of the following flags, which specify how to handle
 *     quotes and which document type to use. The default is `ENT_QUOTES | ENT_SUBSTITUTE |
 *     ENT_HTML401`. Available `flags` constants Constant Name Description `ENT_COMPAT` Will convert
 *     double-quotes and leave single-quotes alone.
 * @return string Returns the decoded string.
 * @link https://www.php.net/manual/en/function.htmlspecialchars-decode.php
 */
function htmlspecialchars_decode(string $string, int $flags = 11): string {}

/**
 * Generate URL-encoded query string
 * @param object|array $data May be an array or object containing properties.
 * @param string $numeric_prefix If numeric indices are used in the base array and this parameter
 *     is provided, it will be prepended to the numeric index for elements in the base array only.
 * @param ?string $arg_separator The argument separator. If not set or `null`,
 *     arg_separator.output is used to separate arguments.
 * @param int $encoding_type By default, `PHP_QUERY_RFC1738`.
 * @return string Returns a URL-encoded string.
 * @link https://www.php.net/manual/en/function.http-build-query.php
 */
function http_build_query(object|array $data, string $numeric_prefix = '', ?string $arg_separator = NULL, int $encoding_type = PHP_QUERY_RFC1738): string {}

/**
 * Clears the stored HTTP response headers
 * @link https://www.php.net/manual/en/function.http-clear-last-response-headers.php
 */
function http_clear_last_response_headers(): void {}

/**
 * Retrieve last HTTP response headers
 * @return ?array Returns an indexed `array` of HTTP headers which were received while using the
 *     HTTP wrapper. If there are none, `null` is returned instead.
 * @link https://www.php.net/manual/en/function.http-get-last-response-headers.php
 */
function http_get_last_response_headers(): ?array {}

/**
 * Get or Set the HTTP response code
 * @param int $response_code The optional `response_code` will set the response code.
 * @return int|bool If `response_code` is provided, then the previous status code will be
 *     returned. If `response_code` is not provided, then the current status code will be returned.
 *     Both of these values will default to a `200` status code if used in a web server environment.
 * @link https://www.php.net/manual/en/function.http-response-code.php
 */
function http_response_code(int $response_code = 0): int|bool {}

/**
 * Calculate the length of the hypotenuse of a right-angle triangle
 * @param float $x Length of first side
 * @param float $y Length of second side
 * @return float Calculated length of the hypotenuse
 * @link https://www.php.net/manual/en/function.hypot.php
 */
function hypot(float $x, float $y): float {}

/**
 * Set whether a client disconnect should abort script execution
 * @param ?bool $enable If set and not `null`, this function will set the ignore_user_abort ini
 *     setting to the given `enable`. Otherwise, this function will only return the previous setting
 *     without changing it.
 * @return int Returns the previous setting, as an integer.
 * @link https://www.php.net/manual/en/function.ignore-user-abort.php
 */
function ignore_user_abort(?bool $enable = NULL): int {}

/**
 * Get file extension for image type
 * @param int $image_type One of the `IMAGETYPE_*` constant.
 * @param bool $include_dot Whether to prepend a dot to the extension or not. Default to `true`.
 * @return string|false A string with the extension corresponding to the given image type, Returns
 *     false on failure..
 * @link https://www.php.net/manual/en/function.image-type-to-extension.php
 */
function image_type_to_extension(int $image_type, bool $include_dot = true): string|false {}

/**
 * Get Mime-Type for image-type returned by getimagesize, exif_read_data, exif_thumbnail,
 *     exif_imagetype
 * @param int $image_type One of the `IMAGETYPE_*` constants.
 * @link https://www.php.net/manual/en/function.image-type-to-mime-type.php
 */
function image_type_to_mime_type(int $image_type): string {}

/**
 * Join array elements with a string
 * @param array|string $separator Optional. Defaults to an empty string.
 * @param ?array $array The array of strings to implode.
 * @return string Returns a string containing a string representation of all the array elements in
 *     the same order, with the separator string between each element.
 * @link https://www.php.net/manual/en/function.implode.php
 */
function implode(array|string $separator, ?array $array = NULL): string {}

/**
 * Checks if a value exists in an array
 * @param mixed $needle The searched value.
 * @param array $haystack The array.
 * @param bool $strict If the third parameter `strict` is set to `true` then the `in_array`
 *     function will also check the types of the `needle` in the `haystack`.
 * @return bool Returns `true` if `needle` is found in the array, `false` otherwise.
 * @link https://www.php.net/manual/en/function.in-array.php
 */
function in_array(mixed $needle, array $haystack, bool $strict = false): bool {}

/**
 * Converts a packed internet address to a human readable representation
 * @param string $ip A 32bit IPv4, or 128bit IPv6 address.
 * @return string|false Returns a string representation of the addressReturns false on failure..
 * @link https://www.php.net/manual/en/function.inet-ntop.php
 */
function inet_ntop(string $ip): string|false {}

/**
 * Converts a human readable IP address to its packed in_addr representation
 * @param string $ip A human readable IPv4 or IPv6 address.
 * @return string|false Returns the `in_addr` representation of the given `ip`, or `false` if a
 *     syntactically invalid `ip` is given (for example, an IPv4 address without dots or an IPv6
 *     address without colons).
 * @link https://www.php.net/manual/en/function.inet-pton.php
 */
function inet_pton(string $ip): string|false {}

/**
 * `ini_set`
 * @link https://www.php.net/manual/en/function.ini-alter.php
 */
function ini_alter(string $option, string|int|float|bool|null $value): string|false {}

/**
 * Gets the value of a configuration option
 * @param string $option The configuration option name.
 * @return string|false Returns the value of the configuration option as a string on success, or
 *     an empty string for `null` values. Returns `false` if the configuration option doesn't exist.
 * @link https://www.php.net/manual/en/function.ini-get.php
 */
function ini_get(string $option): string|false {}

/**
 * Gets all configuration options
 * @param ?string $extension An optional extension name. If not `null` or the `string` `core`, the
 *     function returns only options specific for that extension.
 * @param bool $details Retrieve details settings or only the current value for each setting.
 *     Default is `true` (retrieve details).
 * @return array|false Returns an associative array with directive name as the array key. Returns
 *     `false` and raises an `E_WARNING` level error if the `extension` doesn't exist.
 * @link https://www.php.net/manual/en/function.ini-get-all.php
 */
function ini_get_all(?string $extension = NULL, bool $details = true): array|false {}

/**
 * Get interpreted size from ini shorthand syntax
 * @param string $shorthand Ini shorthand to parse, must be a number followed by an optional
 *     multiplier. The following multipliers are supported: `k`/`K` (`1024`), `m`/`M` (`1048576`),
 *     `g`/`G` (`1073741824`).
 * @return int Returns the interpreted size in bytes as an `integer`.
 * @link https://www.php.net/manual/en/function.ini-parse-quantity.php
 */
function ini_parse_quantity(string $shorthand): int {}

/**
 * Restores the value of a configuration option
 * @param string $option The configuration option name.
 * @link https://www.php.net/manual/en/function.ini-restore.php
 */
function ini_restore(string $option): void {}

/**
 * Sets the value of a configuration option
 * @param string|int|float|bool|null $value The new value for the option.
 * @return string|false Returns the old value on success, `false` on failure.
 * @link https://www.php.net/manual/en/function.ini-set.php
 */
function ini_set(string $option, string|int|float|bool|null $value): string|false {}

/**
 * Integer division
 * @param int $num1 Number to be divided.
 * @param int $num2 Number which divides the `num1`.
 * @return int The integer quotient of the division of `num1` by `num2`.
 * @link https://www.php.net/manual/en/function.intdiv.php
 */
function intdiv(int $num1, int $num2): int {}

/**
 * Get the integer value of a variable
 * @param mixed $value The scalar value being converted to an integer
 * @param int $base The base for the conversion
 * @return int The integer value of `value` on success, or 0 on failure. Empty arrays return 0,
 *     non-empty arrays return 1.
 * @link https://www.php.net/manual/en/function.intval.php
 */
function intval(mixed $value, int $base = 10): int {}

/**
 * Converts a string containing an (IPv4) Internet Protocol dotted address into a long integer
 * @param string $ip A standard format address.
 * @return int|false Returns the long integer or `false` if `ip` is invalid.
 * @link https://www.php.net/manual/en/function.ip2long.php
 */
function ip2long(string $ip): int|false {}

/**
 * Embeds binary IPTC data into a JPEG image
 * @param string $iptc_data The data to be written.
 * @param string $filename Path to the JPEG image.
 * @param int $spool Spool flag. If the spool flag is less than 2 then the JPEG will be returned
 *     as a string. Otherwise the JPEG will be printed to STDOUT.
 * @return string|bool If `spool` is less than 2, the JPEG will be returned, Returns false on
 *     failure.. Otherwise returns `true` on success Returns false on failure..
 * @link https://www.php.net/manual/en/function.iptcembed.php
 */
function iptcembed(string $iptc_data, string $filename, int $spool = 0): string|bool {}

/**
 * Parse a binary IPTC block into single tags
 * @param string $iptc_block A binary IPTC block.
 * @return array|false Returns an array using the tagmarker as an index and the value as the
 *     value. It returns `false` on error or if no IPTC data was found.
 * @link https://www.php.net/manual/en/function.iptcparse.php
 */
function iptcparse(string $iptc_block): array|false {}

/**
 * Finds whether a variable is an array
 * @param mixed $value The variable being evaluated.
 * @return bool Returns `true` if `value` is an `array`, `false` otherwise.
 * @link https://www.php.net/manual/en/function.is-array.php
 */
function is_array(mixed $value): bool {}

/**
 * Finds out whether a variable is a boolean
 * @param mixed $value The variable being evaluated.
 * @return bool Returns `true` if `value` is a `bool`, `false` otherwise.
 * @link https://www.php.net/manual/en/function.is-bool.php
 */
function is_bool(mixed $value): bool {}

/**
 * Verify that a value can be called as a function from the current scope
 * @param mixed $value The value to be checked.
 * @param bool $syntax_only If set to `true` the function only verifies that `value` might be a
 *     function or method. It will reject any values that are not invokable objects, `Closure`,
 *     `string`s, or `array`s that do not have a valid structure to be used as a callback.
 * @param mixed $callable_name Receives the "callable name", e.g. `"SomeClass::someMethod"`. Note,
 *     however, that despite the implication that `SomeClass::someMethod()` is a callable static
 *     method, this is not the case.
 * @return bool Returns `true` if `value` is callable, `false` otherwise.
 * @link https://www.php.net/manual/en/function.is-callable.php
 */
function is_callable(mixed $value, bool $syntax_only = false, &$callable_name = NULL): bool {}

/**
 * Verify that the contents of a variable is a countable value
 * @param mixed $value The value to check
 * @return bool Returns `true` if `value` is countable, `false` otherwise.
 * @link https://www.php.net/manual/en/function.is-countable.php
 */
function is_countable(mixed $value): bool {}

/**
 * Tells whether the filename is a directory
 * @param string $filename Path to the file. If `filename` is a relative filename, it will be
 *     checked relative to the current working directory. If `filename` is a symbolic or hard link
 *     then the link will be resolved and checked. If you have enabled open_basedir further
 *     restrictions may apply.
 * @return bool Returns `true` if the filename exists and is a directory, `false` otherwise.
 * @link https://www.php.net/manual/en/function.is-dir.php
 */
function is_dir(string $filename): bool {}

/**
 * `is_float`
 * @link https://www.php.net/manual/en/function.is-double.php
 */
function is_double(mixed $value): bool {}

/**
 * Tells whether the filename is executable
 * @param string $filename Path to the file.
 * @return bool Returns `true` if the filename exists and is executable, or `false` on error. On
 *     POSIX systems, a file is executable if the executable bit of the file permissions is set. For
 *     Windows, see the note below.
 * @link https://www.php.net/manual/en/function.is-executable.php
 */
function is_executable(string $filename): bool {}

/**
 * Tells whether the filename is a regular file
 * @param string $filename Path to the file.
 * @return bool Returns `true` if the filename exists and is a regular file, `false` otherwise.
 * @link https://www.php.net/manual/en/function.is-file.php
 */
function is_file(string $filename): bool {}

/**
 * Checks whether a float is finite
 * @param float $num The `float` to check
 * @return bool `true` if `num` is none of `NAN`, `INF`, -`INF`, else `false`.
 * @link https://www.php.net/manual/en/function.is-finite.php
 */
function is_finite(float $num): bool {}

/**
 * Finds whether the type of a variable is float
 * @param mixed $value The variable being evaluated.
 * @return bool Returns `true` if `value` is a `float`, `false` otherwise.
 * @link https://www.php.net/manual/en/function.is-float.php
 */
function is_float(mixed $value): bool {}

/**
 * Checks whether a float is infinite
 * @param float $num The `float` to check
 * @return bool `true` if `num` is either `INF` or -`INF`, else `false`.
 * @link https://www.php.net/manual/en/function.is-infinite.php
 */
function is_infinite(float $num): bool {}

/**
 * Find whether the type of a variable is integer
 * @param mixed $value The variable being evaluated.
 * @return bool Returns `true` if `value` is an `int`, `false` otherwise.
 * @link https://www.php.net/manual/en/function.is-int.php
 */
function is_int(mixed $value): bool {}

/**
 * `is_int`
 * @link https://www.php.net/manual/en/function.is-integer.php
 */
function is_integer(mixed $value): bool {}

/**
 * Verify that the contents of a variable is an iterable value
 * @param mixed $value The value to check
 * @return bool Returns `true` if `value` is iterable, `false` otherwise.
 * @link https://www.php.net/manual/en/function.is-iterable.php
 */
function is_iterable(mixed $value): bool {}

/**
 * Tells whether the filename is a symbolic link
 * @param string $filename Path to the file.
 * @return bool Returns `true` if the filename exists and is a symbolic link, `false` otherwise.
 * @link https://www.php.net/manual/en/function.is-link.php
 */
function is_link(string $filename): bool {}

/**
 * `is_int`
 * @link https://www.php.net/manual/en/function.is-long.php
 */
function is_long(mixed $value): bool {}

/**
 * Checks whether a float is NAN
 * @param float $num The `float` to check
 * @return bool `true` if `num` is `NAN`, else `false`.
 * @link https://www.php.net/manual/en/function.is-nan.php
 */
function is_nan(float $num): bool {}

/**
 * Finds whether a variable is `null`
 * @param mixed $value The variable being evaluated.
 * @return bool Returns `true` if `value` is `null`, `false` otherwise.
 * @link https://www.php.net/manual/en/function.is-null.php
 */
function is_null(mixed $value): bool {}

/**
 * Finds whether a variable is a number or a numeric string
 * @param mixed $value The variable being evaluated.
 * @return bool Returns `true` if `value` is a number or a numeric string, `false` otherwise.
 * @link https://www.php.net/manual/en/function.is-numeric.php
 */
function is_numeric(mixed $value): bool {}

/**
 * Finds whether a variable is an object
 * @param mixed $value The variable being evaluated.
 * @return bool Returns `true` if `value` is an `object`, `false` otherwise.
 * @link https://www.php.net/manual/en/function.is-object.php
 */
function is_object(mixed $value): bool {}

/**
 * Tells whether a file exists and is readable
 * @param string $filename Path to the file.
 * @return bool Returns `true` if the file or directory specified by `filename` exists and is
 *     readable, `false` otherwise.
 * @link https://www.php.net/manual/en/function.is-readable.php
 */
function is_readable(string $filename): bool {}

/**
 * Finds whether a variable is a resource
 * @param mixed $value The variable being evaluated.
 * @return bool Returns `true` if `value` is a `resource`, `false` otherwise.
 * @link https://www.php.net/manual/en/function.is-resource.php
 */
function is_resource(mixed $value): bool {}

/**
 * Finds whether a variable is a scalar
 * @param mixed $value The variable being evaluated.
 * @return bool Returns `true` if `value` is a scalar, `false` otherwise.
 * @link https://www.php.net/manual/en/function.is-scalar.php
 */
function is_scalar(mixed $value): bool {}

/**
 * Find whether the type of a variable is string
 * @param mixed $value The variable being evaluated.
 * @return bool Returns `true` if `value` is of type `string`, `false` otherwise.
 * @link https://www.php.net/manual/en/function.is-string.php
 */
function is_string(mixed $value): bool {}

/**
 * Tells whether the file was uploaded via HTTP POST
 * @param string $filename The filename being checked.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.is-uploaded-file.php
 */
function is_uploaded_file(string $filename): bool {}

/**
 * Tells whether the filename is writable
 * @param string $filename The filename being checked.
 * @return bool Returns `true` if the `filename` exists and is writable.
 * @link https://www.php.net/manual/en/function.is-writable.php
 */
function is_writable(string $filename): bool {}

/**
 * `is_writable`
 * @link https://www.php.net/manual/en/function.is-writeable.php
 */
function is_writeable(string $filename): bool {}

/**
 * `implode`
 * @link https://www.php.net/manual/en/function.join.php
 */
function join(array|string $separator, ?array $array = NULL): string {}

/**
 * Fetch a key from an array
 * @param object|array $array The array.
 * @return string|int|null The `key` function simply returns the key of the array element that's
 *     currently being pointed to by the internal pointer. It does not move the pointer in any way. If
 *     the internal pointer points beyond the end of the elements list or the array is empty, `key`
 *     returns `null`.
 * @link https://www.php.net/manual/en/function.key.php
 */
function key(object|array $array): string|int|null {}

/**
 * `array_key_exists`
 * @link https://www.php.net/manual/en/function.key-exists.php
 */
function key_exists($key, array $array): bool {}

/**
 * Sort an array by key in descending order
 * @param array $array The input array.
 * @link https://www.php.net/manual/en/function.krsort.php
 */
function krsort(array &$array, int $flags = SORT_REGULAR): true {}

/**
 * Sort an array by key in ascending order
 * @param array $array The input array.
 * @link https://www.php.net/manual/en/function.ksort.php
 */
function ksort(array &$array, int $flags = SORT_REGULAR): true {}

/**
 * Make a string's first character lowercase
 * @param string $string The input string.
 * @return string Returns the resulting string.
 * @link https://www.php.net/manual/en/function.lcfirst.php
 */
function lcfirst(string $string): string {}

/**
 * Changes group ownership of symlink
 * @param string $filename Path to the symlink.
 * @param string|int $group The group specified by name or number.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.lchgrp.php
 */
function lchgrp(string $filename, string|int $group): bool {}

/**
 * Changes user ownership of symlink
 * @param string $filename Path to the file.
 * @param string|int $user User name or number.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.lchown.php
 */
function lchown(string $filename, string|int $user): bool {}

/**
 * Calculate Levenshtein distance between two strings
 * @param string $string1 One of the strings being evaluated for Levenshtein distance.
 * @param string $string2 One of the strings being evaluated for Levenshtein distance.
 * @param int $insertion_cost Defines the cost of insertion.
 * @param int $replacement_cost Defines the cost of replacement.
 * @param int $deletion_cost Defines the cost of deletion.
 * @return int This function returns the Levenshtein-Distance between the two argument strings.
 * @link https://www.php.net/manual/en/function.levenshtein.php
 */
function levenshtein(string $string1, string $string2, int $insertion_cost = 1, int $replacement_cost = 1, int $deletion_cost = 1): int {}

/**
 * Create a hard link
 * @param string $target Target of the link.
 * @param string $link The link name.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.link.php
 */
function link(string $target, string $link): bool {}

/**
 * Gets information about a link
 * @param string $path Path to the link.
 * @return int|false `linkinfo` returns the `st_dev` field of the Unix C stat structure returned
 *     by the `lstat` system call. Returns a non-negative integer on success, -1 in case the link was
 *     not found, or `false` if an open.base_dir violation occurs.
 * @link https://www.php.net/manual/en/function.linkinfo.php
 */
function linkinfo(string $path): int|false {}

/**
 * Get numeric formatting information
 * @return array `localeconv` returns data based upon the current locale as set by `setlocale`.
 * @link https://www.php.net/manual/en/function.localeconv.php
 */
function localeconv(): array {}

/**
 * Natural logarithm
 * @param float $num The value to calculate the logarithm for
 * @param float $base The optional logarithmic base to use (defaults to 'e' and so to the natural
 *     logarithm).
 * @return float The logarithm of `num` to `base`, if given, or the natural logarithm.
 * @link https://www.php.net/manual/en/function.log.php
 */
function log(float $num, float $base = M_E): float {}

/**
 * Base-10 logarithm
 * @param float $num The argument to process
 * @return float The base-10 logarithm of `num`
 * @link https://www.php.net/manual/en/function.log10.php
 */
function log10(float $num): float {}

/**
 * Returns log(1 + number), computed in a way that is accurate even when the value of number is
 *     close to zero
 * @param float $num The argument to process
 * @return float log(1 + `num`)
 * @link https://www.php.net/manual/en/function.log1p.php
 */
function log1p(float $num): float {}

/**
 * Converts a long integer address into a string in (IPv4) Internet standard dotted format
 * @param int $ip A proper address representation in long integer.
 * @return string Returns the Internet IP address as a `string`.
 * @link https://www.php.net/manual/en/function.long2ip.php
 */
function long2ip(int $ip): string {}

/**
 * Gives information about a file or symbolic link
 * @param string $filename Path to a file or a symbolic link.
 * @return array|false See the manual page for `stat` for information on the structure of the
 *     array that `lstat` returns. This function is identical to the `stat` function except that if
 *     the `filename` parameter is a symbolic link, the status of the symbolic link is returned, not
 *     the status of the file pointed to by the symbolic link.
 * @link https://www.php.net/manual/en/function.lstat.php
 */
function lstat(string $filename): array|false {}

/**
 * Strip whitespace (or other characters) from the beginning of a string
 * @param string $string The input string.
 * @return string This function returns a string with whitespace stripped from the beginning of
 *     `string`.
 * @link https://www.php.net/manual/en/function.ltrim.php
 */
function ltrim(string $string, string $characters = ' 
	' . "\0" . ''): string {}

/**
 * Send mail
 * @param string $to Receiver, or receivers of the mail.
 * @param string $subject Subject of the email to be sent.
 * @param string $message Message to be sent.
 * @param array|string $additional_headers `String` or `array` to be inserted at the end of the
 *     email header.
 * @param string $additional_params The `additional_params` parameter can be used to pass
 *     additional flags as command line options to the program configured to be used when sending
 *     mail, as defined by the `sendmail_path` configuration setting.
 * @return bool Returns `true` if the mail was successfully accepted for delivery, `false`
 *     otherwise.
 * @link https://www.php.net/manual/en/function.mail.php
 */
function mail(string $to, string $subject, string $message, array|string $additional_headers = [], string $additional_params = ''): bool {}

/**
 * Find highest value
 * @param mixed $value Any comparable value.
 * @param mixed $values Any comparable values.
 * @return mixed `max` returns the parameter value considered "highest" according to standard
 *     comparisons. If multiple values of different types evaluate as equal (e.g. `0` and `false`) the
 *     first provided to the function will be returned.
 * @link https://www.php.net/manual/en/function.max.php
 */
function max(mixed $value, mixed ...$values): mixed {}

/**
 * Calculate the md5 hash of a string
 * @param string $string The string.
 * @param bool $binary If the optional `binary` is set to `true`, then the md5 digest is instead
 *     returned in raw binary format with a length of 16.
 * @return string Returns the hash as a 32-character hexadecimal number.
 * @link https://www.php.net/manual/en/function.md5.php
 */
function md5(string $string, bool $binary = false): string {}

/**
 * Calculates the md5 hash of a given file
 * @param string $filename The filename
 * @param bool $binary When `true`, returns the digest in raw binary format with a length of 16.
 * @return string|false Returns a string on success, `false` otherwise.
 * @link https://www.php.net/manual/en/function.md5-file.php
 */
function md5_file(string $filename, bool $binary = false): string|false {}

/**
 * Returns the peak of memory allocated by PHP
 * @param bool $real_usage Set this to `true` to get the real size of memory allocated from
 *     system. If not set or `false` only the memory used by `emalloc()` is reported.
 * @return int Returns the memory peak in bytes.
 * @link https://www.php.net/manual/en/function.memory-get-peak-usage.php
 */
function memory_get_peak_usage(bool $real_usage = false): int {}

/**
 * Returns the amount of memory allocated to the PHP script, or reserved from the system by PHP's
 *     memory manager
 * @param bool $real_usage Set this to `true` to get the total amount of memory that PHP's memory
 *     manager has reserved from the system, including pages that are not currently in use. This is
 *     the value that memory_limit is enforced against.
 * @return int Returns the memory amount in bytes.
 * @link https://www.php.net/manual/en/function.memory-get-usage.php
 */
function memory_get_usage(bool $real_usage = false): int {}

/**
 * Reset the peak memory usage
 * @link https://www.php.net/manual/en/function.memory-reset-peak-usage.php
 */
function memory_reset_peak_usage(): void {}

/**
 * Calculate the metaphone key of a string
 * @param string $string The input string.
 * @param int $max_phonemes This parameter restricts the returned metaphone key to `max_phonemes`
 *     characters in length. However, the resulting phonemes are always transcribed completely, so the
 *     resulting string length may be slightly longer than `max_phonemes`. The default value of `0`
 *     means no restriction.
 * @return string Returns the metaphone key as a string.
 * @link https://www.php.net/manual/en/function.metaphone.php
 */
function metaphone(string $string, int $max_phonemes = 0): string {}

/**
 * Return current Unix timestamp with microseconds
 * @param bool $as_float If used and set to `true`, `microtime` will return a `float` instead of a
 *     `string`, as described in the return values section below.
 * @return string|float By default, `microtime` returns a `string` in the form "msec sec", where
 *     `sec` is the number of seconds since the Unix epoch (0:00:00 January 1,1970 GMT), and `msec`
 *     measures microseconds that have elapsed since `sec` and is also expressed in seconds as a
 *     decimal fraction.
 * @link https://www.php.net/manual/en/function.microtime.php
 */
function microtime(bool $as_float = false): string|float {}

/**
 * Find lowest value
 * @param mixed $value Any comparable value.
 * @param mixed $values Any comparable values.
 * @return mixed `min` returns the parameter value considered "lowest" according to standard
 *     comparisons. If multiple values of different types evaluate as equal (e.g. `0` and `false`) the
 *     first provided to the function will be returned.
 * @link https://www.php.net/manual/en/function.min.php
 */
function min(mixed $value, mixed ...$values): mixed {}

/**
 * Makes directory
 * @param string $directory The directory path.
 * @param int $permissions The permissions are 0777 by default, which means the widest possible
 *     access. For more information on permissions, read the details on the `chmod` page.
 * @param bool $recursive If `true`, then any parent directories to the `directory` specified will
 *     also be created, with the same permissions.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.mkdir.php
 */
function mkdir(string $directory, int $permissions = 511, bool $recursive = false, $context = NULL): bool {}

/**
 * Moves an uploaded file to a new location
 * @param string $from The filename of the uploaded file.
 * @param string $to The destination of the moved file.
 * @return bool Returns `true` on success.
 * @link https://www.php.net/manual/en/function.move-uploaded-file.php
 */
function move_uploaded_file(string $from, string $to): bool {}

/**
 * Sort an array using a case insensitive "natural order" algorithm
 * @param array $array The input array.
 * @link https://www.php.net/manual/en/function.natcasesort.php
 */
function natcasesort(array &$array): true {}

/**
 * Sort an array using a "natural order" algorithm
 * @param array $array The input array.
 * @link https://www.php.net/manual/en/function.natsort.php
 */
function natsort(array &$array): true {}

/**
 * Get network interfaces
 * @return array|false Returns an associative `array` where the key is the name of the interface
 *     and the value an associative array of interface attributes, Returns false on failure..
 * @link https://www.php.net/manual/en/function.net-get-interfaces.php
 */
function net_get_interfaces(): array|false {}

/**
 * Advance the internal pointer of an array
 * @param object|array $array The `array` being affected.
 * @return mixed Returns the array value in the next place that's pointed to by the internal array
 *     pointer, or `false` if there are no more elements.
 * @link https://www.php.net/manual/en/function.next.php
 */
function next(object|array &$array): mixed {}

/**
 * Inserts HTML line breaks before all newlines in a string
 * @param string $string The input string.
 * @param bool $use_xhtml Whether to use XHTML compatible line breaks or not.
 * @return string Returns the altered string.
 * @link https://www.php.net/manual/en/function.nl2br.php
 */
function nl2br(string $string, bool $use_xhtml = true): string {}

/**
 * Query language and locale information
 * @param int $item `item` may be an integer value of the element or the constant name of the
 *     element. The following is a list of constant names for `item` that may be used and their
 *     description. Some of these constants may not be defined or hold no value for certain locales.
 * @return string|false Returns the element as a string, or `false` if `item` is not valid.
 * @link https://www.php.net/manual/en/function.nl-langinfo.php
 */
function nl_langinfo(int $item): string|false {}

/**
 * Format a number with grouped thousands
 * @param float $num The number being formatted.
 * @param int $decimals Sets the number of decimal digits. If `0`, the `decimal_separator` is
 *     omitted from the return value. As of PHP 8.3.0, when the value is negative, `num` is rounded to
 *     `decimals` significant digits before the decimal point. Prior to PHP 8.3.0, negative values
 *     were ignored and handled the same as `0`.
 * @param ?string $decimal_separator Sets the separator for the decimal point.
 * @param ?string $thousands_separator Sets the thousands separator.
 * @return string A formatted version of `num`.
 * @link https://www.php.net/manual/en/function.number-format.php
 */
function number_format(float $num, int $decimals = 0, ?string $decimal_separator = '.', ?string $thousands_separator = ','): string {}

/**
 * Clean (erase) the contents of the active output buffer
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.ob-clean.php
 */
function ob_clean(): bool {}

/**
 * Clean (erase) the contents of the active output buffer and turn it off
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.ob-end-clean.php
 */
function ob_end_clean(): bool {}

/**
 * Flush (send) the return value of the active output handler and turn the active output buffer
 *     off
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.ob-end-flush.php
 */
function ob_end_flush(): bool {}

/**
 * Flush (send) the return value of the active output handler
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.ob-flush.php
 */
function ob_flush(): bool {}

/**
 * Get the contents of the active output buffer and turn it off
 * @return string|false Returns the contents of the active output buffer on success or `false` on
 *     failure.
 * @link https://www.php.net/manual/en/function.ob-get-clean.php
 */
function ob_get_clean(): string|false {}

/**
 * Return the contents of the output buffer
 * @return string|false This will return the contents of the output buffer or `false`, if output
 *     buffering isn't active.
 * @link https://www.php.net/manual/en/function.ob-get-contents.php
 */
function ob_get_contents(): string|false {}

/**
 * Flush (send) the return value of the active output handler, return the contents of the active
 *     output buffer and turn it off
 * @return string|false Returns the contents of the active output buffer on success or `false` on
 *     failure.
 * @link https://www.php.net/manual/en/function.ob-get-flush.php
 */
function ob_get_flush(): string|false {}

/**
 * Return the length of the output buffer
 * @return int|false Returns the length of the output buffer contents, in bytes, or `false` if no
 *     buffering is active.
 * @link https://www.php.net/manual/en/function.ob-get-length.php
 */
function ob_get_length(): int|false {}

/**
 * Return the nesting level of the output buffering mechanism
 * @return int Returns the level of nested output buffering handlers or zero if output buffering
 *     is not active.
 * @link https://www.php.net/manual/en/function.ob-get-level.php
 */
function ob_get_level(): int {}

/**
 * Get status of output buffers
 * @param bool $full_status `true` to return all active output buffer levels. If `false` or not
 *     set, only the top level output buffer is returned.
 * @return array If `full_status` is omitted or `false` a simple array holding status information
 *     on the active output level is returned.
 * @link https://www.php.net/manual/en/function.ob-get-status.php
 */
function ob_get_status(bool $full_status = false): array {}

/**
 * Turn implicit flush on/off
 * @param bool $enable `true` to turn implicit flushing on, `false` otherwise.
 * @link https://www.php.net/manual/en/function.ob-implicit-flush.php
 */
function ob_implicit_flush(bool $enable = true): void {}

/**
 * List all output handlers in use
 * @return array This will return an array with the output handlers in use (if any).
 * @link https://www.php.net/manual/en/function.ob-list-handlers.php
 */
function ob_list_handlers(): array {}

/**
 * Turn on output buffering
 * @param mixed $callback An optional `callback` `callable` may be specified. It can also be
 *     bypassed by passing `null`.
 * @param int $chunk_size If the optional parameter `chunk_size` is passed, the buffer will be
 *     flushed after any block of code resulting in output that causes the buffer's length to equal or
 *     exceed `chunk_size`. The default value `0` means that all output is buffered until the buffer
 *     is turned off.
 * @param int $flags The `flags` parameter is a bitmask that controls the operations that can be
 *     performed on the output buffer. The default is to allow output buffers to be cleaned, flushed
 *     and removed, which can be set explicitly via the buffer control flags . See for more details.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.ob-start.php
 */
function ob_start($callback = NULL, int $chunk_size = 0, int $flags = PHP_OUTPUT_HANDLER_STDFLAGS): bool {}

/**
 * Octal to decimal
 * @param string $octal_string The octal string to convert. Any invalid characters in
 *     `octal_string` are silently ignored. As of PHP 7.4.0 supplying any invalid characters is
 *     deprecated. A leading `0o` or `0O` prefix, and leading or trailing whitespace (such as spaces,
 *     tabs and newlines), are accepted and are not treated as invalid characters.
 * @return int|float The decimal representation of `octal_string`
 * @link https://www.php.net/manual/en/function.octdec.php
 */
function octdec(string $octal_string): int|float {}

/**
 * Open directory handle
 * @param string $directory The directory path to open.
 * @param mixed $context For a description of the `context` parameter, refer to the streams
 *     section of the manual.
 * @return mixed Returns a directory handle on success, Returns false on failure.
 * @link https://www.php.net/manual/en/function.opendir.php
 */
function opendir(string $directory, $context = NULL) {}

/**
 * Open connection to system logger
 * @param string $prefix The string `prefix` is added to each message.
 * @param int $flags Bitmask of the following constants: `LOG_CONS` `LOG_NDELAY` `LOG_ODELAY`
 *     `LOG_NOWAIT` `LOG_PERROR` `LOG_PID`
 * @param int $facility The `facility` argument is used to specify what type of program is logging
 *     the message. This lets the configuration file specify that messages from different facilities
 *     will be handled differently.
 * @link https://www.php.net/manual/en/function.openlog.php
 */
function openlog(string $prefix, int $flags, int $facility): true {}

/**
 * Convert the first byte of a string to a value between 0 and 255
 * @param string $character A character.
 * @return int An integer between 0 and 255.
 * @link https://www.php.net/manual/en/function.ord.php
 */
function ord(string $character): int {}

/**
 * Add URL rewriter values
 * @param string $name The variable name.
 * @param string $value The variable value.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.output-add-rewrite-var.php
 */
function output_add_rewrite_var(string $name, string $value): bool {}

/**
 * Reset URL rewriter values
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.output-reset-rewrite-vars.php
 */
function output_reset_rewrite_vars(): bool {}

/**
 * Pack data into binary string
 * @param string $format The `format` string consists of format codes followed by an optional
 *     repeater argument. The repeater argument can be either an integer value or `*` for repeating to
 *     the end of the input data.
 * @return string Returns a binary string containing data.
 * @link https://www.php.net/manual/en/function.pack.php
 */
function pack(string $format, mixed ...$values): string {}

/**
 * Parse a configuration file
 * @param string $filename The filename of the ini file being parsed. If a relative path is used,
 *     it is evaluated relative to the current working directory, then the include_path.
 * @param bool $process_sections By setting the `process_sections` parameter to `true`, you get a
 *     multidimensional array, with the section names and settings included. The default for
 *     `process_sections` is `false`
 * @param int $scanner_mode Can either be `INI_SCANNER_NORMAL` (default) or `INI_SCANNER_RAW`. If
 *     `INI_SCANNER_RAW` is supplied, then option values will not be parsed.
 * @return array|false The settings are returned as an associative `array` on success, and `false`
 *     on failure.
 * @link https://www.php.net/manual/en/function.parse-ini-file.php
 */
function parse_ini_file(string $filename, bool $process_sections = false, int $scanner_mode = INI_SCANNER_NORMAL): array|false {}

/**
 * Parse a configuration string
 * @param string $ini_string The contents of the ini file being parsed.
 * @param bool $process_sections By setting the `process_sections` parameter to `true`, you get a
 *     multidimensional array, with the section names and settings included. The default for
 *     `process_sections` is `false`
 * @param int $scanner_mode Can either be `INI_SCANNER_NORMAL` (default) or `INI_SCANNER_RAW`. If
 *     `INI_SCANNER_RAW` is supplied, then option values will not be parsed.
 * @return array|false The settings are returned as an associative `array` on success, and `false`
 *     on failure.
 * @link https://www.php.net/manual/en/function.parse-ini-string.php
 */
function parse_ini_string(string $ini_string, bool $process_sections = false, int $scanner_mode = INI_SCANNER_NORMAL): array|false {}

/**
 * Parse a string as a URL query string
 * @param string $string The input string.
 * @param mixed $result A variable passed by reference, which will be set to an array containing
 *     the key-value pairs extracted from `string`. If the `result` parameter is not passed, a
 *     separate variable is set in the local scope for each key.
 * @link https://www.php.net/manual/en/function.parse-str.php
 */
function parse_str(string $string, &$result): void {}

/**
 * Parse a URL and return its components
 * @param string $url The URL to parse.
 * @param int $component Specify one of `PHP_URL_SCHEME`, `PHP_URL_HOST`, `PHP_URL_PORT`,
 *     `PHP_URL_USER`, `PHP_URL_PASS`, `PHP_URL_PATH`, `PHP_URL_QUERY` or `PHP_URL_FRAGMENT` to
 *     retrieve just a specific URL component as a `string` (except when `PHP_URL_PORT` is given, in
 *     which case the return value will be an `int`).
 * @return array|string|int|false|null On seriously malformed URLs, `parse_url` may return
 *     `false`.
 * @link https://www.php.net/manual/en/function.parse-url.php
 */
function parse_url(string $url, int $component = -1): array|string|int|false|null {}

/**
 * Execute an external program and display raw output
 * @param string $command The command that will be executed.
 * @param mixed $result_code If the `result_code` argument is present, the return status of the
 *     Unix command will be placed here.
 * @link https://www.php.net/manual/en/function.passthru.php
 */
function passthru(string $command, &$result_code = NULL): ?false {}

/**
 * Get available password hashing algorithm IDs
 * @return array Returns the available password hashing algorithm IDs.
 * @link https://www.php.net/manual/en/function.password-algos.php
 */
function password_algos(): array {}

/**
 * Returns information about the given hash
 * @return array Returns an associative array with three elements: `algo`, which will match a
 *     password algorithm constant `algoName`, which has the human readable name of the algorithm
 *     `options`, which includes the options provided when calling `password_hash`
 * @link https://www.php.net/manual/en/function.password-get-info.php
 */
function password_get_info(string $hash): array {}

/**
 * Creates a password hash
 * @return string Returns the hashed password.
 * @link https://www.php.net/manual/en/function.password-hash.php
 */
function password_hash(string $password, string|int|null $algo, array $options = []): string {}

/**
 * Checks if the given hash matches the given options
 * @return bool Returns `true` if the hash should be rehashed to match the given `algo` and
 *     `options`, or `false` otherwise.
 * @link https://www.php.net/manual/en/function.password-needs-rehash.php
 */
function password_needs_rehash(string $hash, string|int|null $algo, array $options = []): bool {}

/**
 * Verifies that a password matches a hash
 * @return bool Returns `true` if the password and hash match, or `false` otherwise.
 * @link https://www.php.net/manual/en/function.password-verify.php
 */
function password_verify(string $password, string $hash): bool {}

/**
 * Returns information about a file path
 * @param string $path The path to be parsed.
 * @param int $flags If present, specifies a specific element to be returned; one of
 *     `PATHINFO_DIRNAME`, `PATHINFO_BASENAME`, `PATHINFO_EXTENSION` or `PATHINFO_FILENAME`.
 * @return array|string If the `flags` parameter is not passed, an associative `array` containing
 *     the following elements is returned: `dirname`, `basename`, `extension` (if any), and
 *     `filename`.
 * @link https://www.php.net/manual/en/function.pathinfo.php
 */
function pathinfo(string $path, int $flags = PATHINFO_ALL): array|string {}

/**
 * Closes process file pointer
 * @param mixed $handle The file pointer must be valid, and must have been returned by a
 *     successful call to `popen`.
 * @return int Returns the termination status of the process that was run. In case of an error
 *     then `-1` is returned.
 * @link https://www.php.net/manual/en/function.pclose.php
 */
function pclose($handle): int {}

/**
 * Open persistent Internet or Unix domain socket connection
 * @return mixed `pfsockopen` returns a file pointer which may be used together with the other
 *     file functions (such as `fgets`, `fgetss`, `fwrite`, `fclose`, and `feof`),Returns false on
 *     failure..
 * @link https://www.php.net/manual/en/function.pfsockopen.php
 */
function pfsockopen(string $hostname, int $port = -1, &$error_code = NULL, &$error_message = NULL, ?float $timeout = NULL) {}

/**
 * Retrieve a path to the loaded php.ini file
 * @return string|false The loaded path, or `false` if one is not loaded.
 * @link https://www.php.net/manual/en/function.php-ini-loaded-file.php
 */
function php_ini_loaded_file(): string|false {}

/**
 * Return a list of .ini files parsed from the additional ini dir
 * @return string|false Returns a comma-separated string of .ini files on success. Each comma is
 *     followed by a newline. If the configure directive --with-config-file-scan-dir wasn't set and
 *     the `PHP_INI_SCAN_DIR` environment variable isn't set, `false` is returned. If it was set and
 *     the directory was empty, an empty string is returned.
 * @link https://www.php.net/manual/en/function.php-ini-scanned-files.php
 */
function php_ini_scanned_files(): string|false {}

/**
 * Returns the type of interface between web server and PHP
 * @return string|false Returns the interface type, as a lowercase string, Returns false on
 *     failure..
 * @link https://www.php.net/manual/en/function.php-sapi-name.php
 */
function php_sapi_name(): string|false {}

/**
 * Return source with stripped comments and whitespace
 * @param string $filename Path to the PHP file.
 * @return string The stripped source code will be returned on success, or an empty string on
 *     failure.
 * @link https://www.php.net/manual/en/function.php-strip-whitespace.php
 */
function php_strip_whitespace(string $filename): string {}

/**
 * Returns information about the operating system PHP is running on
 * @param string $mode `mode` is a single character that defines what information is returned:
 *     `'a'`: This is the default. Returns the same information as the individual modes `'s'` `'n'`
 *     `'r'` `'v'` `'m'` separated by spaces. `'s'`: Operating system name. eg. `FreeBSD`. `'n'`: Host
 *     name. eg. `localhost.example.com`. `'r'`: Release name.
 * @return string Returns the description, as a string.
 * @link https://www.php.net/manual/en/function.php-uname.php
 */
function php_uname(string $mode = 'a'): string {}

/**
 * Children of this class are passed to `stream_filter_register`. Note that the __construct method
 *     is not called; instead, `php_user_filter::onCreate` should be used for initialization.
 * @link https://www.php.net/manual/en/class.php-user-filter.php
 */
class php_user_filter
{
    /**
     * Name of the filter registered by `stream_filter_append`.
     * @var string
     */
    public $filtername;

    /**
     * Extra argument passed to `stream_filter_append()` or `stream_filter_prepend()`
     * when creating this filter.
     * @var mixed
     */
    public $params;

    /**
     * Stream resource to which this filter is attached.
     * @var mixed
     */
    public $stream;

    /**
     * Called when applying the filter
     * @param mixed $in `in` is a resource pointing to a `bucket brigade` which contains one or more
     *     `bucket` objects containing data to be filtered.
     * @param mixed $out `out` is a resource pointing to a second `bucket brigade` into which your
     *     modified buckets should be placed.
     * @param mixed $consumed `consumed`, which must always be declared by reference, should be
     *     incremented by the length of the data which your filter reads in and alters. In most cases this
     *     means you will increment `consumed` by `$bucket->datalen` for each `$bucket`.
     * @param bool $closing If the stream is in the process of closing (and therefore this is the last
     *     pass through the filterchain), the `closing` parameter will be set to `true`.
     * @return int The `filter` method must return one of three values upon completion. Return Value
     *     Meaning `PSFS_PASS_ON` Filter processed successfully with data available in the `out` `bucket
     *     brigade`. `PSFS_FEED_ME` Filter processed successfully, however no data was available to
     *     return.
     * @link https://www.php.net/manual/en/php-user-filter.filter.php
     */
    public function filter($in, $out, &$consumed, bool $closing): int {}

    /**
     * Called when closing the filter
     * @return void Return value is ignored.
     * @link https://www.php.net/manual/en/php-user-filter.onclose.php
     */
    public function onClose(): void {}

    /**
     * Called when creating the filter
     * @return bool Your implementation of this method should return `false` on failure, or `true` on
     *     success.
     * @link https://www.php.net/manual/en/php-user-filter.oncreate.php
     */
    public function onCreate(): bool {}
}

/**
 * Prints out the credits for PHP
 * @param int $flags To generate a custom credits page, you may want to use the `flags` parameter.
 * @link https://www.php.net/manual/en/function.phpcredits.php
 */
function phpcredits(int $flags = CREDITS_ALL): true {}

/**
 * Outputs information about PHP's configuration
 * @param int $flags The output may be customized by passing one or more of the following
 *     constants bitwise values summed together in the optional `flags` parameter. One can also
 *     combine the respective constants or bitwise values together with the bitwise or operator.
 * @link https://www.php.net/manual/en/function.phpinfo.php
 */
function phpinfo(int $flags = INFO_ALL): true {}

/**
 * Gets the current PHP version
 * @param ?string $extension An optional extension name.
 * @return string|false Returns the current PHP version as a `string`. If a `string` argument is
 *     provided for `extension` parameter, `phpversion` returns the version of that extension, or
 *     `false` if there is no version information associated or the extension isn't enabled.
 * @link https://www.php.net/manual/en/function.phpversion.php
 */
function phpversion(?string $extension = NULL): string|false {}

/**
 * Get value of pi
 * @return float The value of pi as float.
 * @link https://www.php.net/manual/en/function.pi.php
 */
function pi(): float {}

/**
 * Opens process file pointer
 * @param string $command The command
 * @param string $mode The mode. Either `'r'` for reading, or `'w'` for writing.
 * @return mixed Returns a file pointer identical to that returned by `fopen`, except that it is
 *     unidirectional (may only be used for reading or writing) and must be closed with `pclose`. This
 *     pointer may be used with `fgets`, `fgetss`, and `fwrite`.
 * @link https://www.php.net/manual/en/function.popen.php
 */
function popen(string $command, string $mode) {}

/**
 * `current`
 * @link https://www.php.net/manual/en/function.pos.php
 */
function pos(object|array $array): mixed {}

/**
 * Exponential expression
 * @param mixed $num The base to use
 * @param mixed $exponent The exponent
 * @return object|int|float `num` raised to the power of `exponent`. If both arguments are
 *     integers, the exponent is not negative and the result can be represented as an integer, the
 *     result will be returned with `int` type, otherwise it will be returned as a `float`.
 * @link https://www.php.net/manual/en/function.pow.php
 */
function pow(mixed $num, mixed $exponent): object|int|float {}

/**
 * Rewind the internal array pointer
 * @param object|array $array The input array.
 * @return mixed Returns the array value in the previous place that's pointed to by the internal
 *     array pointer, or `false` if there are no more elements.
 * @link https://www.php.net/manual/en/function.prev.php
 */
function prev(object|array &$array): mixed {}

/**
 * Prints human-readable information about a variable
 * @param mixed $value The expression to be printed.
 * @param bool $return If you would like to capture the output of `print_r`, use the `return`
 *     parameter. When this parameter is set to `true`, `print_r` will return the information rather
 *     than print it.
 * @return string|true If given a `string`, `int` or `float`, the value itself will be printed. If
 *     given an `array`, values will be presented in a format that shows keys and elements. Similar
 *     notation is used for `object`s.
 * @link https://www.php.net/manual/en/function.print-r.php
 */
function print_r(mixed $value, bool $return = false): string|true {}

/**
 * Output a formatted string
 * @return int Returns the length of the outputted string.
 * @link https://www.php.net/manual/en/function.printf.php
 */
function printf(string $format, mixed ...$values): int {}

/**
 * Close pipes to a process opened by `proc_open`, wait for it to terminate, and return its exit
 *     code
 * @param mixed $process The `proc_open` `resource` that will be closed.
 * @return int Returns the termination status of the process that was run. In case of an error,
 *     `-1` is returned.
 * @link https://www.php.net/manual/en/function.proc-close.php
 */
function proc_close($process): int {}

/**
 * Get information about a process opened by `proc_open`
 * @param mixed $process The `proc_open` `resource` that will be evaluated.
 * @return array An `array` of collected information. The returned array contains the following
 *     elements:
 * @link https://www.php.net/manual/en/function.proc-get-status.php
 */
function proc_get_status($process): array {}

/**
 * Change the priority of the current process
 * @param int $priority The new priority value, the value of this may differ on platforms.
 * @return bool Returns true on success or false on failure. If an error occurs, like the user
 *     lacks permission to change the priority, an error of level `E_WARNING` is also generated.
 * @link https://www.php.net/manual/en/function.proc-nice.php
 */
function proc_nice(int $priority): bool {}

/**
 * Execute a command and open file pointers for input/output
 * @param array|string $command The commandline to execute as `string`. Special characters have to
 *     be properly escaped, and proper quoting has to be applied.
 * @param array $descriptor_spec An indexed array where the key represents the descriptor number
 *     and the value represents how PHP will pass that descriptor to the child process. 0 is stdin, 1
 *     is stdout, while 2 is stderr.
 * @param mixed $pipes Will be set to an indexed array of file pointers that correspond to PHP's
 *     end of any pipes that are created.
 * @param ?string $cwd The initial working dir for the command. This must be an absolute directory
 *     path, or `null` if you want to use the default value (the working dir of the current PHP
 *     process)
 * @param ?array $env_vars An array with the environment variables for the command that will be
 *     run, or `null` to use the same environment as the current PHP process
 * @param ?array $options Allows you to specify additional options.
 * @return mixed Returns a resource representing the process, which should be freed using
 *     `proc_close` when you are finished with it. On failure returns `false`.
 * @link https://www.php.net/manual/en/function.proc-open.php
 */
function proc_open(array|string $command, array $descriptor_spec, &$pipes, ?string $cwd = NULL, ?array $env_vars = NULL, ?array $options = NULL) {}

/**
 * Kills a process opened by proc_open
 * @param mixed $process The `proc_open` `resource` that will be closed.
 * @param int $signal This optional parameter is only useful on POSIX operating systems; you may
 *     specify a signal to send to the process using the `kill(2)` system call. The default is
 *     `SIGTERM`.
 * @return bool Returns the termination status of the process that was run.
 * @link https://www.php.net/manual/en/function.proc-terminate.php
 */
function proc_terminate($process, int $signal = 15): bool {}

/**
 * Sets the value of an environment variable
 * @param string $assignment The setting, like `"FOO=BAR"`
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.putenv.php
 */
function putenv(string $assignment): bool {}

/**
 * Convert a quoted-printable string to an 8 bit string
 * @param string $string The input string.
 * @return string Returns the 8-bit binary string.
 * @link https://www.php.net/manual/en/function.quoted-printable-decode.php
 */
function quoted_printable_decode(string $string): string {}

/**
 * Convert a 8 bit string to a quoted-printable string
 * @param string $string The input string.
 * @return string Returns the encoded string.
 * @link https://www.php.net/manual/en/function.quoted-printable-encode.php
 */
function quoted_printable_encode(string $string): string {}

/**
 * Quote meta characters
 * @param string $string The input string.
 * @return string Returns the string with meta characters quoted. If an empty string is given as
 *     `string`, an empty string is returned.
 * @link https://www.php.net/manual/en/function.quotemeta.php
 */
function quotemeta(string $string): string {}

/**
 * Converts the radian number to the equivalent number in degrees
 * @param float $num A radian value
 * @return float The equivalent of `num` in degrees
 * @link https://www.php.net/manual/en/function.rad2deg.php
 */
function rad2deg(float $num): float {}

/**
 * Create an array containing a range of elements
 * @param string|int|float $start First value of the sequence.
 * @param string|int|float $end Last possible value of the sequence.
 * @param int|float $step `step` indicates by how much is the produced sequence progressed between
 *     values of the sequence.
 * @return array Returns a sequence of elements as an `array` with the first element being `start`
 *     going up to `end`, with each value of the sequence being `step` values apart.
 * @link https://www.php.net/manual/en/function.range.php
 */
function range(string|int|float $start, string|int|float $end, int|float $step = 1): array {}

/**
 * Decode URL-encoded strings
 * @param string $string The URL to be decoded.
 * @return string Returns the decoded URL, as a string.
 * @link https://www.php.net/manual/en/function.rawurldecode.php
 */
function rawurldecode(string $string): string {}

/**
 * URL-encode according to RFC 3986
 * @param string $string The URL to be encoded.
 * @return string Returns a string in which all non-alphanumeric characters except `-_.~` have
 *     been replaced with a percent (`%`) sign followed by two hex digits.
 * @link https://www.php.net/manual/en/function.rawurlencode.php
 */
function rawurlencode(string $string): string {}

/**
 * Read entry from directory handle
 * @param mixed $dir_handle A directory handle `resource` previously opened with `opendir`. If
 *     `dir_handle` is `null` the last handle opened using `opendir` will be used.
 * @return string|false Returns the entry name on success,Returns false on failure..
 * @link https://www.php.net/manual/en/function.readdir.php
 */
function readdir($dir_handle = NULL): string|false {}

/**
 * Outputs a file
 * @param string $filename The filename being read.
 * @param bool $use_include_path You can use the optional second parameter and set it to `true`,
 *     if you want to search for the file in the include_path, too.
 * @return int|false Returns the number of bytes read from the file on success, Returns false on
 *     failure.
 * @link https://www.php.net/manual/en/function.readfile.php
 */
function readfile(string $filename, bool $use_include_path = false, $context = NULL): int|false {}

/**
 * Returns the target of a symbolic link
 * @param string $path The symbolic link path.
 * @return string|false Returns the contents of the symbolic link path or `false` on error.
 * @link https://www.php.net/manual/en/function.readlink.php
 */
function readlink(string $path): string|false {}

/**
 * Returns canonicalized absolute pathname
 * @param string $path The path being checked. Whilst a path must be supplied, the value can be an
 *     empty string. In this case, the value is interpreted as the current directory.
 * @return string|false Returns the canonicalized absolute pathname on success. The resulting path
 *     will have no symbolic link, `/./` or `/../` components. Trailing delimiters, such as `\` and
 *     `/`, are also removed.
 * @link https://www.php.net/manual/en/function.realpath.php
 */
function realpath(string $path): string|false {}

/**
 * Get realpath cache entries
 * @return array Returns an array of realpath cache entries. The keys are original path entries,
 *     and the values are arrays of data items, containing the resolved path, expiration date, and
 *     other options kept in the cache.
 * @link https://www.php.net/manual/en/function.realpath-cache-get.php
 */
function realpath_cache_get(): array {}

/**
 * Get realpath cache size
 * @return int Returns how much memory realpath cache is using.
 * @link https://www.php.net/manual/en/function.realpath-cache-size.php
 */
function realpath_cache_size(): int {}

/**
 * Register a function for execution on shutdown
 * @param callable $callback The shutdown callback to register.
 * @param mixed $args It is possible to pass parameters to the shutdown function by passing
 *     additional parameters.
 * @link https://www.php.net/manual/en/function.register-shutdown-function.php
 */
function register_shutdown_function(callable $callback, mixed ...$args): void {}

/**
 * Register a function for execution on each tick
 * @param callable $callback The function to register.
 * @link https://www.php.net/manual/en/function.register-tick-function.php
 */
function register_tick_function(callable $callback, mixed ...$args): bool {}

/**
 * Renames a file or directory
 * @param string $from The old name.
 * @param string $to The new name. On Windows, if `to` already exists, it must be writable.
 *     Otherwise `rename` fails and issues `E_WARNING`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.rename.php
 */
function rename(string $from, string $to, $context = NULL): bool {}

/**
 * Read and parse the request body and return the result
 * @param ?array $options The `options` parameter accepts an associative array to override the
 *     following global settings for parsing of the request body.
 * @return array `request_parse_body` returns an array pair with the equivalent of `$_POST` at
 *     index `0` and `$_FILES` at index `1`.
 * @link https://www.php.net/manual/en/function.request-parse-body.php
 */
function request_parse_body(?array $options = NULL): array {}

/**
 * Set the internal pointer of an array to its first element
 * @param object|array $array The input array.
 * @return mixed Returns the value of the first array element, or `false` if the array is empty.
 * @link https://www.php.net/manual/en/function.reset.php
 */
function reset(object|array &$array): mixed {}

/**
 * Rewind the position of a file pointer
 * @param mixed $stream The file pointer must be valid, and must point to a file successfully
 *     opened by `fopen`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.rewind.php
 */
function rewind($stream): bool {}

/**
 * Rewind directory handle
 * @param mixed $dir_handle A directory handle `resource` previously opened with `opendir`. If
 *     `dir_handle` is `null` the last handle opened using `opendir` will be used.
 * @link https://www.php.net/manual/en/function.rewinddir.php
 */
function rewinddir($dir_handle = NULL): void {}

/**
 * Removes directory
 * @param string $directory Path to the directory.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.rmdir.php
 */
function rmdir(string $directory, $context = NULL): bool {}

/**
 * Rounds a float
 * @param int|float $num The value to round.
 * @param int $precision The optional number of decimal digits to round to.
 * @param RoundingMode|int $mode Use RoundingMode or one of the following constants to specify the
 *     mode in which rounding occurs. `PHP_ROUND_HALF_UP` Rounds `num` away from zero when it is half
 *     way there, making 1.5 into 2 and -1.5 into -2. `PHP_ROUND_HALF_DOWN` Rounds `num` towards zero
 *     when it is half way there, making 1.5 into 1 and -1.5 into -1.
 * @return float The value rounded to the given `precision` as a `float`.
 * @link https://www.php.net/manual/en/function.round.php
 */
function round(int|float $num, int $precision = 0, RoundingMode|int $mode = RoundingMode::HalfAwayFromZero): float {}

/**
 * Sort an array in descending order
 * @param array $array The input array.
 * @link https://www.php.net/manual/en/function.rsort.php
 */
function rsort(array &$array, int $flags = SORT_REGULAR): true {}

/**
 * Strip whitespace (or other characters) from the end of a string
 * @param string $string The input string.
 * @return string Returns the modified string.
 * @link https://www.php.net/manual/en/function.rtrim.php
 */
function rtrim(string $string, string $characters = ' 
	' . "\0" . ''): string {}

/**
 * List files and directories inside the specified path
 * @param string $directory The directory that will be scanned.
 * @param int $sorting_order By default, the sorted order is alphabetical in ascending order. If
 *     the optional `sorting_order` is set to `SCANDIR_SORT_DESCENDING`, then the sort order is
 *     alphabetical in descending order. If it is set to `SCANDIR_SORT_NONE` then the result is
 *     unsorted.
 * @param mixed $context For a description of the `context` parameter, refer to the streams
 *     section of the manual.
 * @return array|false Returns an `array` of filenames on success, or `false` on failure. If
 *     `directory` is not a directory, then boolean `false` is returned, and an error of level
 *     `E_WARNING` is generated.
 * @link https://www.php.net/manual/en/function.scandir.php
 */
function scandir(string $directory, int $sorting_order = SCANDIR_SORT_ASCENDING, $context = NULL): array|false {}

/**
 * Generates a storable representation of a value
 * @param mixed $value The value to be serialized. `serialize` handles all types, except the
 *     `resource`-type and some `object`s (see note below). You can even `serialize` arrays that
 *     contain references to itself. Circular references inside the array/object you are serializing
 *     will also be stored. Any other reference will be lost.
 * @return string Returns a string containing a byte-stream representation of `value` that can be
 *     stored anywhere.
 * @link https://www.php.net/manual/en/function.serialize.php
 */
function serialize(mixed $value): string {}

/**
 * `stream_set_write_buffer`
 * @link https://www.php.net/manual/en/function.set-file-buffer.php
 */
function set_file_buffer($stream, int $size): int {}

/**
 * Sets the include_path configuration option
 * @param string $include_path The new value for the include_path
 * @return string|false Returns the old include_path on successReturns false on failure..
 * @link https://www.php.net/manual/en/function.set-include-path.php
 */
function set_include_path(string $include_path): string|false {}

/**
 * Limits the maximum execution time
 * @param int $seconds The maximum execution time, in seconds. If set to zero, no time limit is
 *     imposed.
 * @return bool Returns `true` on success, or `false` on failure.
 * @link https://www.php.net/manual/en/function.set-time-limit.php
 */
function set_time_limit(int $seconds): bool {}

/**
 * Send a cookie
 * @param string $name The name of the cookie.
 * @param string $value The value of the cookie. This value is stored on the clients computer; do
 *     not store sensitive information. Assuming the `name` is `'cookiename'`, this value is retrieved
 *     through `$_COOKIE['cookiename']`
 * @param array|int $expires_or_options The time the cookie expires. This is a Unix timestamp so
 *     is in number of seconds since the epoch. One way to set this is by adding the number of seconds
 *     before the cookie should expire to the result of calling `time`. For instance,
 *     `time()+60*60*24*30` will set the cookie to expire in 30 days.
 * @param string $path The path on the server in which the cookie will be available on. If set to
 *     `'/'`, the cookie will be available within the entire `domain`. If set to `'/foo/'`, the cookie
 *     will only be available within the `/foo/` directory and all sub-directories such as `/foo/bar/`
 *     of `domain`.
 * @param string $domain The (sub)domain that the cookie is available to. Setting this to a
 *     subdomain (such as `'www.example.com'`) will make the cookie available to that subdomain and
 *     all other sub-domains of it (i.e. w2.www.example.com).
 * @param bool $secure Indicates that the cookie should only be transmitted over a secure HTTPS
 *     connection from the client. When set to `true`, the cookie will only be set if a secure
 *     connection exists. On the server-side, it's on the programmer to send this kind of cookie only
 *     on secure connection (e.g. with respect to `$_SERVER["HTTPS"]`).
 * @param bool $httponly When `true` the cookie will be made accessible only through the HTTP
 *     protocol. This means that the cookie won't be accessible by scripting languages, such as
 *     JavaScript.
 * @return bool If output exists prior to calling this function, `setcookie` will fail, emit an
 *     `E_WARNING`, and return `false`. If `setcookie` successfully runs, it will return `true`. This
 *     does not indicate whether the user accepted the cookie.
 * @link https://www.php.net/manual/en/function.setcookie.php
 */
function setcookie(string $name, string $value = '', array|int $expires_or_options = 0, string $path = '', string $domain = '', bool $secure = false, bool $httponly = false): bool {}

/**
 * Set locale information
 * @param mixed $locales If `locales` is the empty string `""` or is `null`, the locale names will
 *     be set from the values of environment variables with the same names as the above categories, or
 *     from "LANG".
 * @param mixed $rest Optional string parameters to try as locale settings until success.
 * @return string|false Returns the new current locale, or `false` if the locale functionality is
 *     not implemented on your platform, the specified locale does not exist or the category name is
 *     invalid.
 * @link https://www.php.net/manual/en/function.setlocale.php
 */
function setlocale(int $category, $locales, ...$rest): string|false {}

/**
 * Send a cookie without urlencoding the cookie value
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.setrawcookie.php
 */
function setrawcookie(string $name, string $value = '', array|int $expires_or_options = 0, string $path = '', string $domain = '', bool $secure = false, bool $httponly = false): bool {}

/**
 * Set the type of a variable
 * @param mixed $var The variable being converted.
 * @param string $type Possibles values of `type` are: "boolean" or "bool" "integer" or "int"
 *     "float" or "double" "string" "array" "object" "null"
 * @link https://www.php.net/manual/en/function.settype.php
 */
function settype(mixed &$var, string $type): bool {}

/**
 * Calculate the sha1 hash of a string
 * @param string $string The input string.
 * @param bool $binary If the optional `binary` is set to `true`, then the sha1 digest is instead
 *     returned in raw binary format with a length of 20, otherwise the returned value is a
 *     40-character hexadecimal number.
 * @return string Returns the sha1 hash as a string.
 * @link https://www.php.net/manual/en/function.sha1.php
 */
function sha1(string $string, bool $binary = false): string {}

/**
 * Calculate the sha1 hash of a file
 * @param string $filename The filename of the file to hash.
 * @param bool $binary When `true`, returns the digest in raw binary format with a length of 20.
 * @return string|false Returns a string on success, `false` otherwise.
 * @link https://www.php.net/manual/en/function.sha1-file.php
 */
function sha1_file(string $filename, bool $binary = false): string|false {}

/**
 * Execute command via shell and return the complete output as a string
 * @param string $command The command that will be executed.
 * @return string|false|null A `string` containing the output from the executed command, `false`
 *     if the pipe cannot be established or `null` if an error occurs or the command produces no
 *     output.
 * @link https://www.php.net/manual/en/function.shell-exec.php
 */
function shell_exec(string $command): string|false|null {}

/**
 * `highlight_file`
 * @link https://www.php.net/manual/en/function.show-source.php
 */
function show_source(string $filename, bool $return = false): string|bool {}

/**
 * Shuffle an array
 * @param array $array The array.
 * @link https://www.php.net/manual/en/function.shuffle.php
 */
function shuffle(array &$array): true {}

/**
 * Calculate the similarity between two strings
 * @param string $string1 The first string.
 * @param string $string2 The second string.
 * @param mixed $percent By passing a reference as third argument, `similar_text` will calculate
 *     the similarity in percent, by dividing the result of `similar_text` by the average of the
 *     lengths of the given strings times `100`.
 * @return int Returns the number of matching chars in both strings.
 * @link https://www.php.net/manual/en/function.similar-text.php
 */
function similar_text(string $string1, string $string2, &$percent = NULL): int {}

/**
 * Sine
 * @param float $num A value in radians
 * @return float The sine of `num`
 * @link https://www.php.net/manual/en/function.sin.php
 */
function sin(float $num): float {}

/**
 * Hyperbolic sine
 * @param float $num The argument to process
 * @return float The hyperbolic sine of `num`
 * @link https://www.php.net/manual/en/function.sinh.php
 */
function sinh(float $num): float {}

/**
 * `count`
 * @link https://www.php.net/manual/en/function.sizeof.php
 */
function sizeof(Countable|array $value, int $mode = COUNT_NORMAL): int {}

/**
 * Delay execution
 * @param int $seconds Halt time in seconds (must be greater than or equal to `0`).
 * @return int Returns `0` when the requested sleep time has elapsed.
 * @link https://www.php.net/manual/en/function.sleep.php
 */
function sleep(int $seconds): int {}

/**
 * `stream_get_meta_data`
 * @link https://www.php.net/manual/en/function.socket-get-status.php
 */
function socket_get_status($stream): array {}

/**
 * `stream_set_blocking`
 * @link https://www.php.net/manual/en/function.socket-set-blocking.php
 */
function socket_set_blocking($stream, bool $enable): bool {}

/**
 * **Deprecated since 8.5.** use stream_set_timeout() instead
 * `stream_set_timeout`
 * @link https://www.php.net/manual/en/function.socket-set-timeout.php
 */
function socket_set_timeout($stream, int $seconds, int $microseconds = 0): bool {}

/**
 * Sort an array in ascending order
 * @param array $array The input array.
 * @link https://www.php.net/manual/en/function.sort.php
 */
function sort(array &$array, int $flags = SORT_REGULAR): true {}

/**
 * Calculate the soundex key of a string
 * @param string $string The input string.
 * @return string Returns the soundex key as a `string` with four characters. If at least one
 *     letter is contained in `string`, the returned string starts with a letter. Otherwise `"0000"`
 *     is returned.
 * @link https://www.php.net/manual/en/function.soundex.php
 */
function soundex(string $string): string {}

/**
 * Return a formatted string
 * @return string Returns a string produced according to the formatting string `format`.
 * @link https://www.php.net/manual/en/function.sprintf.php
 */
function sprintf(string $format, mixed ...$values): string {}

/**
 * Square root
 * @param float $num The argument to process
 * @return float The square root of `num` or the special value `NAN` for negative numbers.
 * @link https://www.php.net/manual/en/function.sqrt.php
 */
function sqrt(float $num): float {}

/**
 * Parses input from a string according to a format
 * @param string $string The input `string` being parsed.
 * @param mixed $vars Optionally pass in variables by reference that will contain the parsed
 *     values.
 * @return array|int|null If only two parameters were passed to this function, the values parsed
 *     will be returned as an `array`. Otherwise, if optional parameters are passed, the function will
 *     return the number of assigned values. The optional parameters must be passed by reference.
 * @link https://www.php.net/manual/en/function.sscanf.php
 */
function sscanf(string $string, string $format, mixed &...$vars): array|int|null {}

/**
 * Gives information about a file
 * @param string $filename Path to the file.
 * @link https://www.php.net/manual/en/function.stat.php
 */
function stat(string $filename): array|false {}

/**
 * Check for a case-sensitive substring. An empty needle always matches.
 * @param string $haystack The string to search in.
 * @param string $needle The substring to search for in the `haystack`.
 * @return bool Returns `true` if `needle` is in `haystack`, `false` otherwise.
 * @link https://www.php.net/manual/en/function.str-contains.php
 */
function str_contains(string $haystack, string $needle): bool {}

/**
 * Decrement an alphanumeric string
 * @param string $string The input string.
 * @return string Returns the decremented alphanumeric ASCII string.
 * @link https://www.php.net/manual/en/function.str-decrement.php
 */
function str_decrement(string $string): string {}

/**
 * Checks if a string ends with a given substring
 * @param string $haystack The string to search in.
 * @param string $needle The substring to search for in the `haystack`.
 * @return bool Returns `true` if `haystack` ends with `needle`, `false` otherwise.
 * @link https://www.php.net/manual/en/function.str-ends-with.php
 */
function str_ends_with(string $haystack, string $needle): bool {}

/**
 * Parse a CSV string into an array
 * @param string $string The string to parse.
 * @return array Returns an indexed array containing the fields read.
 * @link https://www.php.net/manual/en/function.str-getcsv.php
 */
function str_getcsv(string $string, string $separator = ',', string $enclosure = '"', string $escape = '\\'): array {}

/**
 * Increment an alphanumeric string
 * @param string $string The input string.
 * @return string Returns the incremented alphanumeric ASCII string.
 * @link https://www.php.net/manual/en/function.str-increment.php
 */
function str_increment(string $string): string {}

/**
 * Case-insensitive version of `str_replace`
 * @param array|string $search The value being searched for, otherwise known as the needle. An
 *     array may be used to designate multiple needles.
 * @param array|string $replace The replacement value that replaces found `search` values. An
 *     array may be used to designate multiple replacements.
 * @param array|string $subject The string or array being searched and replaced on, otherwise
 *     known as the haystack.
 * @param mixed $count If passed, this will be set to the number of replacements performed.
 * @return array|string Returns a string or an array of replacements.
 * @link https://www.php.net/manual/en/function.str-ireplace.php
 */
function str_ireplace(array|string $search, array|string $replace, array|string $subject, &$count = NULL): array|string {}

/**
 * Pad a string to a certain length with another string
 * @param string $string The input string.
 * @param int $length The desired length of the final padded string. If the value of `length` is
 *     negative, less than, or equal to the length of the input string, no padding takes place, and
 *     `string` will be returned.
 * @param int $pad_type Optional argument `pad_type` can be `STR_PAD_RIGHT`, `STR_PAD_LEFT`, or
 *     `STR_PAD_BOTH`. If `pad_type` is not specified it is assumed to be `STR_PAD_RIGHT`.
 * @return string Returns the padded string.
 * @link https://www.php.net/manual/en/function.str-pad.php
 */
function str_pad(string $string, int $length, string $pad_string = ' ', int $pad_type = STR_PAD_RIGHT): string {}

/**
 * Repeat `$string` the requested number of times.
 *
 * **Example**
 *
 * `str_repeat("ab", 3)` produces `"ababab"`.
 * @param string $string The string to be repeated.
 * @param int $times Number of times the `string` string should be repeated.
 * @return string Returns the repeated string.
 * @link https://www.php.net/manual/en/function.str-repeat.php
 */
function str_repeat(string $string, int $times): string {}

/**
 * Replace all occurrences of the search values. Use `$count` to obtain the number of
 *     replacements.
 * @param array|string $search The value being searched for, otherwise known as the needle. An
 *     array may be used to designate multiple needles.
 * @param array|string $replace The replacement value that replaces found `search` values. An
 *     array may be used to designate multiple replacements.
 * @param array|string $subject The string or array being searched and replaced on, otherwise
 *     known as the haystack.
 * @param mixed $count If passed, this will be set to the number of replacements performed.
 * @return array|string This function returns a string or an array with the replaced values.
 * @link https://www.php.net/manual/en/function.str-replace.php
 */
function str_replace(array|string $search, array|string $replace, array|string $subject, &$count = NULL): array|string {}

/**
 * Perform the rot13 transform on a string
 * @param string $string The input string.
 * @return string Returns the ROT13 version of the given string.
 * @link https://www.php.net/manual/en/function.str-rot13.php
 */
function str_rot13(string $string): string {}

/**
 * Randomly shuffles a string
 * @param string $string The input string.
 * @return string Returns the shuffled string.
 * @link https://www.php.net/manual/en/function.str-shuffle.php
 */
function str_shuffle(string $string): string {}

/**
 * Convert a string to an array
 * @param string $string The input string.
 * @param int $length Maximum length of the chunk.
 * @return array If the optional `length` parameter is specified, the returned array will be
 *     broken down into chunks with each being `length` in length, except the final chunk which may be
 *     shorter if the string does not divide evenly. The default `length` is `1`, meaning every chunk
 *     will be one byte in size.
 * @link https://www.php.net/manual/en/function.str-split.php
 */
function str_split(string $string, int $length = 1): array {}

/**
 * Checks if a string starts with a given substring
 * @param string $haystack The string to search in.
 * @param string $needle The substring to search for in the `haystack`.
 * @return bool Returns `true` if `haystack` begins with `needle`, `false` otherwise.
 * @link https://www.php.net/manual/en/function.str-starts-with.php
 */
function str_starts_with(string $haystack, string $needle): bool {}

/**
 * Return information about words used in a string
 * @param string $string The string
 * @param int $format Specify the return value of this function.
 * @param ?string $characters A list of additional characters which will be considered as 'word'
 * @return array|int Returns an array or an integer, depending on the `format` chosen.
 * @link https://www.php.net/manual/en/function.str-word-count.php
 */
function str_word_count(string $string, int $format = 0, ?string $characters = NULL): array|int {}

/**
 * `strstr`
 * @link https://www.php.net/manual/en/function.strchr.php
 */
function strchr(string $haystack, string $needle, bool $before_needle = false): string|false {}

/**
 * Locale based string comparison
 * @param string $string1 The first string.
 * @param string $string2 The second string.
 * @return int Returns < 0 if `string1` is less than `string2`; > 0 if `string1` is greater than
 *     `string2`, and 0 if they are equal.
 * @link https://www.php.net/manual/en/function.strcoll.php
 */
function strcoll(string $string1, string $string2): int {}

/**
 * Find length of initial segment not matching mask
 * @param string $string The string to examine.
 * @param string $characters The string containing every disallowed character.
 * @param int $offset The position in `string` to start searching.
 * @param ?int $length The length of the segment from `string` to examine.
 * @return int Returns the length of the initial segment of `string` which consists entirely of
 *     characters not in `characters`.
 * @link https://www.php.net/manual/en/function.strcspn.php
 */
function strcspn(string $string, string $characters, int $offset = 0, ?int $length = NULL): int {}

/**
 * Append bucket to brigade
 * @link https://www.php.net/manual/en/function.stream-bucket-append.php
 */
function stream_bucket_append($brigade, StreamBucket $bucket): void {}

/**
 * Returns a bucket object from the brigade to operate on
 * @param mixed $brigade The brigade to return a bucket object from.
 * @return ?StreamBucket Returns a bucket object or `null`.
 * @link https://www.php.net/manual/en/function.stream-bucket-make-writeable.php
 */
function stream_bucket_make_writeable($brigade): ?StreamBucket {}

/**
 * Create a new bucket for use on the current stream
 * @link https://www.php.net/manual/en/function.stream-bucket-new.php
 */
function stream_bucket_new($stream, string $buffer): StreamBucket {}

/**
 * Prepend bucket to brigade
 * @param mixed $brigade `brigade` is a resource pointing to a `bucket brigade` which contains one
 *     or more `bucket` objects.
 * @param StreamBucket $bucket A bucket object.
 * @link https://www.php.net/manual/en/function.stream-bucket-prepend.php
 */
function stream_bucket_prepend($brigade, StreamBucket $bucket): void {}

/**
 * Creates a stream context
 * @param ?array $options Must be an associative array of associative arrays in the format
 *     `$arr['wrapper']['option'] = $value`, or `null`. Refer to context options for a list of
 *     available wrappers and options.
 * @param ?array $params Must be an associative array in the format `$arr['parameter'] = $value`,
 *     or `null`. Refer to context parameters for a listing of standard stream parameters.
 * @return mixed A stream context `resource`.
 * @link https://www.php.net/manual/en/function.stream-context-create.php
 */
function stream_context_create(?array $options = NULL, ?array $params = NULL) {}

/**
 * Retrieve the default stream context
 * @param ?array $options `options` must be an associative array of associative arrays in the
 *     format `$arr['wrapper']['option'] = $value`, or `null`.
 * @return mixed A stream context `resource`.
 * @link https://www.php.net/manual/en/function.stream-context-get-default.php
 */
function stream_context_get_default(?array $options = NULL) {}

/**
 * Retrieve options for a stream/wrapper/context
 * @param mixed $stream_or_context The `stream` or `context` to get options from
 * @return array Returns an associative array with the options.
 * @link https://www.php.net/manual/en/function.stream-context-get-options.php
 */
function stream_context_get_options($stream_or_context): array {}

/**
 * Retrieves parameters from a context
 * @param mixed $context A stream `resource` or a context `resource`
 * @return array Returns an associate array containing all context options and parameters.
 * @link https://www.php.net/manual/en/function.stream-context-get-params.php
 */
function stream_context_get_params($context): array {}

/**
 * Set the default stream context
 * @param array $options The options to set for the default context.
 * @return mixed Returns the default stream context.
 * @link https://www.php.net/manual/en/function.stream-context-set-default.php
 */
function stream_context_set_default(array $options) {}

/**
 * Sets an option for a stream/wrapper/context
 * @param mixed $context The stream or context resource to apply the options to.
 * @param ?string $option_name The name of the option.
 * @param mixed $value The value of the option.
 * @link https://www.php.net/manual/en/function.stream-context-set-option.php
 */
function stream_context_set_option($context, array|string $wrapper_or_options, ?string $option_name = NULL, mixed $value = null): true {}

/**
 * Sets options on the specified context
 * @param mixed $context The stream or context resource to apply the options to.
 * @param array $options The options to set for `context`.
 * @return true Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.stream-context-set-options.php
 */
function stream_context_set_options($context, array $options): true {}

/**
 * Set parameters for a stream/wrapper/context
 * @param mixed $context The stream or context to apply the parameters too.
 * @param array $params An associative array of parameters to be set in the following format:
 *     `$params['paramname'] = "paramvalue";`.
 * @return true Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.stream-context-set-params.php
 */
function stream_context_set_params($context, array $params): true {}

/**
 * Copies data from one stream to another
 * @param mixed $from The source stream
 * @param mixed $to The destination stream
 * @param ?int $length Maximum bytes to copy. By default all bytes left are copied.
 * @param int $offset If greater than `0`, the position in `from`, counted from the start of the
 *     stream, at which to start copying: `from` is first moved to that position, as with `fseek` and
 *     `SEEK_SET`. If `0` (the default) or negative, no seek is performed and copying starts at the
 *     current position in `from`.
 * @return int|false Returns the total count of bytes copied,Returns false on failure..
 * @link https://www.php.net/manual/en/function.stream-copy-to-stream.php
 */
function stream_copy_to_stream($from, $to, ?int $length = NULL, int $offset = 0): int|false {}

/**
 * Attach a filter to a stream
 * @param mixed $stream The target stream.
 * @param string $filter_name The filter name.
 * @param int $mode By default, `stream_filter_append` will attach the filter to the `read filter
 *     chain` if the file was opened for reading (i.e. File Mode: `r`, and/or `+`). The filter will
 *     also be attached to the `write filter chain` if the file was opened for writing (i.e. File
 *     Mode: `w`, `a`, and/or `+`).
 * @param mixed $params This filter will be added with the specified `params` to the end of the
 *     list and will therefore be called last during stream operations. To add a filter to the
 *     beginning of the list, use `stream_filter_prepend`.
 * @return mixed Returns a resource on success or `false` on failure. The resource can be used to
 *     refer to this filter instance during a call to `stream_filter_remove`.
 * @link https://www.php.net/manual/en/function.stream-filter-append.php
 */
function stream_filter_append($stream, string $filter_name, int $mode = 0, mixed $params = null) {}

/**
 * Attach a filter to a stream
 * @param mixed $stream The target stream.
 * @param string $filter_name The filter name.
 * @param int $mode By default, `stream_filter_prepend` will attach the filter to the `read filter
 *     chain` if the file was opened for reading (i.e. File Mode: `r`, and/or `+`). The filter will
 *     also be attached to the `write filter chain` if the file was opened for writing (i.e. File
 *     Mode: `w`, `a`, and/or `+`).
 * @param mixed $params This filter will be added with the specified `params` to the beginning of
 *     the list and will therefore be called first during stream operations. To add a filter to the
 *     end of the list, use `stream_filter_append`.
 * @return mixed Returns a resource on success or `false` on failure. The resource can be used to
 *     refer to this filter instance during a call to `stream_filter_remove`.
 * @link https://www.php.net/manual/en/function.stream-filter-prepend.php
 */
function stream_filter_prepend($stream, string $filter_name, int $mode = 0, mixed $params = null) {}

/**
 * Register a user defined stream filter
 * @param string $filter_name The filter name to be registered.
 * @param string $class To implement a filter, you need to define a class as an extension of
 *     `php_user_filter` with a number of member functions.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.stream-filter-register.php
 */
function stream_filter_register(string $filter_name, string $class): bool {}

/**
 * Remove a filter from a stream
 * @param mixed $stream_filter The stream filter to be removed.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.stream-filter-remove.php
 */
function stream_filter_remove($stream_filter): bool {}

/**
 * Reads remainder of a stream into a string
 * @param mixed $stream A stream resource (e.g. returned from `fopen`)
 * @param ?int $length The maximum bytes to read. Defaults to `null` (read all the remaining
 *     buffer).
 * @param int $offset Seek to the specified offset before reading. If this number is negative, no
 *     seeking will occur and reading will start from the current position.
 * @return string|false Returns a stringReturns false on failure..
 * @link https://www.php.net/manual/en/function.stream-get-contents.php
 */
function stream_get_contents($stream, ?int $length = NULL, int $offset = -1): string|false {}

/**
 * Retrieve list of registered filters
 * @return array Returns an indexed array containing the name of all stream filters available.
 * @link https://www.php.net/manual/en/function.stream-get-filters.php
 */
function stream_get_filters(): array {}

/**
 * Gets line from stream resource up to a given delimiter
 * @param mixed $stream A valid file handle.
 * @param int $length The maximum number of bytes to read from the handle. Negative values are not
 *     supported. Zero (`0`) means the default socket chunk size, i.e. `8192` bytes.
 * @param string $ending An optional string delimiter.
 * @return string|false Returns a string of up to `length` bytes read from the file pointed to by
 *     `stream`,Returns false on failure..
 * @link https://www.php.net/manual/en/function.stream-get-line.php
 */
function stream_get_line($stream, int $length, string $ending = ''): string|false {}

/**
 * Retrieves header/meta data from streams/file pointers
 * @param mixed $stream The stream can be any stream created by `fopen`, `fsockopen` `pfsockopen`
 *     and `stream_socket_client`.
 * @return array The result array contains the following items:
 * @link https://www.php.net/manual/en/function.stream-get-meta-data.php
 */
function stream_get_meta_data($stream): array {}

/**
 * Retrieve list of registered socket transports
 * @return array Returns an indexed array of socket transports names.
 * @link https://www.php.net/manual/en/function.stream-get-transports.php
 */
function stream_get_transports(): array {}

/**
 * Retrieve list of registered streams
 * @return array Returns an indexed array containing the name of all stream wrappers available on
 *     the running system.
 * @link https://www.php.net/manual/en/function.stream-get-wrappers.php
 */
function stream_get_wrappers(): array {}

/**
 * Checks if a stream is a local stream
 * @param mixed $stream The stream `resource` or URL to check.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.stream-is-local.php
 */
function stream_is_local($stream): bool {}

/**
 * Check if a stream is a TTY
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.stream-isatty.php
 */
function stream_isatty($stream): bool {}

/**
 * `stream_wrapper_register`
 * @link https://www.php.net/manual/en/function.stream-register-wrapper.php
 */
function stream_register_wrapper(string $protocol, string $class, int $flags = 0): bool {}

/**
 * Resolve filename against the include path
 * @param string $filename The filename to resolve.
 * @return string|false Returns a `string` containing the resolved absolute filename, Returns
 *     false on failure..
 * @link https://www.php.net/manual/en/function.stream-resolve-include-path.php
 */
function stream_resolve_include_path(string $filename): string|false {}

/**
 * Runs the equivalent of the select() system call on the given arrays of streams with a timeout
 *     specified by seconds and microseconds
 * @param ?array $read The streams listed in the `read` array will be watched to see if characters
 *     become available for reading (more precisely, to see if a read will not block - in particular,
 *     a stream resource is also ready on end-of-file, in which case an `fread` will return a zero
 *     length string).
 * @param ?array $write The streams listed in the `write` array will be watched to see if a write
 *     will not block.
 * @param ?array $except The streams listed in the `except` array will be watched for high
 *     priority exceptional ("out-of-band") data arriving.
 * @param ?int $seconds The `seconds` and `microseconds` together form the timeout parameter,
 *     `seconds` specifies the number of seconds while `microseconds` the number of microseconds. The
 *     `timeout` is an upper bound on the amount of time that `stream_select` will wait before it
 *     returns.
 * @param ?int $microseconds See `seconds` description.
 * @return int|false On success `stream_select` returns the number of stream resources contained
 *     in the modified arrays, which may be zero if the timeout expires before anything interesting
 *     happens. On error `false` is returned and a warning raised (this can happen if the system call
 *     is interrupted by an incoming signal).
 * @link https://www.php.net/manual/en/function.stream-select.php
 */
function stream_select(?array &$read, ?array &$write, ?array &$except, ?int $seconds, ?int $microseconds = NULL): int|false {}

/**
 * Set blocking/non-blocking mode on a stream
 * @param mixed $stream The stream.
 * @param bool $enable If `enable` is `false`, the given stream will be switched to non-blocking
 *     mode, and if `true`, it will be switched to blocking mode. This affects calls like `fgets` and
 *     `fread` that read from the stream.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.stream-set-blocking.php
 */
function stream_set_blocking($stream, bool $enable): bool {}

/**
 * Set the stream chunk size
 * @param mixed $stream The target stream.
 * @param int $size The new chunk size, in bytes.
 * @return int Returns the previous chunk size on success.
 * @link https://www.php.net/manual/en/function.stream-set-chunk-size.php
 */
function stream_set_chunk_size($stream, int $size): int {}

/**
 * Set read file buffering on the given stream
 * @param mixed $stream The file pointer.
 * @param int $size A value of 0 disables read buffering, while a non-zero value enables it. For
 *     streams using PHP's built-in read buffering, the buffer size is determined by the stream's
 *     chunk size, which can be changed with `stream_set_chunk_size`.
 * @return int Returns 0 on success, or another value if the request cannot be honored.
 * @link https://www.php.net/manual/en/function.stream-set-read-buffer.php
 */
function stream_set_read_buffer($stream, int $size): int {}

/**
 * Set timeout period on a stream
 * @param mixed $stream The target stream.
 * @param int $seconds The seconds part of the timeout to be set.
 * @param int $microseconds The microseconds part of the timeout to be set.
 * @return bool Returns true on success or false on failure. For example, the function returns
 *     `false` if `stream` does not support timeouts, as is the case for a regular file.
 * @link https://www.php.net/manual/en/function.stream-set-timeout.php
 */
function stream_set_timeout($stream, int $seconds, int $microseconds = 0): bool {}

/**
 * Sets write file buffering on the given stream
 * @param mixed $stream The file pointer.
 * @param int $size A value of 0 disables write buffering, while a non-zero value requests full
 *     buffering with the given size in bytes. Support for write buffering and the interpretation of
 *     the requested size depend on the stream.
 * @return int Returns 0 on success, or another value if the request cannot be honored.
 * @link https://www.php.net/manual/en/function.stream-set-write-buffer.php
 */
function stream_set_write_buffer($stream, int $size): int {}

/**
 * Accept a connection on a socket created by `stream_socket_server`
 * @param mixed $socket The server socket to accept a connection from.
 * @param ?float $timeout Override the default socket accept timeout. Time should be given in
 *     seconds. By default, default_socket_timeout is used.
 * @param mixed $peer_name Will be set to the name (address) of the client which connected, if
 *     included and available from the selected transport.
 * @return mixed Returns a stream to the accepted socket connectionReturns false on failure..
 * @link https://www.php.net/manual/en/function.stream-socket-accept.php
 */
function stream_socket_accept($socket, ?float $timeout = NULL, &$peer_name = NULL) {}

/**
 * Open Internet or Unix domain socket connection
 * @param string $address Address to the socket to connect to.
 * @param mixed $error_code Will be set to the system level error number if connection fails.
 * @param mixed $error_message Will be set to the system level error message if the connection
 *     fails.
 * @param ?float $timeout Number of seconds until the `connect()` system call should timeout. By
 *     default, default_socket_timeout is used. This parameter only applies when not making
 *     asynchronous connection attempts.
 * @param int $flags Bitmask field which may be set to any combination of connection flags.
 *     Currently the select of connection flags is limited to `STREAM_CLIENT_CONNECT` (default),
 *     `STREAM_CLIENT_ASYNC_CONNECT` and `STREAM_CLIENT_PERSISTENT`.
 * @param mixed $context A valid context resource created with `stream_context_create`.
 * @return mixed On success a stream resource is returned which may be used together with the
 *     other file functions (such as `fgets`, `fgetss`, `fwrite`, `fclose`, and `feof`), `false` on
 *     failure.
 * @link https://www.php.net/manual/en/function.stream-socket-client.php
 */
function stream_socket_client(string $address, &$error_code = NULL, &$error_message = NULL, ?float $timeout = NULL, int $flags = STREAM_CLIENT_CONNECT, $context = NULL) {}

/**
 * Turns encryption on/off on an already connected socket
 * @param mixed $stream The stream resource.
 * @param bool $enable Enable/disable cryptography on the stream.
 * @param ?int $crypto_method Setup encryption on the stream.
 * @param mixed $session_stream Seed the stream with settings from `session_stream`.
 * @return int|bool Returns `true` on success, `false` if negotiation has failed or `0` if there
 *     isn't enough data and you should try again (only for non-blocking sockets).
 * @link https://www.php.net/manual/en/function.stream-socket-enable-crypto.php
 */
function stream_socket_enable_crypto($stream, bool $enable, ?int $crypto_method = NULL, $session_stream = NULL): int|bool {}

/**
 * Retrieve the name of the local or remote sockets
 * @param mixed $socket The socket to get the name of.
 * @param bool $remote If set to `true` the `remote` socket name will be returned, if set to
 *     `false` the `local` socket name will be returned.
 * @return string|false Returns the requested socket nameReturns false on failure.. For example, a
 *     listening socket has no remote peer, so requesting its remote name returns `false`. Passing a
 *     regular file stream as `socket` also returns `false`.
 * @link https://www.php.net/manual/en/function.stream-socket-get-name.php
 */
function stream_socket_get_name($socket, bool $remote): string|false {}

/**
 * Creates a pair of connected, indistinguishable socket streams
 * @param int $domain The protocol family to be used: `STREAM_PF_INET`, `STREAM_PF_INET6` or
 *     `STREAM_PF_UNIX`
 * @param int $type The type of communication to be used: `STREAM_SOCK_DGRAM`, `STREAM_SOCK_RAW`,
 *     `STREAM_SOCK_RDM`, `STREAM_SOCK_SEQPACKET` or `STREAM_SOCK_STREAM`
 * @param int $protocol The protocol to be used: `STREAM_IPPROTO_ICMP`, `STREAM_IPPROTO_IP`,
 *     `STREAM_IPPROTO_RAW`, `STREAM_IPPROTO_TCP` or `STREAM_IPPROTO_UDP`
 * @return array|false Returns an `array` with the two socket resources on success, or `false` on
 *     failure.
 * @link https://www.php.net/manual/en/function.stream-socket-pair.php
 */
function stream_socket_pair(int $domain, int $type, int $protocol): array|false {}

/**
 * Receives data from a socket, connected or not
 * @param mixed $socket The remote socket.
 * @param int $length The number of bytes to receive from the `socket`.
 * @param int $flags The value of `flags` can be any combination of the following: Possible values
 *     for `flags` `STREAM_OOB` Process OOB (`out-of-band`) data. `STREAM_PEEK` Retrieve data from the
 *     socket, but do not consume the buffer. Subsequent calls to `fread` or `stream_socket_recvfrom`
 *     will see the same data.
 * @param mixed $address If `address` is provided it will be populated with the address of the
 *     remote socket.
 * @return string|false Returns the read data, as a string,Returns false on failure..
 * @link https://www.php.net/manual/en/function.stream-socket-recvfrom.php
 */
function stream_socket_recvfrom($socket, int $length, int $flags = 0, &$address = NULL): string|false {}

/**
 * Sends a message to a socket, whether it is connected or not
 * @param mixed $socket The socket to send `data` to.
 * @param string $data The data to be sent.
 * @param int $flags The value of `flags` can be any combination of the following: possible values
 *     for `flags` `STREAM_OOB` Process OOB (out-of-band) data.
 * @param string $address The address specified when the socket stream was created will be used
 *     unless an alternate address is specified in `address`.
 * @return int|false Returns a result code, as an integer,Returns false on failure..
 * @link https://www.php.net/manual/en/function.stream-socket-sendto.php
 */
function stream_socket_sendto($socket, string $data, int $flags = 0, string $address = ''): int|false {}

/**
 * Create an Internet or Unix domain server socket
 * @param string $address The type of socket created is determined by the transport specified
 *     using standard URL formatting: `transport://target`.
 * @param mixed $error_code Always set to `0`. The error number of the failed system call is not
 *     reported.
 * @param mixed $error_message Set to the error message if the function fails, for example if
 *     `address` cannot be parsed or resolved, or if the system-level `bind()` call fails. It is set
 *     to an empty string if the system-level `listen()` call fails and, prior to PHP 8.6.0, if the
 *     system-level `bind()` call fails on a Unix domain socket.
 * @param int $flags A bitmask field which may be set to any combination of socket creation flags.
 * @return mixed Returns the created stream, or `false` on error.
 * @link https://www.php.net/manual/en/function.stream-socket-server.php
 */
function stream_socket_server(string $address, &$error_code = NULL, &$error_message = NULL, int $flags = 12, $context = NULL) {}

/**
 * Shutdown a full-duplex connection
 * @param mixed $stream An open stream (opened with `stream_socket_client`, for example)
 * @param int $mode One of the following constants: `STREAM_SHUT_RD` (disable further receptions),
 *     `STREAM_SHUT_WR` (disable further transmissions) or `STREAM_SHUT_RDWR` (disable further
 *     receptions and transmissions).
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.stream-socket-shutdown.php
 */
function stream_socket_shutdown($stream, int $mode): bool {}

/**
 * Tells whether the stream supports locking
 * @param mixed $stream The stream to check.
 * @return bool Returns `true` if the stream supports locking through `flock`, or `false`
 *     otherwise.
 * @link https://www.php.net/manual/en/function.stream-supports-lock.php
 */
function stream_supports_lock($stream): bool {}

/**
 * Register a URL wrapper implemented as a PHP class
 * @param string $protocol The wrapper name to be registered. Valid protocol names must contain
 *     alphanumerics, dots (.), plusses (+), or hyphens (-) only.
 * @param string $class The classname which implements the `protocol`.
 * @param int $flags Should be set to `STREAM_IS_URL` if `protocol` is a URL protocol. Default is
 *     0, local stream.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.stream-wrapper-register.php
 */
function stream_wrapper_register(string $protocol, string $class, int $flags = 0): bool {}

/**
 * Restores a previously unregistered built-in wrapper
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.stream-wrapper-restore.php
 */
function stream_wrapper_restore(string $protocol): bool {}

/**
 * Unregister a URL wrapper
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.stream-wrapper-unregister.php
 */
function stream_wrapper_unregister(string $protocol): bool {}

/**
 * Strip HTML and PHP tags from a string
 * @param string $string The input string.
 * @param array|string|null $allowed_tags You can use the optional second parameter to specify
 *     tags which should not be stripped. These are either given as `string`, or as of PHP 7.4.0, as
 *     `array`. Refer to the example below regarding the format of this parameter.
 * @return string Returns the stripped string.
 * @link https://www.php.net/manual/en/function.strip-tags.php
 */
function strip_tags(string $string, array|string|null $allowed_tags = NULL): string {}

/**
 * Un-quote string quoted with `addcslashes`
 * @param string $string The string to be unescaped.
 * @return string Returns the unescaped string.
 * @link https://www.php.net/manual/en/function.stripcslashes.php
 */
function stripcslashes(string $string): string {}

/**
 * Find the position of the first occurrence of a case-insensitive substring in a string
 * @param string $haystack The string to search in.
 * @param string $needle The string to search for.
 * @param int $offset If specified, search will start this number of characters counted from the
 *     beginning of the string. If the offset is negative, the search will start this number of
 *     characters counted from the end of the string.
 * @return int|false Returns the position of where the needle exists relative to the beginning of
 *     the `haystack` string (independent of offset). Also note that string positions start at 0, and
 *     not 1.
 * @link https://www.php.net/manual/en/function.stripos.php
 */
function stripos(string $haystack, string $needle, int $offset = 0): int|false {}

/**
 * Un-quotes a quoted string
 * @param string $string The input string.
 * @return string Returns a string with backslashes stripped off. (`\'` becomes `'` and so on.)
 *     Double backslashes (`\\`) are made into a single backslash (`\`).
 * @link https://www.php.net/manual/en/function.stripslashes.php
 */
function stripslashes(string $string): string {}

/**
 * Case-insensitive `strstr`
 * @param string $haystack The string to search in
 * @param string $needle The string to search for.
 * @param bool $before_needle If `true`, `stristr` returns the part of the `haystack` before the
 *     first occurrence of the `needle` (excluding needle).
 * @return string|false Returns the matched substring. If `needle` is not found, returns `false`.
 * @link https://www.php.net/manual/en/function.stristr.php
 */
function stristr(string $haystack, string $needle, bool $before_needle = false): string|false {}

/**
 * Case insensitive string comparisons using a "natural order" algorithm
 * @param string $string1 The first string.
 * @param string $string2 The second string.
 * @link https://www.php.net/manual/en/function.strnatcasecmp.php
 */
function strnatcasecmp(string $string1, string $string2): int {}

/**
 * String comparisons using a "natural order" algorithm
 * @param string $string1 The first string.
 * @param string $string2 The second string.
 * @link https://www.php.net/manual/en/function.strnatcmp.php
 */
function strnatcmp(string $string1, string $string2): int {}

/**
 * Search a string for any of a set of characters
 * @param string $string The string where `characters` is looked for.
 * @param string $characters This parameter is case sensitive.
 * @return string|false Returns a string starting from the character found, or `false` if it is
 *     not found.
 * @link https://www.php.net/manual/en/function.strpbrk.php
 */
function strpbrk(string $string, string $characters): string|false {}

/**
 * Find the byte offset of the first match. Compare with `!== false` because zero is a valid
 *     offset.
 * @param string $haystack The string to search in.
 * @param string $needle The string to search for.
 * @param int $offset If specified, search will start this number of characters counted from the
 *     beginning of the string. If the offset is negative, the search will start this number of
 *     characters counted from the end of the string.
 * @return int|false Returns the position of where the needle exists relative to the beginning of
 *     the `haystack` string (independent of `offset`). Also note that string positions start at `0`,
 *     and not `1`.
 * @link https://www.php.net/manual/en/function.strpos.php
 */
function strpos(string $haystack, string $needle, int $offset = 0): int|false {}

/**
 * **Deprecated since 8.2.** use date_parse_from_format() (for locale-independent parsing), or
 *     IntlDateFormatter::parse() (for locale-dependent parsing) instead
 * Parse a time/date generated with `strftime`
 * @param string $timestamp The string to parse (e.g. returned from `strftime`).
 * @param string $format The format used in `timestamp` (e.g. the same as used in `strftime`).
 *     Note that some of the format options available to `strftime` may not have any effect within
 *     `strptime`; the exact subset that are supported will vary based on the operating system and C
 *     library in use.
 * @return array|false Returns an arrayReturns false on failure..
 * @link https://www.php.net/manual/en/function.strptime.php
 */
function strptime(string $timestamp, string $format): array|false {}

/**
 * Find the last occurrence of a character in a string
 * @param string $haystack The string to search in
 * @param string $needle If `needle` contains more than one character, only the first is used.
 *     This behavior is different from that of `strstr`.
 * @param bool $before_needle If `true`, `strrchr` returns the part of the `haystack` before the
 *     last occurrence of the `needle` (excluding the needle).
 * @return string|false This function returns the portion of string, or `false` if `needle` is not
 *     found.
 * @link https://www.php.net/manual/en/function.strrchr.php
 */
function strrchr(string $haystack, string $needle, bool $before_needle = false): string|false {}

/**
 * Reverse a string
 * @param string $string The string to be reversed.
 * @return string Returns the reversed string.
 * @link https://www.php.net/manual/en/function.strrev.php
 */
function strrev(string $string): string {}

/**
 * Find the position of the last occurrence of a case-insensitive substring in a string
 * @param string $haystack The string to search in.
 * @param string $needle The string to search for.
 * @param int $offset If zero or positive, the search is performed left to right skipping the
 *     first `offset` bytes of the `haystack`.
 * @return int|false Returns the position where the `needle` exists relative to the beginning of
 *     the `haystack` string (independent of search direction or `offset`). String positions start at
 *     0, and not 1.
 * @link https://www.php.net/manual/en/function.strripos.php
 */
function strripos(string $haystack, string $needle, int $offset = 0): int|false {}

/**
 * Find the position of the last occurrence of a substring in a string
 * @param string $haystack The string to search in.
 * @param string $needle The string to search for.
 * @param int $offset If zero or positive, the search is performed left to right skipping the
 *     first `offset` bytes of the `haystack`.
 * @return int|false Returns the position where the needle exists relative to the beginning of the
 *     `haystack` string (independent of search direction or offset). String positions start at 0, and
 *     not 1.
 * @link https://www.php.net/manual/en/function.strrpos.php
 */
function strrpos(string $haystack, string $needle, int $offset = 0): int|false {}

/**
 * Finds the length of the initial segment of a string consisting entirely of characters contained
 *     within a given mask
 * @param string $string The string to examine.
 * @param string $characters The list of allowable characters.
 * @param int $offset The position in `string` to start searching.
 * @param ?int $length The length of the segment from `string` to examine.
 * @return int Returns the length of the initial segment of `string` which consists entirely of
 *     characters in `characters`.
 * @link https://www.php.net/manual/en/function.strspn.php
 */
function strspn(string $string, string $characters, int $offset = 0, ?int $length = NULL): int {}

/**
 * Find the first occurrence of a string
 * @param string $haystack The input string.
 * @param string $needle The string to search for.
 * @param bool $before_needle If `true`, `strstr` returns the part of the `haystack` before the
 *     first occurrence of the `needle` (excluding the needle).
 * @return string|false Returns the portion of string, or `false` if `needle` is not found.
 * @link https://www.php.net/manual/en/function.strstr.php
 */
function strstr(string $haystack, string $needle, bool $before_needle = false): string|false {}

/**
 * Tokenize string
 * @param string $string The `string` being split up into smaller strings (tokens).
 * @param ?string $token The delimiter used when splitting up `string`.
 * @return string|false A `string` token, or `false` if no more tokens are available.
 * @link https://www.php.net/manual/en/function.strtok.php
 */
function strtok(string $string, ?string $token = NULL): string|false {}

/**
 * Make a string lowercase
 * @param string $string The input string.
 * @return string Returns the lowercased string.
 * @link https://www.php.net/manual/en/function.strtolower.php
 */
function strtolower(string $string): string {}

/**
 * Make a string uppercase
 * @param string $string The input string.
 * @return string Returns the uppercased string.
 * @link https://www.php.net/manual/en/function.strtoupper.php
 */
function strtoupper(string $string): string {}

/**
 * Translate characters or replace substrings
 * @param string $string The `string` being translated.
 * @param array|string $from The `string` being translated to `to`.
 * @param ?string $to The `string` replacing `from`.
 * @return string Returns the translated `string`.
 * @link https://www.php.net/manual/en/function.strtr.php
 */
function strtr(string $string, array|string $from, ?string $to = NULL): string {}

/**
 * Get string value of a variable
 * @param mixed $value The variable that is being converted to a `string`.
 * @return string The `string` value of `value`.
 * @link https://www.php.net/manual/en/function.strval.php
 */
function strval(mixed $value): string {}

/**
 * Return part of a string
 * @param string $string The input string.
 * @param int $offset If `offset` is non-negative, the returned string will start at the
 *     `offset`'th position in `string`, counting from zero. For instance, in the string '`abcdef`',
 *     the character at position `0` is '`a`', the character at position `2` is '`c`', and so forth.
 * @param ?int $length If `length` is given and is positive, the string returned will contain at
 *     most `length` characters beginning from `offset` (depending on the length of `string`).
 * @return string Returns the extracted part of `string`, or an empty string.
 * @link https://www.php.net/manual/en/function.substr.php
 */
function substr(string $string, int $offset, ?int $length = NULL): string {}

/**
 * Binary safe comparison of two strings from an offset, up to length characters
 * @param string $haystack The main string being compared.
 * @param string $needle The secondary string being compared.
 * @param int $offset The start position for the comparison. If negative, it starts counting from
 *     the end of the string.
 * @param ?int $length The length of the comparison. The default value is the largest of the
 *     length of the `needle` compared to the length of `haystack` minus the `offset`.
 * @param bool $case_insensitive If `case_insensitive` is `true`, comparison is case insensitive.
 * @link https://www.php.net/manual/en/function.substr-compare.php
 */
function substr_compare(string $haystack, string $needle, int $offset, ?int $length = NULL, bool $case_insensitive = false): int {}

/**
 * Count the number of substring occurrences
 * @param string $haystack The string to search in
 * @param string $needle The substring to search for
 * @param int $offset The offset where to start counting. If the offset is negative, counting
 *     starts from the end of the string.
 * @param ?int $length The maximum length after the specified offset to search for the substring.
 *     A ValueError is thrown if the offset plus the length is greater than the `haystack` length. A
 *     negative length counts from the end of `haystack`.
 * @return int This function returns an `int`.
 * @link https://www.php.net/manual/en/function.substr-count.php
 */
function substr_count(string $haystack, string $needle, int $offset = 0, ?int $length = NULL): int {}

/**
 * Replace text within a portion of a string
 * @param array|string $string The input string.
 * @param array|string $replace The replacement string.
 * @param array|int $offset If `offset` is non-negative, the replacing will begin at the
 *     `offset`'th offset into `string`.
 * @param array|int|null $length If given and is positive, it represents the length of the portion
 *     of `string` which is to be replaced. If it is negative, it represents the number of characters
 *     from the end of `string` at which to stop replacing. If it is not given, then it will default
 *     to strlen( `string` ); i.e.
 * @return array|string The result string is returned. If `string` is an array then array is
 *     returned.
 * @link https://www.php.net/manual/en/function.substr-replace.php
 */
function substr_replace(array|string $string, array|string $replace, array|int $offset, array|int|null $length = NULL): array|string {}

/**
 * Creates a symbolic link
 * @param string $target Target of the link.
 * @param string $link The link name.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.symlink.php
 */
function symlink(string $target, string $link): bool {}

/**
 * Returns directory path used for temporary files
 * @return string Returns the path of the temporary directory.
 * @link https://www.php.net/manual/en/function.sys-get-temp-dir.php
 */
function sys_get_temp_dir(): string {}

/**
 * Gets system load average
 * @return array|false Returns an `array` with three samples (last 1, 5 and 15 minutes).
 * @link https://www.php.net/manual/en/function.sys-getloadavg.php
 */
function sys_getloadavg(): array|false {}

/**
 * Generate a system log message
 * @param int $priority One of the `LOG_EMERG` `LOG_ALERT` `LOG_CRIT` `LOG_ERR` `LOG_WARNING`
 *     `LOG_NOTICE` `LOG_INFO` `LOG_DEBUG` constants.
 * @param string $message The message to send.
 * @link https://www.php.net/manual/en/function.syslog.php
 */
function syslog(int $priority, string $message): true {}

/**
 * Execute an external program and display the output
 * @param string $command The command that will be executed.
 * @param mixed $result_code If the `result_code` argument is present, then the return status of
 *     the executed command will be written to this variable.
 * @return string|false Returns the last line of the command output on success, and `false` on
 *     failure.
 * @link https://www.php.net/manual/en/function.system.php
 */
function system(string $command, &$result_code = NULL): string|false {}

/**
 * Tangent
 * @param float $num The argument to process in radians
 * @return float The tangent of `num`
 * @link https://www.php.net/manual/en/function.tan.php
 */
function tan(float $num): float {}

/**
 * Hyperbolic tangent
 * @param float $num The argument to process
 * @return float The hyperbolic tangent of `num`
 * @link https://www.php.net/manual/en/function.tanh.php
 */
function tanh(float $num): float {}

/**
 * Create file with unique file name
 * @param string $directory The directory where the temporary filename will be created.
 * @param string $prefix The prefix of the generated temporary filename.
 * @return string|false Returns the new temporary filename (with path), or `false` on failure.
 * @link https://www.php.net/manual/en/function.tempnam.php
 */
function tempnam(string $directory, string $prefix): string|false {}

/**
 * Delay for a number of seconds and nanoseconds
 * @param int $seconds Must be a non-negative integer.
 * @param int $nanoseconds Must be a non-negative integer less than 1 billion.
 * @return array|bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.time-nanosleep.php
 */
function time_nanosleep(int $seconds, int $nanoseconds): array|bool {}

/**
 * Make the script sleep until the specified time
 * @param float $timestamp The timestamp when the script should wake.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.time-sleep-until.php
 */
function time_sleep_until(float $timestamp): bool {}

/**
 * Creates a temporary file
 * @return mixed Returns a file handle, similar to the one returned by `fopen`, for the new
 *     fileReturns false on failure..
 * @link https://www.php.net/manual/en/function.tmpfile.php
 */
function tmpfile() {}

/**
 * Sets access and modification time of file
 * @param string $filename The name of the file being touched.
 * @param ?int $mtime The touch time. If `mtime` is `null`, the current system `time` is used.
 * @param ?int $atime If not `null`, the access time of the given filename is set to the value of
 *     `atime`. Otherwise, it is set to the value passed to the `mtime` parameter. If both are `null`,
 *     the current system time is used.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.touch.php
 */
function touch(string $filename, ?int $mtime = NULL, ?int $atime = NULL): bool {}

/**
 * Strip whitespace (or other characters) from the beginning and end of a string
 * @param string $string The `string` that will be trimmed.
 * @return string The trimmed string.
 * @link https://www.php.net/manual/en/function.trim.php
 */
function trim(string $string, string $characters = ' 
	' . "\0" . ''): string {}

/**
 * Sort an array with a user-defined comparison function and maintain index association
 * @param array $array The input array.
 * @link https://www.php.net/manual/en/function.uasort.php
 */
function uasort(array &$array, callable $callback): true {}

/**
 * Make a string's first character uppercase
 * @param string $string The input string.
 * @return string Returns the resulting string.
 * @link https://www.php.net/manual/en/function.ucfirst.php
 */
function ucfirst(string $string): string {}

/**
 * Uppercase the first character of each word in a string
 * @param string $string The input string.
 * @param string $separators The optional `separators` contains the word separator characters.
 * @return string Returns the modified string.
 * @link https://www.php.net/manual/en/function.ucwords.php
 */
function ucwords(string $string, string $separators = ' 	
'): string {}

/**
 * Sort an array by keys using a user-defined comparison function
 * @param array $array The input array.
 * @link https://www.php.net/manual/en/function.uksort.php
 */
function uksort(array &$array, callable $callback): true {}

/**
 * Changes the current umask
 * @param ?int $mask The new umask.
 * @return int If `mask` is `null`, `umask` simply returns the current umask otherwise the old
 *     umask is returned.
 * @link https://www.php.net/manual/en/function.umask.php
 */
function umask(?int $mask = NULL): int {}

/**
 * Generate a time-based identifier
 * @param string $prefix Can be useful, for instance, if you generate identifiers simultaneously
 *     on several hosts that could generate the same identifier at the same microsecond. (This can
 *     happen even on a single host if the system clock is moved backwards, such as by an NTP
 *     adjustment.)
 * @param bool $more_entropy If set to `true`, `uniqid` will add additional entropy (using the
 *     combined linear congruential generator) at the end of the return value, which increases the
 *     likelihood that the result will be unique.
 * @return string Returns timestamp based identifier as a string.
 * @link https://www.php.net/manual/en/function.uniqid.php
 */
function uniqid(string $prefix = '', bool $more_entropy = false): string {}

/**
 * Deletes a file
 * @param string $filename Path to the file.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.unlink.php
 */
function unlink(string $filename, $context = NULL): bool {}

/**
 * Unpack data from binary string
 * @param string $format See `pack` for an explanation of the format codes.
 * @param string $string The packed data.
 * @param int $offset The offset to begin unpacking from.
 * @return array|false Returns an associative array containing unpacked elements of binary string,
 *     Returns false on failure..
 * @link https://www.php.net/manual/en/function.unpack.php
 */
function unpack(string $format, string $string, int $offset = 0): array|false {}

/**
 * De-register a function for execution on each tick
 * @param callable $callback The function to de-register.
 * @link https://www.php.net/manual/en/function.unregister-tick-function.php
 */
function unregister_tick_function(callable $callback): void {}

/**
 * Creates a PHP value from a stored representation
 * @param string $data The serialized string.
 * @param array $options Any options to be provided to `unserialize`, as an associative array.
 * @return mixed The converted value is returned, and can be a `bool`, `int`, `float`, `string`,
 *     `array` or `object`.
 * @link https://www.php.net/manual/en/function.unserialize.php
 */
function unserialize(string $data, array $options = []): mixed {}

/**
 * Decodes URL-encoded string
 * @param string $string The string to be decoded.
 * @return string Returns the decoded string.
 * @link https://www.php.net/manual/en/function.urldecode.php
 */
function urldecode(string $string): string {}

/**
 * URL-encodes string
 * @param string $string The string to be encoded.
 * @return string Returns a string in which all non-alphanumeric characters except `-_.` have been
 *     replaced with a percent (`%`) sign followed by two hex digits and spaces encoded as plus (`+`)
 *     signs.
 * @link https://www.php.net/manual/en/function.urlencode.php
 */
function urlencode(string $string): string {}

/**
 * Delay execution in microseconds
 * @param int $microseconds Halt time in microseconds. A microsecond is one millionth of a second.
 * @link https://www.php.net/manual/en/function.usleep.php
 */
function usleep(int $microseconds): void {}

/**
 * Sort an array by values using a user-defined comparison function
 * @param array $array The input array.
 * @link https://www.php.net/manual/en/function.usort.php
 */
function usort(array &$array, callable $callback): true {}

/**
 * **Deprecated since 8.2.** visit the php.net documentation for various alternatives
 * Converts a string from UTF-8 to ISO-8859-1, replacing invalid or unrepresentable characters
 * @param string $string A UTF-8 encoded string.
 * @return string Returns the ISO-8859-1 translation of `string`.
 * @link https://www.php.net/manual/en/function.utf8-decode.php
 */
function utf8_decode(string $string): string {}

/**
 * **Deprecated since 8.2.** visit the php.net documentation for various alternatives
 * Converts a string from ISO-8859-1 to UTF-8
 * @param string $string An ISO-8859-1 string.
 * @return string Returns the UTF-8 translation of `string`.
 * @link https://www.php.net/manual/en/function.utf8-encode.php
 */
function utf8_encode(string $string): string {}

/**
 * Dumps information about a variable
 * @param mixed $value The expression to dump.
 * @param mixed $values Further expressions to dump.
 * @link https://www.php.net/manual/en/function.var-dump.php
 */
function var_dump(mixed $value, mixed ...$values): void {}

/**
 * Outputs or returns a parsable string representation of a variable
 * @param mixed $value The variable you want to export.
 * @param bool $return If used and set to `true`, `var_export` will return the variable
 *     representation instead of outputting it.
 * @return ?string Returns the variable representation when the `return` parameter is used and
 *     evaluates to `true`. Otherwise, this function will return `null`.
 * @link https://www.php.net/manual/en/function.var-export.php
 */
function var_export(mixed $value, bool $return = false): ?string {}

/**
 * Compares two "PHP-standardized" version number strings
 * @param string $version1 First version number.
 * @param string $version2 Second version number.
 * @param ?string $operator An optional operator. The possible operators are: `<`, `lt`, `<=`,
 *     `le`, `>`, `gt`, `>=`, `ge`, `==`, `=`, `eq`, `!=`, `<>`, `ne` respectively.
 * @return int|bool By default, `version_compare` returns `-1` if the first version is lower than
 *     the second, `0` if they are equal, and `1` if the second is lower.
 * @link https://www.php.net/manual/en/function.version-compare.php
 */
function version_compare(string $version1, string $version2, ?string $operator = NULL): int|bool {}

/**
 * Write a formatted string to a stream
 * @return int Returns the length of the outputted string.
 * @link https://www.php.net/manual/en/function.vfprintf.php
 */
function vfprintf($stream, string $format, array $values): int {}

/**
 * Output a formatted string
 * @return int Returns the length of the outputted string.
 * @link https://www.php.net/manual/en/function.vprintf.php
 */
function vprintf(string $format, array $values): int {}

/**
 * Return a formatted string
 * @return string Return array values as a formatted string according to `format`.
 * @link https://www.php.net/manual/en/function.vsprintf.php
 */
function vsprintf(string $format, array $values): string {}

/**
 * Wraps a string to a given number of characters
 * @param string $string The input string.
 * @param int $width The number of characters at which the string will be wrapped.
 * @param string $break The line is broken using the optional `break` parameter. It must not be an
 *     empty string.
 * @param bool $cut_long_words If the `cut_long_words` is set to `true`, the string is always
 *     wrapped at or before the specified `width`. So if you have a word that is larger than the given
 *     width, it is broken apart. (See second example). When `false` the function does not split the
 *     word even if the `width` is smaller than the word width.
 * @return string Returns the given string wrapped at the specified length.
 * @link https://www.php.net/manual/en/function.wordwrap.php
 */
function wordwrap(string $string, int $width = 75, string $break = '
', bool $cut_long_words = false): string {}
