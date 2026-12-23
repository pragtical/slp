<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * The XMLReader extension is an XML Pull parser. The reader acts as a cursor going forward on the
 *     document stream and stopping at each node on the way.
 * @link https://www.php.net/manual/en/class.xmlreader.php
 */
class XMLReader
{
    /**
     * The number of attributes on the node
     * @var int
     */
    public $attributeCount;

    /**
     * The base URI of the node
     * @var string
     */
    public $baseURI;

    /**
     * Depth of the node in the tree, starting at 0
     * @var int
     */
    public $depth;

    /**
     * Indicates if node has attributes
     * @var bool
     */
    public $hasAttributes;

    /**
     * Indicates if node has a text value
     * @var bool
     */
    public $hasValue;

    /**
     * Indicates if attribute is defaulted from DTD
     * @var bool
     */
    public $isDefault;

    /**
     * Indicates if node is an empty element tag
     * @var bool
     */
    public $isEmptyElement;

    /**
     * The local name of the node
     * @var string
     */
    public $localName;

    /**
     * The qualified name of the node
     * @var string
     */
    public $name;

    /**
     * The URI of the namespace associated with the node
     * @var string
     */
    public $namespaceURI;

    /**
     * The node type for the node
     * @var int
     */
    public $nodeType;

    /**
     * The prefix of the namespace associated with the node
     * @var string
     */
    public $prefix;

    /**
     * The text value of the node
     * @var string
     */
    public $value;

    /**
     * The xml:lang scope which the node resides
     * @var string
     */
    public $xmlLang;

    /**
     * Attribute node
     * @var int
     */
    public const ATTRIBUTE = UNKNOWN;

    /**
     * CDATA node
     * @var int
     */
    public const CDATA = UNKNOWN;

    /**
     * Comment node
     * @var int
     */
    public const COMMENT = UNKNOWN;

    /**
     * Load DTD and default attributes but do not validate
     * @var int
     */
    public const DEFAULTATTRS = UNKNOWN;

    /**
     * Document node
     * @var int
     */
    public const DOC = UNKNOWN;

    /**
     * Document Fragment node
     * @var int
     */
    public const DOC_FRAGMENT = UNKNOWN;

    /**
     * Document Type node
     * @var int
     */
    public const DOC_TYPE = UNKNOWN;

    /**
     * Start element
     * @var int
     */
    public const ELEMENT = UNKNOWN;

    /**
     * End Element
     * @var int
     */
    public const END_ELEMENT = UNKNOWN;

    /**
     * End Entity
     * @var int
     */
    public const END_ENTITY = UNKNOWN;

    /**
     * Entity Declaration node
     * @var int
     */
    public const ENTITY = UNKNOWN;

    /**
     * Entity Reference node
     * @var int
     */
    public const ENTITY_REF = UNKNOWN;

    /**
     * Load DTD but do not validate
     * @var int
     */
    public const LOADDTD = UNKNOWN;

    /**
     * No node type
     * @var int
     */
    public const NONE = UNKNOWN;

    /**
     * Notation node
     * @var int
     */
    public const NOTATION = UNKNOWN;

    /**
     * Processing Instruction node
     * @var int
     */
    public const PI = UNKNOWN;

    /**
     * Significant Whitespace node
     * @var int
     */
    public const SIGNIFICANT_WHITESPACE = UNKNOWN;

    /**
     * Substitute entities and expand references
     * @var int
     */
    public const SUBST_ENTITIES = UNKNOWN;

    /**
     * Text node
     * @var int
     */
    public const TEXT = UNKNOWN;

    /**
     * Load DTD and validate while parsing
     * @var int
     */
    public const VALIDATE = UNKNOWN;

    /**
     * Whitespace node
     * @var int
     */
    public const WHITESPACE = UNKNOWN;

    /**
     * Set the data containing the XML to parse
     * @param string $source String containing the XML to be parsed.
     * @param ?string $encoding The document encoding or `null`.
     * @param int $flags A bitmask of the LIBXML_* constants.
     * @return mixed Returns true on success or false on failure. If called statically, returns an
     *     `XMLReader`Returns false on failure..
     * @link https://www.php.net/manual/en/xmlreader.xml.php
     */
    public static function XML(string $source, ?string $encoding = NULL, int $flags = 0) {}

    /**
     * XML Declaration node
     * @var int
     */
    public const XML_DECLARATION = UNKNOWN;

    /**
     * Close the XMLReader input
     * @link https://www.php.net/manual/en/xmlreader.close.php
     */
    public function close(): true {}

    /**
     * Returns a copy of the current node as a DOM object
     * @param ?DOMNode $baseNode A `DOMNode` defining the target `DOMDocument` for the created DOM
     *     object.
     * @return DOMNode|false The resulting `DOMNode` or `false` on error.
     * @link https://www.php.net/manual/en/xmlreader.expand.php
     */
    public function expand(?DOMNode $baseNode = NULL): DOMNode|false {}

    /**
     * Creates an `XMLReader` from a stream to read from
     * @param mixed $stream The stream to read the XML from.
     * @param ?string $encoding The document encoding or `null`.
     * @param int $flags A bitmask of the `LIBXML_*` constants.
     * @param ?string $documentUri Optional document base URI.
     * @return static Returns an `XMLReader`.
     * @link https://www.php.net/manual/en/xmlreader.fromstream.php
     */
    public static function fromStream($stream, ?string $encoding = NULL, int $flags = 0, ?string $documentUri = NULL): static {}

    /**
     * Creates an `XMLReader` from an XML string
     * @return static Returns an `XMLReader`.
     * @link https://www.php.net/manual/en/xmlreader.fromstring.php
     */
    public static function fromString(string $source, ?string $encoding = NULL, int $flags = 0): static {}

    /**
     * Creates an `XMLReader` from a URI to read from
     * @return static Returns an `XMLReader`.
     * @link https://www.php.net/manual/en/xmlreader.fromuri.php
     */
    public static function fromUri(string $uri, ?string $encoding = NULL, int $flags = 0): static {}

    /**
     * Get the value of a named attribute
     * @param string $name The name of the attribute.
     * @return ?string The value of the attribute, or `null` if no attribute with the given `name` is
     *     found or not positioned on an element node.
     * @link https://www.php.net/manual/en/xmlreader.getattribute.php
     */
    public function getAttribute(string $name): ?string {}

    /**
     * Get the value of an attribute by index
     * @param int $index The position of the attribute.
     * @return ?string The value of the attribute, or `null` if no attribute exists at `index` or is
     *     not positioned on the element.
     * @link https://www.php.net/manual/en/xmlreader.getattributeno.php
     */
    public function getAttributeNo(int $index): ?string {}

    /**
     * Get the value of an attribute by localname and URI
     * @param string $name The local name.
     * @param string $namespace The namespace URI.
     * @return ?string The value of the attribute, or `null` if no attribute with the given `name` and
     *     `namespace` is found or not positioned of element.
     * @link https://www.php.net/manual/en/xmlreader.getattributens.php
     */
    public function getAttributeNs(string $name, string $namespace): ?string {}

    /**
     * Indicates if specified property has been set
     * @param int $property One of the parser option constants.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlreader.getparserproperty.php
     */
    public function getParserProperty(int $property): bool {}

    /**
     * Indicates if the parsed document is valid
     * @return bool Returns `true` when the document is valid or `false` otherwise.
     * @link https://www.php.net/manual/en/xmlreader.isvalid.php
     */
    public function isValid(): bool {}

    /**
     * Lookup namespace for a prefix
     * @param string $prefix String containing the prefix.
     * @return ?string The value of the namespace, or `null` if no namespace exists.
     * @link https://www.php.net/manual/en/xmlreader.lookupnamespace.php
     */
    public function lookupNamespace(string $prefix): ?string {}

    /**
     * Move cursor to a named attribute
     * @param string $name The name of the attribute.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlreader.movetoattribute.php
     */
    public function moveToAttribute(string $name): bool {}

    /**
     * Move cursor to an attribute by index
     * @param int $index The position of the attribute.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlreader.movetoattributeno.php
     */
    public function moveToAttributeNo(int $index): bool {}

    /**
     * Move cursor to a named attribute
     * @param string $name The local name.
     * @param string $namespace The namespace URI.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlreader.movetoattributens.php
     */
    public function moveToAttributeNs(string $name, string $namespace): bool {}

    /**
     * Position cursor on the parent Element of current Attribute
     * @return bool Returns `true` if successful and `false` if it fails or not positioned on
     *     Attribute when this method is called.
     * @link https://www.php.net/manual/en/xmlreader.movetoelement.php
     */
    public function moveToElement(): bool {}

    /**
     * Position cursor on the first Attribute
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlreader.movetofirstattribute.php
     */
    public function moveToFirstAttribute(): bool {}

    /**
     * Position cursor on the next Attribute
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlreader.movetonextattribute.php
     */
    public function moveToNextAttribute(): bool {}

    /**
     * Move cursor to next node skipping all subtrees
     * @param ?string $name The name of the next node to move to.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlreader.next.php
     */
    public function next(?string $name = NULL): bool {}

    /**
     * Set the URI containing the XML to parse
     * @param string $uri URI pointing to the document.
     * @param ?string $encoding The document encoding or `null`.
     * @param int $flags A bitmask of the LIBXML_* constants.
     * @return mixed Returns true on success or false on failure. If called statically, returns an
     *     `XMLReader`Returns false on failure..
     * @link https://www.php.net/manual/en/xmlreader.open.php
     */
    public static function open(string $uri, ?string $encoding = NULL, int $flags = 0) {}

    /**
     * Move to next node in document
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlreader.read.php
     */
    public function read(): bool {}

    /**
     * Retrieve XML from current node
     * @return string Returns the contents of the current node as a string. Empty string on failure.
     * @link https://www.php.net/manual/en/xmlreader.readinnerxml.php
     */
    public function readInnerXml(): string {}

    /**
     * Retrieve XML from current node, including itself
     * @return string Returns the contents of current node, including itself, as a string. Empty
     *     string on failure.
     * @link https://www.php.net/manual/en/xmlreader.readouterxml.php
     */
    public function readOuterXml(): string {}

    /**
     * Reads the contents of the current node as a string
     * @return string Returns the content of the current node as a string. Empty string on failure.
     * @link https://www.php.net/manual/en/xmlreader.readstring.php
     */
    public function readString(): string {}

    /**
     * Set parser options
     * @param int $property One of the parser option constants.
     * @param bool $value If set to `true` the option will be enabled otherwise will be disabled.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlreader.setparserproperty.php
     */
    public function setParserProperty(int $property, bool $value): bool {}

    /**
     * Set the filename or URI for a RelaxNG Schema
     * @param ?string $filename filename or URI pointing to a RelaxNG Schema.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlreader.setrelaxngschema.php
     */
    public function setRelaxNGSchema(?string $filename): bool {}

    /**
     * Set the data containing a RelaxNG Schema
     * @param ?string $source String containing the RelaxNG Schema.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlreader.setrelaxngschemasource.php
     */
    public function setRelaxNGSchemaSource(?string $source): bool {}

    /**
     * Validate document against XSD
     * @param ?string $filename The filename of the XSD schema.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlreader.setschema.php
     */
    public function setSchema(?string $filename): bool {}
}
