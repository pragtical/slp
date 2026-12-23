<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * A fully opaque class which replaces `xml` resources as of PHP 8.0.0.
 * @link https://www.php.net/manual/en/class.xmlparser.php
 */
class XMLParser {}

/**
 * XML parser status from `xml_get_error_code()`. Asynchronous entity.
 * @var int
 */
const XML_ERROR_ASYNC_ENTITY = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. Reference to external entity in
 * attribute.
 * @var int
 */
const XML_ERROR_ATTRIBUTE_EXTERNAL_ENTITY_REF = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. Reference to invalid character
 * number.
 * @var int
 */
const XML_ERROR_BAD_CHAR_REF = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. Reference to binary entity.
 * @var int
 */
const XML_ERROR_BINARY_ENTITY_REF = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. Duplicate attribute.
 * @var int
 */
const XML_ERROR_DUPLICATE_ATTRIBUTE = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. Error in processing external entity
 * reference.
 * @var int
 */
const XML_ERROR_EXTERNAL_ENTITY_HANDLING = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. Encoding specified in XML
 * declaration is incorrect.
 * @var int
 */
const XML_ERROR_INCORRECT_ENCODING = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. Not well-formed (invalid token).
 * @var int
 */
const XML_ERROR_INVALID_TOKEN = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. Junk after document element.
 * @var int
 */
const XML_ERROR_JUNK_AFTER_DOC_ELEMENT = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. XML or text declaration not at
 * start of entity.
 * @var int
 */
const XML_ERROR_MISPLACED_XML_PI = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. None.
 * @var int
 */
const XML_ERROR_NONE = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. No element found.
 * @var int
 */
const XML_ERROR_NO_ELEMENTS = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. Out of memory.
 * @var int
 */
const XML_ERROR_NO_MEMORY = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. Illegal parameter entity reference.
 * @var int
 */
const XML_ERROR_PARAM_ENTITY_REF = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. Partial character.
 * @var int
 */
const XML_ERROR_PARTIAL_CHAR = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. Recursive entity reference.
 * @var int
 */
const XML_ERROR_RECURSIVE_ENTITY_REF = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. Syntax error.
 * @var int
 */
const XML_ERROR_SYNTAX = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. Mismatched tag.
 * @var int
 */
const XML_ERROR_TAG_MISMATCH = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. Unclosed CDATA section.
 * @var int
 */
const XML_ERROR_UNCLOSED_CDATA_SECTION = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. Unclosed token.
 * @var int
 */
const XML_ERROR_UNCLOSED_TOKEN = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. Undefined entity.
 * @var int
 */
const XML_ERROR_UNDEFINED_ENTITY = UNKNOWN;

/**
 * XML parser status from `xml_get_error_code()`. Unknown encoding.
 * @var int
 */
const XML_ERROR_UNKNOWN_ENCODING = UNKNOWN;

/**
 * DOM option case folding identifier. Compare the node’s `nodeType` or the
 * declaration’s type to distinguish XML constructs.
 * @var int
 */
const XML_OPTION_CASE_FOLDING = UNKNOWN;

/**
 * Available as of PHP 8.4.0. When libxml2 < 2.7.0 is used (e.g. on PHP 7.x), this
 * option is enabled by default and cannot be disabled.
 * @var int
 */
const XML_OPTION_PARSE_HUGE = UNKNOWN;

/**
 * DOM option skip tagstart identifier. Compare the node’s `nodeType` or the
 * declaration’s type to distinguish XML constructs.
 * @var int
 */
const XML_OPTION_SKIP_TAGSTART = UNKNOWN;

/**
 * DOM option skip white identifier. Compare the node’s `nodeType` or the
 * declaration’s type to distinguish XML constructs.
 * @var int
 */
const XML_OPTION_SKIP_WHITE = UNKNOWN;

/**
 * DOM option target encoding identifier. Compare the node’s `nodeType` or the
 * declaration’s type to distinguish XML constructs.
 * @var int
 */
const XML_OPTION_TARGET_ENCODING = UNKNOWN;

/**
 * Holds the SAX implementation method. Can be `libxml` or `expat`.
 * @var string
 */
const XML_SAX_IMPL = UNKNOWN;

/**
 * Get XML parser error string
 * @param int $error_code An error code from `xml_get_error_code`.
 * @return ?string Returns a string with a textual description of the error `error_code`, or
 *     `null` or `"Unknown"` if no description was found.
 * @link https://www.php.net/manual/en/function.xml-error-string.php
 */
function xml_error_string(int $error_code): ?string {}

/**
 * Get current byte index for an XML parser
 * @param XMLParser $parser A reference to the XML parser to get byte index from.
 * @return int Returns which byte index the parser is currently at in its data buffer (starting at
 *     0).
 * @link https://www.php.net/manual/en/function.xml-get-current-byte-index.php
 */
function xml_get_current_byte_index(XMLParser $parser): int {}

/**
 * Get current column number for an XML parser
 * @param XMLParser $parser A reference to the XML parser to get column number from.
 * @return int Returns which column on the current line (as given by
 *     `xml_get_current_line_number`) the parser is currently at.
 * @link https://www.php.net/manual/en/function.xml-get-current-column-number.php
 */
function xml_get_current_column_number(XMLParser $parser): int {}

/**
 * Get current line number for an XML parser
 * @param XMLParser $parser A reference to the XML parser to get line number from.
 * @return int Returns which line the parser is currently at in its data buffer.
 * @link https://www.php.net/manual/en/function.xml-get-current-line-number.php
 */
function xml_get_current_line_number(XMLParser $parser): int {}

/**
 * Get XML parser error code
 * @param XMLParser $parser A reference to the XML parser to get error code from.
 * @return int Returns one of the error codes listed in the error codes section.
 * @link https://www.php.net/manual/en/function.xml-get-error-code.php
 */
function xml_get_error_code(XMLParser $parser): int {}

/**
 * Start parsing an XML document
 * @param XMLParser $parser A reference to the XML parser to use.
 * @param string $data Chunk of data to parse. A document may be parsed piece-wise by calling
 *     `xml_parse` several times with new data, as long as the `is_final` parameter is set and `true`
 *     when the last data is parsed.
 * @param bool $is_final If set and `true`, `data` is the last piece of data sent in this parse.
 * @return int Returns 1 on success or 0 on failure.
 * @link https://www.php.net/manual/en/function.xml-parse.php
 */
function xml_parse(XMLParser $parser, string $data, bool $is_final = false): int {}

/**
 * Parse XML data into an array structure
 * @param XMLParser $parser A reference to the XML parser.
 * @param string $data A string containing the XML data.
 * @param mixed $values An array containing the values of the XML data
 * @param mixed $index An array containing pointers to the location of the appropriate values in
 *     the $values.
 * @return int|false Returns the integer `1` on success or `0` on a parsing error. Use
 *     `xml_get_error_code` and `xml_error_string` to get details about the parsing error.
 * @link https://www.php.net/manual/en/function.xml-parse-into-struct.php
 */
function xml_parse_into_struct(XMLParser $parser, string $data, &$values, &$index = NULL): int|false {}

/**
 * Create an XML parser
 * @param ?string $encoding The target (output) encoding used for the data passed to the handler
 *     functions. The supported encodings are `ISO-8859-1`, `UTF-8` and `US-ASCII`, matched
 *     case-insensitively. If `null` or an empty string is passed, the output encoding is `UTF-8`.
 * @return XMLParser Returns a new `XMLParser` instance.
 * @link https://www.php.net/manual/en/function.xml-parser-create.php
 */
function xml_parser_create(?string $encoding = NULL): XMLParser {}

/**
 * Create an XML parser with namespace support
 * @param ?string $encoding The target (output) encoding used for the data passed to the handler
 *     functions. The supported encodings are `ISO-8859-1`, `UTF-8` and `US-ASCII`, matched
 *     case-insensitively. If `null` or an empty string is passed, the output encoding is `UTF-8`.
 * @param string $separator With a namespace aware parser tag parameters passed to the various
 *     handler functions will consist of namespace and tag name separated by the string specified in
 *     `separator`.
 * @return XMLParser Returns a new `XMLParser` instance.
 * @link https://www.php.net/manual/en/function.xml-parser-create-ns.php
 */
function xml_parser_create_ns(?string $encoding = NULL, string $separator = ':'): XMLParser {}

/**
 * **Deprecated since 8.5.** as it has no effect since PHP 8.0
 * Free an XML parser
 * @param XMLParser $parser A reference to the XML parser to free.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.xml-parser-free.php
 */
function xml_parser_free(XMLParser $parser): bool {}

/**
 * Get options from an XML parser
 * @param XMLParser $parser A reference to the XML parser to get an option from.
 * @param int $option Which option to fetch. `XML_OPTION_CASE_FOLDING`, `XML_OPTION_PARSE_HUGE`,
 *     `XML_OPTION_SKIP_TAGSTART`, `XML_OPTION_SKIP_WHITE` and `XML_OPTION_TARGET_ENCODING` are
 *     available. See `xml_parser_set_option` for their description.
 * @return string|int|bool Returns the option's value.
 * @link https://www.php.net/manual/en/function.xml-parser-get-option.php
 */
function xml_parser_get_option(XMLParser $parser, int $option): string|int|bool {}

/**
 * Set options in an XML parser
 * @param XMLParser $parser A reference to the XML parser to set an option in.
 * @param int $option Which option to set. See below.
 * @param mixed $value The option's new value.
 * @return bool Returns `true` on success or `false` on failure.
 * @link https://www.php.net/manual/en/function.xml-parser-set-option.php
 */
function xml_parser_set_option(XMLParser $parser, int $option, $value): bool {}

/**
 * Set up character data handler
 * @param callable|string|null $handler The signature of the handler must be: `void``handler`
 *     `XMLParser``parser` `string``data` `data` Character data as a string.
 * @link https://www.php.net/manual/en/function.xml-set-character-data-handler.php
 */
function xml_set_character_data_handler(XMLParser $parser, callable|string|null $handler): true {}

/**
 * Set up default handler
 * @param callable|string|null $handler The signature of the handler must be: `void``handler`
 *     `XMLParser``parser` `string``data` `data` `data` contains the character data. This may be the
 *     XML declaration, document type declaration, entities or other data for which no other handler
 *     exists.
 * @link https://www.php.net/manual/en/function.xml-set-default-handler.php
 */
function xml_set_default_handler(XMLParser $parser, callable|string|null $handler): true {}

/**
 * Set up start and end element handlers
 * @param callable|string|null $start_handler The signature of the handler must be:
 *     `void``start_element_handler` `XMLParser``parser` `string``name` `array``attributes` `name`
 *     Contains the name of the element for which this handler is called. If case-folding is in effect
 *     for this parser, the element name will be in uppercase letters.
 * @param callable|string|null $end_handler The signature of the handler must be:
 *     `void``end_element_handler` `XMLParser``parser` `string``name` `name` Contains the name of the
 *     element for which this handler is called. If case-folding is in effect for this parser, the
 *     element name will be in uppercase letters.
 * @link https://www.php.net/manual/en/function.xml-set-element-handler.php
 */
function xml_set_element_handler(XMLParser $parser, callable|string|null $start_handler, callable|string|null $end_handler): true {}

/**
 * Set up end namespace declaration handler
 * @param callable|string|null $handler The signature of the handler must be: `void``handler`
 *     `XMLParser``parser` ``string``false```prefix` `prefix` The prefix is a string used to reference
 *     the namespace within an XML object. `false` if no prefix exists.
 * @link https://www.php.net/manual/en/function.xml-set-end-namespace-decl-handler.php
 */
function xml_set_end_namespace_decl_handler(XMLParser $parser, callable|string|null $handler): true {}

/**
 * Set up external entity reference handler
 * @link https://www.php.net/manual/en/function.xml-set-external-entity-ref-handler.php
 */
function xml_set_external_entity_ref_handler(XMLParser $parser, callable|string|null $handler): true {}

/**
 * Set up notation declaration handler
 * @param callable|string|null $handler The signature of the handler must be: `void``handler`
 *     `XMLParser``parser` `string``notation_name` ``string``false```base`
 *     ``string``false```system_id` ``string``false```public_id` `notation_name` This is the
 *     notation's name, as per the notation format described above.
 * @link https://www.php.net/manual/en/function.xml-set-notation-decl-handler.php
 */
function xml_set_notation_decl_handler(XMLParser $parser, callable|string|null $handler): true {}

/**
 * **Deprecated since 8.4.** provide a proper method callable to xml_set_*_handler() functions
 * Use XML Parser within an object
 * @param XMLParser $parser A reference to the XML parser to use inside the object.
 * @param object $object The object where to use the XML parser.
 * @link https://www.php.net/manual/en/function.xml-set-object.php
 */
function xml_set_object(XMLParser $parser, object $object): true {}

/**
 * Set up processing instruction (PI) handler
 * @param callable|string|null $handler The signature of the handler must be: `void``handler`
 *     `XMLParser``parser` `string``target` ``string``false```data` `target` The processing
 *     instruction target. `data` The processing instruction data.
 * @link https://www.php.net/manual/en/function.xml-set-processing-instruction-handler.php
 */
function xml_set_processing_instruction_handler(XMLParser $parser, callable|string|null $handler): true {}

/**
 * Set up start namespace declaration handler
 * @param callable|string|null $handler The signature of the handler must be: `void``handler`
 *     `XMLParser``parser` ``string``false```prefix` `string``uri` `prefix` The prefix is a string
 *     used to reference the namespace within an XML object. `false` if no prefix exists. `uri`
 *     Uniform Resource Identifier (URI) of namespace.
 * @link https://www.php.net/manual/en/function.xml-set-start-namespace-decl-handler.php
 */
function xml_set_start_namespace_decl_handler(XMLParser $parser, callable|string|null $handler): true {}

/**
 * Set up unparsed entity declaration handler
 * @param callable|string|null $handler The signature of the handler must be: `void``handler`
 *     `XMLParser``parser` `string``entity_name` ``string``false```base` `string``system_id`
 *     ``string``false```public_id` ``string``false```notation_name` `entity_name` The name of the
 *     entity that is about to be defined.
 * @link https://www.php.net/manual/en/function.xml-set-unparsed-entity-decl-handler.php
 */
function xml_set_unparsed_entity_decl_handler(XMLParser $parser, callable|string|null $handler): true {}
