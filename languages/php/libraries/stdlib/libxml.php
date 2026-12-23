<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * Allows line numbers greater than 65535 to be reported correctly.
 * @var int
 */
const LIBXML_BIGLINES = UNKNOWN;

/**
 * Activate small nodes allocation optimization. This may speed up your application
 * without needing to change the code.
 * @var int
 */
const LIBXML_COMPACT = UNKNOWN;

/**
 * libxml version like 2.6.5 or 2.6.17
 * @var string
 */
const LIBXML_DOTTED_VERSION = UNKNOWN;

/**
 * Default DTD attributes
 * @var int
 */
const LIBXML_DTDATTR = UNKNOWN;

/**
 * Load the external subset
 * @var int
 */
const LIBXML_DTDLOAD = UNKNOWN;

/**
 * Validate with the DTD
 * @var int
 */
const LIBXML_DTDVALID = UNKNOWN;

/**
 * A recoverable error
 * @var int
 */
const LIBXML_ERR_ERROR = UNKNOWN;

/**
 * A fatal error
 * @var int
 */
const LIBXML_ERR_FATAL = UNKNOWN;

/**
 * No errors
 * @var int
 */
const LIBXML_ERR_NONE = UNKNOWN;

/**
 * A simple warning
 * @var int
 */
const LIBXML_ERR_WARNING = UNKNOWN;

/**
 * Sets HTML_PARSE_NODEFDTD flag, which prevents a default doctype being added when one
 * is not found.
 * @var int
 */
const LIBXML_HTML_NODEFDTD = UNKNOWN;

/**
 * Sets HTML_PARSE_NOIMPLIED flag, which turns off the automatic adding of implied
 * html/body... elements.
 * @var int
 */
const LIBXML_HTML_NOIMPLIED = UNKNOWN;

/**
 * Version of libxml's core parser module.
 * @var string
 */
const LIBXML_LOADED_VERSION = UNKNOWN;

/**
 * Remove blank nodes
 * @var int
 */
const LIBXML_NOBLANKS = UNKNOWN;

/**
 * Merge CDATA as text nodes
 * @var int
 */
const LIBXML_NOCDATA = UNKNOWN;

/**
 * Expand empty tags (e.g. `<br/>` to `<br></br>`)
 * @var int
 */
const LIBXML_NOEMPTYTAG = UNKNOWN;

/**
 * Substitute entities
 * @var int
 */
const LIBXML_NOENT = UNKNOWN;

/**
 * Suppress error reports
 * @var int
 */
const LIBXML_NOERROR = UNKNOWN;

/**
 * Disable network access when loading documents
 * @var int
 */
const LIBXML_NONET = UNKNOWN;

/**
 * Suppress warning reports
 * @var int
 */
const LIBXML_NOWARNING = UNKNOWN;

/**
 * Drop the XML declaration when saving a document
 * @var int
 */
const LIBXML_NOXMLDECL = UNKNOWN;

/**
 * Disables XML External Entities (XXE) when performing entity substitution
 * @var int
 */
const LIBXML_NO_XXE = UNKNOWN;

/**
 * Remove redundant namespace declarations
 * @var int
 */
const LIBXML_NSCLEAN = UNKNOWN;

/**
 * Sets XML_PARSE_HUGE flag, which increases some hardcoded limits from the parser.
 * This affects limits like maximum depth of a document or the entity recursion, as
 * well as limits of the size of text nodes.
 * @var int
 */
const LIBXML_PARSEHUGE = UNKNOWN;

/**
 * Sets XML_PARSE_PEDANTIC flag, which enables pedantic error reporting.
 * @var int
 */
const LIBXML_PEDANTIC = UNKNOWN;

/**
 * Enables recovery mode when parsing a document.
 * @var int
 */
const LIBXML_RECOVER = UNKNOWN;

/**
 * Create default/fixed value nodes during XSD schema validation
 * @var int
 */
const LIBXML_SCHEMA_CREATE = UNKNOWN;

/**
 * libxml version like 20605 or 20617
 * @var int
 */
const LIBXML_VERSION = UNKNOWN;

/**
 * Perform XInclude substitution (only for pull parsers, i.e. `XMLReader`).
 * @var int
 */
const LIBXML_XINCLUDE = UNKNOWN;

/**
 * Contains various information about errors thrown by libxml. The error codes are described
 *     within the official xmlError API documentation.
 * @link https://www.php.net/manual/en/class.libxmlerror.php
 */
class LibXMLError
{
    /**
     * The error's code.
     * @var int
     */
    public $code;

    /**
     * The column where the error occurred.
     * @var int
     */
    public $column;

    /**
     * The filename, or empty if the XML was loaded from a string.
     * @var string
     */
    public $file;

    /**
     * the severity of the error (one of the following constants:
     * `LIBXML_ERR_WARNING`, `LIBXML_ERR_ERROR` or `LIBXML_ERR_FATAL`)
     * @var int
     */
    public $level;

    /**
     * The line where the error occurred.
     * @var int
     */
    public $line;

    /**
     * The error message, if any.
     * @var string
     */
    public $message;
}

/**
 * Clear libxml error buffer
 * @link https://www.php.net/manual/en/function.libxml-clear-errors.php
 */
function libxml_clear_errors(): void {}

/**
 * **Deprecated since 8.0.** as external entity loading is disabled by default
 * Disable the ability to load external entities
 * @param bool $disable Disable (`true`) or enable (`false`) libxml extensions (such as , and ) to
 *     load external entities.
 * @return bool Returns the previous value.
 * @link https://www.php.net/manual/en/function.libxml-disable-entity-loader.php
 */
function libxml_disable_entity_loader(bool $disable = true): bool {}

/**
 * Retrieve array of errors
 * @return array Returns an array with `LibXMLError` objects if there are any errors in the
 *     buffer, or an empty array otherwise.
 * @link https://www.php.net/manual/en/function.libxml-get-errors.php
 */
function libxml_get_errors(): array {}

/**
 * Get the current external entity loader
 * @return ?callable The external entity loader previously installed by
 *     `libxml_set_external_entity_loader`. If that function was never called, or if it was called
 *     with `null`, `null` will be returned.
 * @link https://www.php.net/manual/en/function.libxml-get-external-entity-loader.php
 */
function libxml_get_external_entity_loader(): ?callable {}

/**
 * Retrieve last error from libxml
 * @return LibXMLError|false Returns a `LibXMLError` object if there is any error in the buffer,
 *     `false` otherwise.
 * @link https://www.php.net/manual/en/function.libxml-get-last-error.php
 */
function libxml_get_last_error(): LibXMLError|false {}

/**
 * Changes the default external entity loader
 * @param ?callable $resolver_function A `callable` with the following signature:
 *     ``resource``string``null```resolver` ``string``null```public_id` `string``system_id`
 *     `array``context` `public_id` The public ID. `system_id` The system ID. `context` An array with
 *     the four elements `"directory"`, `"intSubName"`, `"extSubURI"` and `"extSubSystem"`.
 * @link https://www.php.net/manual/en/function.libxml-set-external-entity-loader.php
 */
function libxml_set_external_entity_loader(?callable $resolver_function): true {}

/**
 * Set the streams context for the next libxml document load or write
 * @param mixed $context The stream context resource (created with `stream_context_create`)
 * @link https://www.php.net/manual/en/function.libxml-set-streams-context.php
 */
function libxml_set_streams_context($context): void {}

/**
 * Disable libxml errors and allow user to fetch error information as needed
 * @param ?bool $use_errors Enable (`true`) user error handling or disable (`false`) user error
 *     handling. Disabling will also clear any existing libxml errors.
 * @return bool This function returns the previous value of `use_errors`.
 * @link https://www.php.net/manual/en/function.libxml-use-internal-errors.php
 */
function libxml_use_internal_errors(?bool $use_errors = NULL): bool {}
