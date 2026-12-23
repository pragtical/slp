<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

namespace {
/**
 * `DOMAttr` represents an attribute in the `DOMElement` object.
 * @link https://www.php.net/manual/en/class.domattr.php
 */
class DOMAttr extends DOMNode
{
    /**
     * The name of the attribute.
     * @var string
     */
    public $name;

    /**
     * The element which contains the attribute or `null`.
     * @var ?DOMElement
     */
    public $ownerElement;

    /**
     * Not implemented yet, always is `null`.
     * @var mixed
     */
    public $schemaTypeInfo;

    /**
     * Not implemented yet, always is `true`.
     * @var bool
     */
    public $specified;

    /**
     * The value of the attribute.
     * @var string
     */
    public $value;

    /**
     * Creates a new `DOMAttr` object
     * @param string $name The tag name of the attribute.
     * @param string $value The value of the attribute.
     * @link https://www.php.net/manual/en/domattr.construct.php
     */
    public function __construct(string $name, string $value = '') {}

    /**
     * Checks if attribute is a defined ID
     * @return bool Returns `true` if this attribute is a defined ID, `false` otherwise.
     * @link https://www.php.net/manual/en/domattr.isid.php
     */
    public function isId(): bool {}
}

/**
 * The `DOMCdataSection` class inherits from `DOMText` for textual representation of CData
 *     constructs.
 * @link https://www.php.net/manual/en/class.domcdatasection.php
 */
class DOMCdataSection extends DOMText
{
    /**
     * Constructs a new DOMCdataSection object
     * @param string $data The value of the CDATA node. If not supplied, an empty CDATA node is
     *     created.
     * @link https://www.php.net/manual/en/domcdatasection.construct.php
     */
    public function __construct(string $data) {}
}

/**
 * Represents nodes with character data. No nodes directly correspond to this class, but other
 *     nodes do inherit from it.
 * @link https://www.php.net/manual/en/class.domcharacterdata.php
 */
class DOMCharacterData extends DOMNode
{
    /**
     * The contents of the node.
     * @var string
     */
    public $data;

    /**
     * The length of the contents.
     * @var int
     */
    public $length;

    /**
     * The next sibling element or `null`.
     * @var ?DOMElement
     */
    public $nextElementSibling;

    /**
     * The previous sibling element or `null`.
     * @var ?DOMElement
     */
    public $previousElementSibling;

    /**
     * Adds nodes after the character data
     * @link https://www.php.net/manual/en/domcharacterdata.after.php
     */
    public function after(...$nodes): void {}

    /**
     * Append the string to the end of the character data of the node
     * @param string $data The string to append.
     * @link https://www.php.net/manual/en/domcharacterdata.appenddata.php
     */
    public function appendData(string $data): true {}

    /**
     * Adds nodes before the character data
     * @link https://www.php.net/manual/en/domcharacterdata.before.php
     */
    public function before(...$nodes): void {}

    /**
     * Remove a range of characters from the character data
     * @param int $offset The offset from which to start removing.
     * @param int $count The number of characters to delete. If the sum of `offset` and `count`
     *     exceeds the length, then all characters to the end of the data are deleted.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domcharacterdata.deletedata.php
     */
    public function deleteData(int $offset, int $count): bool {}

    /**
     * Insert a string at the specified UTF-8 codepoint offset
     * @param int $offset The character offset at which to insert.
     * @param string $data The string to insert.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domcharacterdata.insertdata.php
     */
    public function insertData(int $offset, string $data): bool {}

    /**
     * Removes the character data node
     * @link https://www.php.net/manual/en/domcharacterdata.remove.php
     */
    public function remove(): void {}

    /**
     * Replace a substring within the character data
     * @param int $offset The offset from which to start replacing.
     * @param int $count The number of characters to replace. If the sum of `offset` and `count`
     *     exceeds the length, then all characters to the end of the data are replaced.
     * @param string $data The string with which the range must be replaced.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domcharacterdata.replacedata.php
     */
    public function replaceData(int $offset, int $count, string $data): bool {}

    /**
     * Replaces the character data with new nodes
     * @link https://www.php.net/manual/en/domcharacterdata.replacewith.php
     */
    public function replaceWith(...$nodes): void {}

    /**
     * Extracts a range of data from the character data
     * @param int $offset Start offset of substring to extract.
     * @param int $count The number of characters to extract.
     * @return mixed The specified substring. If the sum of `offset` and `count` exceeds the length,
     *     then all UTF-8 codepoints to the end of the data are returned.
     * @link https://www.php.net/manual/en/domcharacterdata.substringdata.php
     */
    public function substringData(int $offset, int $count) {}
}

/**
 * Represents child node in the document tree. Its interface includes `after`,
 * `before`, `remove` and `replaceWith`.
 * @link https://www.php.net/manual/en/class.domchildnode.php
 */
interface DOMChildNode
{
    /**
     * Adds nodes after the node
     * @param mixed $nodes Nodes to be added after the node. Strings are automatically converted to
     *     text nodes.
     * @link https://www.php.net/manual/en/domchildnode.after.php
     */
    public function after(...$nodes): void;

    /**
     * Adds nodes before the node
     * @param mixed $nodes Nodes to be added before the node. Strings are automatically converted to
     *     text nodes.
     * @link https://www.php.net/manual/en/domchildnode.before.php
     */
    public function before(...$nodes): void;

    /**
     * Removes the node
     * @link https://www.php.net/manual/en/domchildnode.remove.php
     */
    public function remove(): void;

    /**
     * Replaces the node with new nodes
     * @param mixed $nodes The replacement nodes. Strings are automatically converted to text nodes.
     * @link https://www.php.net/manual/en/domchildnode.replacewith.php
     */
    public function replaceWith(...$nodes): void;
}

/**
 * Represents comment nodes, characters delimited by `<!--` and `-->`.
 * @link https://www.php.net/manual/en/class.domcomment.php
 */
class DOMComment extends DOMCharacterData
{
    /**
     * Creates a new DOMComment object
     * @param string $data The value of the comment.
     * @link https://www.php.net/manual/en/domcomment.construct.php
     */
    public function __construct(string $data = '') {}
}

/**
 * Represents an entire HTML or XML document; serves as the root of the document tree.
 * @link https://www.php.net/manual/en/class.domdocument.php
 */
class DOMDocument extends DOMNode
{
    /**
     * Deprecated as of PHP 8.4.0. Actual encoding of the document, is a readonly
     * equivalent to `encoding`.
     * @var ?string
     */
    public $actualEncoding;

    /**
     * The number of child elements.
     * @var int
     */
    public $childElementCount;

    /**
     * Deprecated as of PHP 8.4.0. Configuration used when
     * `DOMDocument::normalizeDocument` is invoked.
     * @var mixed
     */
    public $config;

    /**
     * The Document Type Declaration associated with this document.
     * @var ?DOMDocumentType
     */
    public $doctype;

    /**
     * The `DOMElement` object that is the first document element. If not found,
     * this evaluates to `null`.
     * @var ?DOMElement
     */
    public $documentElement;

    /**
     * The location of the document or `null` if undefined.
     * @var ?string
     */
    public $documentURI;

    /**
     * Encoding of the document, as specified by the XML declaration. This
     * attribute is not present in the final DOM Level 3 specification, but is the
     * only way of manipulating XML document encoding in this implementation.
     * @var ?string
     */
    public $encoding;

    /**
     * First child element or `null`.
     * @var ?DOMElement
     */
    public $firstElementChild;

    /**
     * Nicely formats output with indentation and extra space. This has no effect
     * if the document was loaded with `preserveWhitespace` enabled.
     * @var bool
     */
    public $formatOutput;

    /**
     * The `DOMImplementation` object that handles this document.
     * @var DOMImplementation
     */
    public $implementation;

    /**
     * Last child element or `null`.
     * @var ?DOMElement
     */
    public $lastElementChild;

    /**
     * Do not remove redundant white space. Default to `true`. Setting this to
     * `false` has the same effect as passing `LIBXML_NOBLANKS` as `option` to
     * `DOMDocument::load` etc.
     * @var bool
     */
    public $preserveWhiteSpace;

    /**
     * Proprietary. Enables recovery mode, i.e. trying to parse non-well formed
     * documents. This attribute is not part of the DOM specification and is
     * specific to libxml.
     * @var bool
     */
    public $recover;

    /**
     * Set it to `true` to load external entities from a doctype declaration. This
     * is useful for including character entities in your XML document.
     * @var bool
     */
    public $resolveExternals;

    /**
     * Deprecated. Whether or not the document is standalone, as specified by the
     * XML declaration, corresponds to `xmlStandalone`.
     * @var bool
     */
    public $standalone;

    /**
     * Throws `DOMException` on errors. Default to `true`.
     * @var bool
     */
    public $strictErrorChecking;

    /**
     * Proprietary. Whether or not to substitute entities. This attribute is not
     * part of the DOM specification and is specific to libxml. Default to `false`.
     * @var bool
     */
    public $substituteEntities;

    /**
     * Loads and validates against the DTD. Default to `false`.
     * @var bool
     */
    public $validateOnParse;

    /**
     * Deprecated. Version of XML, corresponds to `xmlVersion`.
     * @var ?string
     */
    public $version;

    /**
     * An attribute specifying, as part of the XML declaration, the encoding of
     * this document. This is `null` when unspecified or when it is not known, such
     * as when the Document was created in memory.
     * @var ?string
     */
    public $xmlEncoding;

    /**
     * An attribute specifying, as part of the XML declaration, whether this
     * document is standalone. This is `false` when unspecified. A standalone
     * document is one where there are no external markup declarations. An example
     * of such a markup declaration is when the DTD declares an attribute with a
     * default value.
     * @var bool
     */
    public $xmlStandalone;

    /**
     * An attribute specifying, as part of the XML declaration, the version number
     * of this document. If there is no declaration and if this document supports
     * the "XML" feature, the value is "1.0".
     * @var ?string
     */
    public $xmlVersion;

    /**
     * Creates a new DOMDocument object
     * @param string $version The version number of the document as part of the XML declaration.
     * @param string $encoding The encoding of the document as part of the XML declaration.
     * @link https://www.php.net/manual/en/domdocument.construct.php
     */
    public function __construct(string $version = '1.0', string $encoding = '') {}

    /**
     * Transfer a node from another document
     * @param DOMNode $node The node to transfer.
     * @return DOMNode|false The node that was transferred, or `false` on error.
     * @link https://www.php.net/manual/en/domdocument.adoptnode.php
     */
    public function adoptNode(DOMNode $node): DOMNode|false {}

    /**
     * Appends nodes after the last child node
     * @link https://www.php.net/manual/en/domdocument.append.php
     */
    public function append(...$nodes): void {}

    /**
     * Create new attribute
     * @param string $localName The name of the attribute.
     * @return mixed The new `DOMAttr` or `false` if an error occurred.
     * @link https://www.php.net/manual/en/domdocument.createattribute.php
     */
    public function createAttribute(string $localName) {}

    /**
     * Create new attribute node with an associated namespace
     * @param ?string $namespace The URI of the namespace.
     * @param string $qualifiedName The tag name and prefix of the attribute, as `prefix:tagname`.
     * @return mixed The new `DOMAttr` or `false` if an error occurred.
     * @link https://www.php.net/manual/en/domdocument.createattributens.php
     */
    public function createAttributeNS(?string $namespace, string $qualifiedName) {}

    /**
     * Create new cdata node
     * @param string $data The content of the cdata.
     * @return mixed The new `DOMCDATASection` or `false` if an error occurred.
     * @link https://www.php.net/manual/en/domdocument.createcdatasection.php
     */
    public function createCDATASection(string $data) {}

    /**
     * Create new comment node
     * @param string $data The content of the comment.
     * @return DOMComment The new `DOMComment`.
     * @link https://www.php.net/manual/en/domdocument.createcomment.php
     */
    public function createComment(string $data): DOMComment {}

    /**
     * Create new document fragment
     * @return DOMDocumentFragment The new `DOMDocumentFragment`.
     * @link https://www.php.net/manual/en/domdocument.createdocumentfragment.php
     */
    public function createDocumentFragment(): DOMDocumentFragment {}

    /**
     * Create new element node
     * @param string $localName The tag name of the element.
     * @param string $value The value of the element. By default, an empty element will be created.
     *     The value can also be set later with DOMElement::$nodeValue.
     * @return mixed Returns a new instance of class `DOMElement` or `false` if an error occurred.
     * @link https://www.php.net/manual/en/domdocument.createelement.php
     */
    public function createElement(string $localName, string $value = '') {}

    /**
     * Create new element node with an associated namespace
     * @param ?string $namespace The URI of the namespace.
     * @param string $qualifiedName The qualified name of the element, as `prefix:tagname`.
     * @param string $value The value of the element. By default, an empty element will be created.
     *     You can also set the value later with DOMElement::$nodeValue.
     * @return mixed The new `DOMElement` or `false` if an error occurred.
     * @link https://www.php.net/manual/en/domdocument.createelementns.php
     */
    public function createElementNS(?string $namespace, string $qualifiedName, string $value = '') {}

    /**
     * Create new entity reference node
     * @param string $name The content of the entity reference, e.g. the entity reference minus the
     *     leading `&` and the trailing `;` characters.
     * @return mixed The new `DOMEntityReference` or `false` if an error occurred.
     * @link https://www.php.net/manual/en/domdocument.createentityreference.php
     */
    public function createEntityReference(string $name) {}

    /**
     * Creates new PI node
     * @param string $target The target of the processing instruction.
     * @param string $data The content of the processing instruction.
     * @return mixed The new `DOMProcessingInstruction` or `false` if an error occurred.
     * @link https://www.php.net/manual/en/domdocument.createprocessinginstruction.php
     */
    public function createProcessingInstruction(string $target, string $data = '') {}

    /**
     * Create new text node
     * @param string $data The content of the text.
     * @return DOMText The new `DOMText`.
     * @link https://www.php.net/manual/en/domdocument.createtextnode.php
     */
    public function createTextNode(string $data): DOMText {}

    /**
     * Searches for an element with a certain id
     * @param string $elementId The unique id value for an element.
     * @return ?DOMElement Returns the `DOMElement` or `null` if the element is not found.
     * @link https://www.php.net/manual/en/domdocument.getelementbyid.php
     */
    public function getElementById(string $elementId): ?DOMElement {}

    /**
     * Searches for all elements with given local tag name
     * @param string $qualifiedName The local name (without namespace) of the tag to match on. The
     *     special value `*` matches all tags.
     * @return DOMNodeList A new `DOMNodeList` object containing all the matched elements.
     * @link https://www.php.net/manual/en/domdocument.getelementsbytagname.php
     */
    public function getElementsByTagName(string $qualifiedName): DOMNodeList {}

    /**
     * Searches for all elements with given tag name in specified namespace
     * @param ?string $namespace The namespace URI of the elements to match on. The special value
     *     `"*"` matches all namespaces. Passing `null` matches the empty namespace.
     * @param string $localName The local name of the elements to match on. The special value `"*"`
     *     matches all local names.
     * @return DOMNodeList A new `DOMNodeList` object containing all the matched elements.
     * @link https://www.php.net/manual/en/domdocument.getelementsbytagnamens.php
     */
    public function getElementsByTagNameNS(?string $namespace, string $localName): DOMNodeList {}

    /**
     * Import node into current document
     * @param DOMNode $node The node to import.
     * @param bool $deep If set to `true`, this method will recursively import the subtree under the
     *     `node`.
     * @return mixed The copied node or `false`, if it cannot be copied.
     * @link https://www.php.net/manual/en/domdocument.importnode.php
     */
    public function importNode(DOMNode $node, bool $deep = false) {}

    /**
     * Load XML from a file
     * @param string $filename The path to the XML document.
     * @param int $options Bitwise `OR` of the libxml option constants.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domdocument.load.php
     */
    public function load(string $filename, int $options = 0): bool {}

    /**
     * Load HTML from a string
     * @param string $source The HTML string.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domdocument.loadhtml.php
     */
    public function loadHTML(string $source, int $options = 0): bool {}

    /**
     * Load HTML from a file
     * @param string $filename The path to the HTML file.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domdocument.loadhtmlfile.php
     */
    public function loadHTMLFile(string $filename, int $options = 0): bool {}

    /**
     * Load XML from a string
     * @param string $source The string containing the XML.
     * @param int $options Bitwise `OR` of the libxml option constants.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domdocument.loadxml.php
     */
    public function loadXML(string $source, int $options = 0): bool {}

    /**
     * Normalizes the document
     * @link https://www.php.net/manual/en/domdocument.normalizedocument.php
     */
    public function normalizeDocument(): void {}

    /**
     * Prepends nodes before the first child node
     * @link https://www.php.net/manual/en/domdocument.prepend.php
     */
    public function prepend(...$nodes): void {}

    /**
     * Register extended class used to create base node type
     * @param string $baseClass The DOM class that you want to extend. You can find a list of these
     *     classes in the chapter introduction.
     * @param ?string $extendedClass Your extended class name. If `null` is provided, any previously
     *     registered class extending `baseClass` will be removed.
     * @link https://www.php.net/manual/en/domdocument.registernodeclass.php
     */
    public function registerNodeClass(string $baseClass, ?string $extendedClass): true {}

    /**
     * Performs relaxNG validation on the document
     * @param string $filename The RNG file.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domdocument.relaxngvalidate.php
     */
    public function relaxNGValidate(string $filename): bool {}

    /**
     * Performs relaxNG validation on the document
     * @param string $source A string containing the RNG schema.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domdocument.relaxngvalidatesource.php
     */
    public function relaxNGValidateSource(string $source): bool {}

    /**
     * Replace children in document
     * @link https://www.php.net/manual/en/domdocument.replacechildren.php
     */
    public function replaceChildren(...$nodes): void {}

    /**
     * Dumps the internal XML tree back into a file
     * @param string $filename The path to the saved XML document.
     * @param int $options Additional Options. Currently only LIBXML_NOEMPTYTAG is supported.
     * @return int|false Returns the number of bytes written or `false` if an error occurred.
     * @link https://www.php.net/manual/en/domdocument.save.php
     */
    public function save(string $filename, int $options = 0): int|false {}

    /**
     * Dumps the internal document into a string using HTML formatting
     * @param ?DOMNode $node Optional parameter to output a subset of the document.
     * @return string|false Returns the HTML, or `false` if an error occurred.
     * @link https://www.php.net/manual/en/domdocument.savehtml.php
     */
    public function saveHTML(?DOMNode $node = NULL): string|false {}

    /**
     * Dumps the internal document into a file using HTML formatting
     * @param string $filename The path to the saved HTML document.
     * @return int|false Returns the number of bytes written or `false` if an error occurred.
     * @link https://www.php.net/manual/en/domdocument.savehtmlfile.php
     */
    public function saveHTMLFile(string $filename): int|false {}

    /**
     * Dumps the internal XML tree back into a string
     * @param ?DOMNode $node Use this parameter to output only a specific node without XML declaration
     *     rather than the entire document.
     * @return string|false Returns the XML, or `false` if an error occurred.
     * @link https://www.php.net/manual/en/domdocument.savexml.php
     */
    public function saveXML(?DOMNode $node = NULL, int $options = 0): string|false {}

    /**
     * Validates a document based on a schema. Only XML Schema 1.0 is supported.
     * @param string $filename The path to the schema.
     * @param int $flags A bitmask of Libxml schema validation flags. Currently the only supported
     *     value is LIBXML_SCHEMA_CREATE. Available since Libxml 2.6.14.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domdocument.schemavalidate.php
     */
    public function schemaValidate(string $filename, int $flags = 0): bool {}

    /**
     * Validates a document based on a schema
     * @param string $source A string containing the schema.
     * @param int $flags A bitmask of Libxml schema validation flags. Currently the only supported
     *     value is LIBXML_SCHEMA_CREATE. Available since Libxml 2.6.14.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domdocument.schemavalidatesource.php
     */
    public function schemaValidateSource(string $source, int $flags = 0): bool {}

    /**
     * Validates the document based on its DTD
     * @return bool Returns true on success or false on failure. If the document has no DTD attached,
     *     this method will return `false`.
     * @link https://www.php.net/manual/en/domdocument.validate.php
     */
    public function validate(): bool {}

    /**
     * Substitutes XIncludes in a DOMDocument Object
     * @return int|false Returns the number of XIncludes in the document, -1 if some processing
     *     failed, or `false` if there were no substitutions.
     * @link https://www.php.net/manual/en/domdocument.xinclude.php
     */
    public function xinclude(int $options = 0): int|false {}
}

/**
 * Represents document fragment in the document tree. Returned by
 * `DOMDocument.createDocumentFragment()`.
 * @link https://www.php.net/manual/en/class.domdocumentfragment.php
 */
class DOMDocumentFragment extends DOMNode
{
    /**
     * The number of child elements.
     * @var int
     */
    public $childElementCount;

    /**
     * First child element or `null`.
     * @var ?DOMElement
     */
    public $firstElementChild;

    /**
     * Last child element or `null`.
     * @var ?DOMElement
     */
    public $lastElementChild;

    /**
     * Constructs a `DOMDocumentFragment` object
     * @link https://www.php.net/manual/en/domdocumentfragment.construct.php
     */
    public function __construct() {}

    /**
     * Appends nodes after the last child node
     * @link https://www.php.net/manual/en/domdocumentfragment.append.php
     */
    public function append(...$nodes): void {}

    /**
     * Append raw XML data
     * @param string $data XML to append.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domdocumentfragment.appendxml.php
     */
    public function appendXML(string $data): bool {}

    /**
     * Prepends nodes before the first child node
     * @link https://www.php.net/manual/en/domdocumentfragment.prepend.php
     */
    public function prepend(...$nodes): void {}

    /**
     * Replace children in fragment
     * @link https://www.php.net/manual/en/domdocumentfragment.replacechildren.php
     */
    public function replaceChildren(...$nodes): void {}
}

/**
 * Each `DOMDocument` has a `doctype` attribute whose value is either `null` or a
 *     `DOMDocumentType` object.
 * @link https://www.php.net/manual/en/class.domdocumenttype.php
 */
class DOMDocumentType extends DOMNode
{
    /**
     * A `DOMNamedNodeMap` containing the general entities, both external and
     * internal, declared in the DTD.
     * @var DOMNamedNodeMap
     */
    public $entities;

    /**
     * The internal subset as a string, or `null` if there is none. This does not
     * contain the delimiting square brackets.
     * @var ?string
     */
    public $internalSubset;

    /**
     * The name of DTD; i.e., the name immediately following the `DOCTYPE` keyword.
     * @var string
     */
    public $name;

    /**
     * A `DOMNamedNodeMap` containing the notations declared in the DTD.
     * @var DOMNamedNodeMap
     */
    public $notations;

    /**
     * The public identifier of the external subset.
     * @var string
     */
    public $publicId;

    /**
     * The system identifier of the external subset. This may be an absolute URI or
     * not.
     * @var string
     */
    public $systemId;
}

/**
 * Represents element in the document tree. Returned by
 * `DOMDocument.getElementById()`.
 * @link https://www.php.net/manual/en/class.domelement.php
 */
class DOMElement extends DOMNode
{
    /**
     * The number of child elements.
     * @var int
     */
    public $childElementCount;

    /**
     * A string representing the classes of the element separated by spaces.
     * @var string
     */
    public $className;

    /**
     * First child element or `null`.
     * @var ?DOMElement
     */
    public $firstElementChild;

    /**
     * Reflects the element ID through the `"id"` attribute.
     * @var string
     */
    public $id;

    /**
     * Last child element or `null`.
     * @var ?DOMElement
     */
    public $lastElementChild;

    /**
     * The next sibling element or `null`.
     * @var ?DOMElement
     */
    public $nextElementSibling;

    /**
     * The previous sibling element or `null`.
     * @var ?DOMElement
     */
    public $previousElementSibling;

    /**
     * Not implemented yet, always return `null`
     * @var mixed
     */
    public $schemaTypeInfo;

    /**
     * The element name
     * @var string
     */
    public $tagName;

    /**
     * Creates a new DOMElement object
     * @param string $qualifiedName The tag name of the element. When also passing in namespaceURI,
     *     the element name may take a prefix to be associated with the URI.
     * @param ?string $value The value of the element.
     * @param string $namespace A namespace URI to create the element within a specific namespace.
     * @link https://www.php.net/manual/en/domelement.construct.php
     */
    public function __construct(string $qualifiedName, ?string $value = NULL, string $namespace = '') {}

    /**
     * Adds nodes after the element
     * @link https://www.php.net/manual/en/domelement.after.php
     */
    public function after(...$nodes): void {}

    /**
     * Appends nodes after the last child node
     * @link https://www.php.net/manual/en/domelement.append.php
     */
    public function append(...$nodes): void {}

    /**
     * Adds nodes before the element
     * @link https://www.php.net/manual/en/domelement.before.php
     */
    public function before(...$nodes): void {}

    /**
     * Returns value of attribute
     * @param string $qualifiedName The name of the attribute.
     * @return string The value of the attribute, or an empty string if no attribute with the given
     *     `qualifiedName` is found.
     * @link https://www.php.net/manual/en/domelement.getattribute.php
     */
    public function getAttribute(string $qualifiedName): string {}

    /**
     * Returns value of attribute
     * @param ?string $namespace The namespace URI.
     * @param string $localName The local name.
     * @return string The value of the attribute, or an empty string if no attribute with the given
     *     `localName` and `namespace` is found.
     * @link https://www.php.net/manual/en/domelement.getattributens.php
     */
    public function getAttributeNS(?string $namespace, string $localName): string {}

    /**
     * Get attribute names
     * @return array Return attribute names.
     * @link https://www.php.net/manual/en/domelement.getattributenames.php
     */
    public function getAttributeNames(): array {}

    /**
     * Returns attribute node
     * @param string $qualifiedName The name of the attribute.
     * @return mixed The attribute node. Note that for XML namespace declarations (`xmlns` and
     *     `xmlns:*` attributes) an instance of `DOMNameSpaceNode` is returned instead of a `DOMAttr`.
     * @link https://www.php.net/manual/en/domelement.getattributenode.php
     */
    public function getAttributeNode(string $qualifiedName) {}

    /**
     * Returns attribute node
     * @param ?string $namespace The namespace URI.
     * @param string $localName The local name.
     * @return mixed The attribute node. Note that for XML namespace declarations (`xmlns` and
     *     `xmlns:*` attributes) an instance of `DOMNameSpaceNode` is returned instead of a `DOMAttr`
     *     object.
     * @link https://www.php.net/manual/en/domelement.getattributenodens.php
     */
    public function getAttributeNodeNS(?string $namespace, string $localName) {}

    /**
     * Gets elements by tagname
     * @param string $qualifiedName The tag name. Use `*` to return all elements within the element
     *     tree.
     * @return DOMNodeList This function returns a new instance of the class `DOMNodeList` of all
     *     matched elements.
     * @link https://www.php.net/manual/en/domelement.getelementsbytagname.php
     */
    public function getElementsByTagName(string $qualifiedName): DOMNodeList {}

    /**
     * Get elements by namespaceURI and localName
     * @param ?string $namespace The namespace URI of the elements to match on. The special value
     *     `"*"` matches all namespaces. Passing `null` matches the empty namespace.
     * @param string $localName The local name of the elements to match on. The special value `"*"`
     *     matches all local names.
     * @return DOMNodeList This function returns a new instance of the class `DOMNodeList` of all
     *     matched elements in the order in which they are encountered in a preorder traversal of this
     *     element tree.
     * @link https://www.php.net/manual/en/domelement.getelementsbytagnamens.php
     */
    public function getElementsByTagNameNS(?string $namespace, string $localName): DOMNodeList {}

    /**
     * Checks to see if attribute exists
     * @param string $qualifiedName The attribute name.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domelement.hasattribute.php
     */
    public function hasAttribute(string $qualifiedName): bool {}

    /**
     * Checks to see if attribute exists
     * @param ?string $namespace The namespace URI.
     * @param string $localName The local name.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domelement.hasattributens.php
     */
    public function hasAttributeNS(?string $namespace, string $localName): bool {}

    /**
     * Insert adjacent element
     * @param string $where `beforebegin` - Insert before the target element. `afterbegin` - Insert as
     *     the first child of the target element. `beforeend` - Insert as the last child of the target
     *     element. `afterend` - Insert after the target element.
     * @param DOMElement $element The element to insert.
     * @return ?DOMElement Return `DOMElement` or `null` on failure.
     * @link https://www.php.net/manual/en/domelement.insertadjacentelement.php
     */
    public function insertAdjacentElement(string $where, DOMElement $element): ?DOMElement {}

    /**
     * Insert adjacent text
     * @param string $where `beforebegin` - Insert before the target element. `afterbegin` - Insert as
     *     the first child of the target element. `beforeend` - Insert as the last child of the target
     *     element. `afterend` - Insert after the target element.
     * @param string $data The string to insert.
     * @link https://www.php.net/manual/en/domelement.insertadjacenttext.php
     */
    public function insertAdjacentText(string $where, string $data): void {}

    /**
     * Prepends nodes before the first child node
     * @link https://www.php.net/manual/en/domelement.prepend.php
     */
    public function prepend(...$nodes): void {}

    /**
     * Removes the element
     * @link https://www.php.net/manual/en/domelement.remove.php
     */
    public function remove(): void {}

    /**
     * Removes attribute
     * @param string $qualifiedName The name of the attribute.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domelement.removeattribute.php
     */
    public function removeAttribute(string $qualifiedName): bool {}

    /**
     * Removes attribute
     * @param ?string $namespace The namespace URI.
     * @param string $localName The local name.
     * @link https://www.php.net/manual/en/domelement.removeattributens.php
     */
    public function removeAttributeNS(?string $namespace, string $localName): void {}

    /**
     * Removes attribute
     * @param DOMAttr $attr The attribute node.
     * @return mixed Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domelement.removeattributenode.php
     */
    public function removeAttributeNode(DOMAttr $attr) {}

    /**
     * Replace children in element
     * @link https://www.php.net/manual/en/domelement.replacechildren.php
     */
    public function replaceChildren(...$nodes): void {}

    /**
     * Replaces the element with new nodes
     * @link https://www.php.net/manual/en/domelement.replacewith.php
     */
    public function replaceWith(...$nodes): void {}

    /**
     * Adds new or modifies existing attribute
     * @param string $qualifiedName The name of the attribute.
     * @param string $value The value of the attribute.
     * @return mixed The created or modified `DOMAttr` or `false` if an error occurred.
     * @link https://www.php.net/manual/en/domelement.setattribute.php
     */
    public function setAttribute(string $qualifiedName, string $value) {}

    /**
     * Adds new attribute
     * @param ?string $namespace The namespace URI.
     * @param string $qualifiedName The qualified name of the attribute, as `prefix:tagname`.
     * @param string $value The value of the attribute.
     * @link https://www.php.net/manual/en/domelement.setattributens.php
     */
    public function setAttributeNS(?string $namespace, string $qualifiedName, string $value): void {}

    /**
     * Adds new attribute node to element
     * @param DOMAttr $attr The attribute node.
     * @return mixed Returns the old attribute if it has been replaced or `null` if there was no old
     *     attribute. If a `DOM_WRONG_DOCUMENT_ERR` error is raised, and `strictErrorChecking` is `false`,
     *     `false` is returned.
     * @link https://www.php.net/manual/en/domelement.setattributenode.php
     */
    public function setAttributeNode(DOMAttr $attr) {}

    /**
     * Adds new attribute node to element
     * @param DOMAttr $attr The attribute node.
     * @return mixed Returns the old attribute if it has been replaced or `null` if there was no old
     *     attribute. If a `DOM_WRONG_DOCUMENT_ERR` error is raised, and `strictErrorChecking` is `false`,
     *     `false` is returned.
     * @link https://www.php.net/manual/en/domelement.setattributenodens.php
     */
    public function setAttributeNodeNS(DOMAttr $attr) {}

    /**
     * Declares the attribute specified by name to be of type ID
     * @param string $qualifiedName The name of the attribute.
     * @param bool $isId Set it to `true` if you want `qualifiedName` to be of type ID, `false`
     *     otherwise.
     * @link https://www.php.net/manual/en/domelement.setidattribute.php
     */
    public function setIdAttribute(string $qualifiedName, bool $isId): void {}

    /**
     * Declares the attribute specified by local name and namespace URI to be of type ID
     * @param string $namespace The namespace URI of the attribute.
     * @param string $qualifiedName The local name of the attribute, as `prefix:tagname`.
     * @param bool $isId Set it to `true` if you want `name` to be of type ID, `false` otherwise.
     * @link https://www.php.net/manual/en/domelement.setidattributens.php
     */
    public function setIdAttributeNS(string $namespace, string $qualifiedName, bool $isId): void {}

    /**
     * Declares the attribute specified by node to be of type ID
     * @param DOMAttr $attr The attribute node.
     * @param bool $isId Set it to `true` if you want `name` to be of type ID, `false` otherwise.
     * @link https://www.php.net/manual/en/domelement.setidattributenode.php
     */
    public function setIdAttributeNode(DOMAttr $attr, bool $isId): void {}

    /**
     * Toggle attribute
     * @param string $qualifiedName The qualified name of the attribute.
     * @param ?bool $force if `null`, the function will toggle the attribute. if `true`, the function
     *     adds the attribute. if `false`, the function removes the attribute.
     * @return bool Returns `true` if the attribute is present after finishing the call, `false`
     *     otherwise.
     * @link https://www.php.net/manual/en/domelement.toggleattribute.php
     */
    public function toggleAttribute(string $qualifiedName, ?bool $force = NULL): bool {}
}

/**
 * This interface represents a known entity, either parsed or unparsed, in an XML document.
 * @link https://www.php.net/manual/en/class.domentity.php
 */
class DOMEntity extends DOMNode
{
    /**
     * Deprecated as of PHP 8.4.0. This has always been equal to `null`.
     * @var ?string
     */
    public $actualEncoding;

    /**
     * Deprecated as of PHP 8.4.0. This has always been equal to `null`.
     * @var ?string
     */
    public $encoding;

    /**
     * For unparsed entities, the name of the notation for the entity. For parsed
     * entities, this is `null`.
     * @var ?string
     */
    public $notationName;

    /**
     * The public identifier associated with the entity if specified, and `null`
     * otherwise.
     * @var ?string
     */
    public $publicId;

    /**
     * The system identifier associated with the entity if specified, and `null`
     * otherwise. This may be an absolute URI or not.
     * @var ?string
     */
    public $systemId;

    /**
     * Deprecated as of PHP 8.4.0. This has always been equal to `null`.
     * @var ?string
     */
    public $version;
}

/**
 * Represents entity reference in the document tree. Its interface includes
 * `__construct`.
 * @link https://www.php.net/manual/en/class.domentityreference.php
 */
class DOMEntityReference extends DOMNode
{
    /**
     * Creates a new DOMEntityReference object
     * @param string $name The name of the entity reference.
     * @link https://www.php.net/manual/en/domentityreference.construct.php
     */
    public function __construct(string $name) {}
}

/**
 * Represents exception in the document tree. Its interface includes `code`.
 * @link https://www.php.net/manual/en/class.domexception.php
 */
class DOMException extends Exception
{
    /**
     * An integer indicating the type of error generated
     * @var mixed
     */
    public $code;
}

/**
 * Represents implementation in the document tree. Its interface includes
 * `createDocument`, `createDocumentType` and `hasFeature`.
 * @link https://www.php.net/manual/en/class.domimplementation.php
 */
class DOMImplementation
{
    /**
     * Creates a DOMDocument object of the specified type with its document element
     * @param ?string $namespace The namespace URI of the document element to create.
     * @param string $qualifiedName The qualified name of the document element to create.
     * @param ?DOMDocumentType $doctype The type of document to create or `null`.
     * @return DOMDocument A new `DOMDocument` object. If `namespace`, `qualifiedName`, and `doctype`
     *     are null, the returned `DOMDocument` is empty with no document element.
     * @link https://www.php.net/manual/en/domimplementation.createdocument.php
     */
    public function createDocument(?string $namespace = NULL, string $qualifiedName = '', ?DOMDocumentType $doctype = NULL): DOMDocument {}

    /**
     * Creates an empty DOMDocumentType object
     * @param string $qualifiedName The qualified name of the document type to create.
     * @param string $publicId The external subset public identifier.
     * @param string $systemId The external subset system identifier.
     * @return mixed A new `DOMDocumentType` node with its `ownerDocument` set to `null` or `false` on
     *     error.
     * @link https://www.php.net/manual/en/domimplementation.createdocumenttype.php
     */
    public function createDocumentType(string $qualifiedName, string $publicId = '', string $systemId = '') {}

    /**
     * Test if the DOM implementation implements a specific feature
     * @param string $feature The feature to test.
     * @param string $version The version number of the `feature` to test. In level 2, this can be
     *     either `2.0` or `1.0`.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domimplementation.hasfeature.php
     */
    public function hasFeature(string $feature, string $version): bool {}
}

/**
 * Represents name space node in the document tree. Pass to `DOMNode.contains()`.
 * @link https://www.php.net/manual/en/class.domnamespacenode.php
 */
class DOMNameSpaceNode
{
    /**
     * Whether the node is connected to a document.
     * @var bool
     */
    public $isConnected;

    /**
     * The local part of the qualified name of this node.
     * @var ?string
     */
    public $localName;

    /**
     * The namespace URI declared by this node, or `null` if it is unspecified.
     * @var ?string
     */
    public $namespaceURI;

    /**
     * The qualified name of this node.
     * @var string
     */
    public $nodeName;

    /**
     * The type of the node. In this case it returns `XML_NAMESPACE_DECL_NODE` .
     * @var int
     */
    public $nodeType;

    /**
     * The namespace URI declared by this node, or `null` if the empty namespace.
     * @var ?string
     */
    public $nodeValue;

    /**
     * The `DOMDocument` object associated with this node, or `null` if this node
     * is a `DOMDocument`
     * @var ?DOMDocument
     */
    public $ownerDocument;

    /**
     * The parent element of this node. If there is no such element, this returns
     * `null`.
     * @var ?DOMElement
     */
    public $parentElement;

    /**
     * The parent of this node. If there is no such node, this returns `null`.
     * @var ?DOMNode
     */
    public $parentNode;

    /**
     * The namespace prefix declared by this node.
     * @var string
     */
    public $prefix;

    /**
     * Forbids serialization unless serialization methods are implemented in a subclass
     * @return array The method always throws an exception.
     * @link https://www.php.net/manual/en/domnamespacenode.sleep.php
     */
    public function __sleep(): array {}

    /**
     * Forbids unserialization unless unserialization methods are implemented in a subclass
     * @return void The method always throws an exception.
     * @link https://www.php.net/manual/en/domnamespacenode.wakeup.php
     */
    public function __wakeup(): void {}
}

/**
 * Represents named node map in the document tree. Its interface includes `length`,
 * `count`, `getIterator` and `getNamedItem`.
 * @link https://www.php.net/manual/en/class.domnamednodemap.php
 */
class DOMNamedNodeMap
{
    /**
     * The number of nodes in the map. The range of valid child node indices is `0`
     * to `length - 1` inclusive.
     * @var int
     */
    public $length;

    /**
     * Get number of nodes in the map
     * @return int Returns the number of nodes in the map, which is identical to the length property.
     * @link https://www.php.net/manual/en/domnamednodemap.count.php
     */
    public function count(): int {}

    /**
     * Retrieve an external iterator
     * @link https://www.php.net/manual/en/domnamednodemap.getiterator.php
     */
    public function getIterator(): Iterator {}

    /**
     * Retrieves a node specified by name
     * @param string $qualifiedName The `nodeName` of the node to retrieve.
     * @return ?DOMNode A node (of any type) with the specified `nodeName`, or `null` if no node is
     *     found.
     * @link https://www.php.net/manual/en/domnamednodemap.getnameditem.php
     */
    public function getNamedItem(string $qualifiedName): ?DOMNode {}

    /**
     * Retrieves a node specified by local name and namespace URI
     * @param ?string $namespace The namespace URI of the node to retrieve.
     * @param string $localName The local name of the node to retrieve.
     * @return ?DOMNode A node (of any type) with the specified local name and namespace URI, or
     *     `null` if no node is found.
     * @link https://www.php.net/manual/en/domnamednodemap.getnameditemns.php
     */
    public function getNamedItemNS(?string $namespace, string $localName): ?DOMNode {}

    /**
     * Retrieves a node specified by index
     * @param int $index Index into this map.
     * @return ?DOMNode The node at the `index`th position in the map, or `null` if that is not a
     *     valid index (greater than or equal to the number of nodes in this map).
     * @link https://www.php.net/manual/en/domnamednodemap.item.php
     */
    public function item(int $index): ?DOMNode {}
}

/**
 * Represents node in the document tree. Pass to `DOMDocument.adoptNode()` and
 * `DOMDocument.importNode()`.
 * @link https://www.php.net/manual/en/class.domnode.php
 */
class DOMNode
{
    /**
     * A `DOMNamedNodeMap` containing the attributes of this node (if it is a
     * `DOMElement`) or `null` otherwise.
     * @var ?DOMNamedNodeMap
     */
    public $attributes;

    /**
     * The absolute base URI of this node or `null` if the implementation wasn't
     * able to obtain an absolute URI.
     * @var ?string
     */
    public $baseURI;

    /**
     * A `DOMNodeList` that contains all children of this node. If there are no
     * children, this is an empty `DOMNodeList`.
     * @var DOMNodeList
     */
    public $childNodes;

    /**
     * The first child of this node. If there is no such node, this returns `null`.
     * @var ?DOMNode
     */
    public $firstChild;

    /**
     * Whether the node is connected to a document
     * @var bool
     */
    public $isConnected;

    /**
     * The last child of this node. If there is no such node, this returns `null`.
     * @var ?DOMNode
     */
    public $lastChild;

    /**
     * Returns the local part of the qualified name of this node.
     * @var ?string
     */
    public $localName;

    /**
     * The namespace URI of this node, or `null` if it is unspecified.
     * @var ?string
     */
    public $namespaceURI;

    /**
     * The node immediately following this node. If there is no such node, this
     * returns `null`.
     * @var ?DOMNode
     */
    public $nextSibling;

    /**
     * Returns the most accurate name for the current node type
     * @var string
     */
    public $nodeName;

    /**
     * Gets the type of the node. One of the predefined `XML_*_NODE` constants
     * @var int
     */
    public $nodeType;

    /**
     * The value of this node, depending on its type. Contrary to the W3C
     * specification, the node value of `DOMElement` nodes is equal to
     * DOMNode::textContent instead of `null`.
     * @var ?string
     */
    public $nodeValue;

    /**
     * The `DOMDocument` object associated with this node, or `null` if this node
     * does not have an associated document (e.g. if it is detached, or if it is a
     * `DOMDocument`).
     * @var ?DOMDocument
     */
    public $ownerDocument;

    /**
     * The parent element of this element. If there is no such element, this
     * returns `null`.
     * @var ?DOMElement
     */
    public $parentElement;

    /**
     * The parent of this node. If there is no such node, this returns `null`.
     * @var ?DOMNode
     */
    public $parentNode;

    /**
     * The namespace prefix of this node.
     * @var string
     */
    public $prefix;

    /**
     * The node immediately preceding this node. If there is no such node, this
     * returns `null`.
     * @var ?DOMNode
     */
    public $previousSibling;

    /**
     * The text content of this node and its descendants.
     * @var string
     */
    public $textContent;

    /**
     * Canonicalize nodes to a string
     * @param bool $exclusive Enable exclusive parsing of only the nodes matched by the provided xpath
     *     or namespace prefixes.
     * @param bool $withComments Retain comments in output.
     * @param ?array $nsPrefixes An array of namespace prefixes to filter the nodes by.
     * @return string|false Returns canonicalized nodes as a stringReturns false on failure.
     * @link https://www.php.net/manual/en/domnode.c14n.php
     */
    public function C14N(bool $exclusive = false, bool $withComments = false, ?array $xpath = NULL, ?array $nsPrefixes = NULL): string|false {}

    /**
     * Canonicalize nodes to a file
     * @param string $uri Path to write the output to.
     * @param bool $exclusive Enable exclusive parsing of only the nodes matched by the provided xpath
     *     or namespace prefixes.
     * @param bool $withComments Retain comments in output.
     * @param ?array $nsPrefixes An array of namespace prefixes to filter the nodes by.
     * @return int|false Number of bytes writtenReturns false on failure.
     * @link https://www.php.net/manual/en/domnode.c14nfile.php
     */
    public function C14NFile(string $uri, bool $exclusive = false, bool $withComments = false, ?array $xpath = NULL, ?array $nsPrefixes = NULL): int|false {}

    /**
     * Set when the other node is a descendant of the reference node.
     * @var int
     */
    public const DOCUMENT_POSITION_CONTAINED_BY = UNKNOWN;

    /**
     * Set when the other node is an ancestor of the reference node.
     * @var int
     */
    public const DOCUMENT_POSITION_CONTAINS = UNKNOWN;

    /**
     * Set when the other node and reference node are not in the same tree.
     * @var int
     */
    public const DOCUMENT_POSITION_DISCONNECTED = UNKNOWN;

    /**
     * Set when the other node follows the reference node.
     * @var int
     */
    public const DOCUMENT_POSITION_FOLLOWING = UNKNOWN;

    /**
     * Set when the result depends on implementation-specific behaviour and may not
     * be portable. This may happen with disconnected nodes or with attribute
     * nodes.
     * @var int
     */
    public const DOCUMENT_POSITION_IMPLEMENTATION_SPECIFIC = UNKNOWN;

    /**
     * Set when the other node precedes the reference node.
     * @var int
     */
    public const DOCUMENT_POSITION_PRECEDING = UNKNOWN;

    /**
     * Forbids serialization unless serialization methods are implemented in a subclass
     * @return array The method always throws an exception.
     * @link https://www.php.net/manual/en/domnode.sleep.php
     */
    public function __sleep(): array {}

    /**
     * Forbids unserialization unless unserialization methods are implemented in a subclass
     * @return void The method always throws an exception.
     * @link https://www.php.net/manual/en/domnode.wakeup.php
     */
    public function __wakeup(): void {}

    /**
     * Adds new child at the end of the children
     * @param DOMNode $node The appended child.
     * @return mixed The node added or `false` on error.
     * @link https://www.php.net/manual/en/domnode.appendchild.php
     */
    public function appendChild(DOMNode $node) {}

    /**
     * Clones a node
     * @param bool $deep Indicates whether to copy all descendant nodes. This parameter is defaulted
     *     to `false`.
     * @return mixed The cloned node.
     * @link https://www.php.net/manual/en/domnode.clonenode.php
     */
    public function cloneNode(bool $deep = false) {}

    /**
     * Compares the position of two nodes
     * @param DOMNode $other The node for which the position should be compared for, relative to this
     *     node.
     * @return int A bitmask of the `DOMNode::DOCUMENT_POSITION_*` constants.
     * @link https://www.php.net/manual/en/domnode.comparedocumentposition.php
     */
    public function compareDocumentPosition(DOMNode $other): int {}

    /**
     * Checks if node contains other node
     * @param DOMNode|DOMNameSpaceNode|null $other Node to be checked.
     * @return bool Returns `true` if node contains `other` node, `false` otherwise.
     * @link https://www.php.net/manual/en/domnode.contains.php
     */
    public function contains(DOMNode|DOMNameSpaceNode|null $other): bool {}

    /**
     * Get line number for a node
     * @return int Returns the line number where the node was defined at parse time. If the node was
     *     created manually, the return value will be `0`.
     * @link https://www.php.net/manual/en/domnode.getlineno.php
     */
    public function getLineNo(): int {}

    /**
     * Get an XPath for a node
     * @return ?string Returns a `string` containing the XPath, or `null` in case of an error.
     * @link https://www.php.net/manual/en/domnode.getnodepath.php
     */
    public function getNodePath(): ?string {}

    /**
     * Get root node
     * @param ?array $options This parameter has no effect yet.
     * @return DOMNode Returns the root node.
     * @link https://www.php.net/manual/en/domnode.getrootnode.php
     */
    public function getRootNode(?array $options = NULL): DOMNode {}

    /**
     * Checks if node has attributes
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domnode.hasattributes.php
     */
    public function hasAttributes(): bool {}

    /**
     * Checks if node has children
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domnode.haschildnodes.php
     */
    public function hasChildNodes(): bool {}

    /**
     * Adds a new child before a reference node
     * @param DOMNode $node The new node.
     * @param ?DOMNode $child The reference node. If not supplied, `node` is appended to the children.
     * @return mixed The inserted node or `false` on error.
     * @link https://www.php.net/manual/en/domnode.insertbefore.php
     */
    public function insertBefore(DOMNode $node, ?DOMNode $child = NULL) {}

    /**
     * Checks if the specified namespaceURI is the default namespace or not
     * @param string $namespace The namespace URI to look for.
     * @return bool Returns `true` if `namespace` is the default namespace, `false` otherwise.
     * @link https://www.php.net/manual/en/domnode.isdefaultnamespace.php
     */
    public function isDefaultNamespace(string $namespace): bool {}

    /**
     * Checks that both nodes are equal
     * @param ?DOMNode $otherNode The node.
     * @return bool Returns `true` if both nodes are equal, `false` otherwise.
     * @link https://www.php.net/manual/en/domnode.isequalnode.php
     */
    public function isEqualNode(?DOMNode $otherNode): bool {}

    /**
     * Indicates if two nodes are the same node
     * @param DOMNode $otherNode The compared node.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domnode.issamenode.php
     */
    public function isSameNode(DOMNode $otherNode): bool {}

    /**
     * Checks if feature is supported for specified version
     * @param string $feature The feature to test. See the example of `DOMImplementation::hasFeature`
     *     for a list of features.
     * @param string $version The version number of the `feature` to test.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domnode.issupported.php
     */
    public function isSupported(string $feature, string $version): bool {}

    /**
     * Gets the namespace URI of the node based on the prefix
     * @param ?string $prefix The prefix to look for. If this parameter is `null`, the method will
     *     return the default namespace URI, if any.
     * @return ?string Returns the associated namespace URI or `null` if none is found.
     * @link https://www.php.net/manual/en/domnode.lookupnamespaceuri.php
     */
    public function lookupNamespaceURI(?string $prefix): ?string {}

    /**
     * Gets the namespace prefix of the node based on the namespace URI
     * @param string $namespace The namespace URI.
     * @return ?string The prefix of the namespace or `null` on error.
     * @link https://www.php.net/manual/en/domnode.lookupprefix.php
     */
    public function lookupPrefix(string $namespace): ?string {}

    /**
     * Normalizes the node
     * @link https://www.php.net/manual/en/domnode.normalize.php
     */
    public function normalize(): void {}

    /**
     * Removes child from list of children
     * @param DOMNode $child The removed child.
     * @return mixed If the child could be removed the function returns the old child or `false` on
     *     error.
     * @link https://www.php.net/manual/en/domnode.removechild.php
     */
    public function removeChild(DOMNode $child) {}

    /**
     * Replaces a child
     * @param DOMNode $node The new node. It must be a member of the target document, i.e. created by
     *     one of the DOMDocument->createXXX() methods or imported in the document by .
     * @param DOMNode $child The old node.
     * @return mixed The old node or `false` if an error occurred.
     * @link https://www.php.net/manual/en/domnode.replacechild.php
     */
    public function replaceChild(DOMNode $node, DOMNode $child) {}
}

/**
 * Represents node list in the document tree. Returned by
 * `DOMDocument.getElementsByTagName()` and `DOMDocument.getElementsByTagNameNS()`.
 * @link https://www.php.net/manual/en/class.domnodelist.php
 */
class DOMNodeList
{
    /**
     * The number of nodes in the list. The range of valid child node indices is 0
     * to `length - 1` inclusive.
     * @var int
     */
    public $length;

    /**
     * Get number of nodes in the list
     * @return int Returns the number of nodes in the list, which is identical to the length property.
     * @link https://www.php.net/manual/en/domnodelist.count.php
     */
    public function count(): int {}

    /**
     * Retrieve an external iterator
     * @link https://www.php.net/manual/en/domnodelist.getiterator.php
     */
    public function getIterator(): Iterator {}

    /**
     * Retrieves a node specified by index
     * @param int $index Index of the node into the collection.
     * @return mixed The node at the `index`th position in the `DOMNodeList`, or `null` if that is not
     *     a valid index.
     * @link https://www.php.net/manual/en/domnodelist.item.php
     */
    public function item(int $index) {}
}

/**
 * Represents notation in the document tree. Its interface includes `publicId` and
 * `systemId`.
 * @link https://www.php.net/manual/en/class.domnotation.php
 */
class DOMNotation extends DOMNode
{
    /**
     * The public identifier associated with the notation.
     * @var string
     */
    public $publicId;

    /**
     * The system identifier associated with the notation.
     * @var string
     */
    public $systemId;
}

/**
 * Represents parent node in the document tree. Its interface includes `append`,
 * `prepend` and `replaceChildren`.
 * @link https://www.php.net/manual/en/class.domparentnode.php
 */
interface DOMParentNode
{
    /**
     * Appends nodes after the last child node
     * @param mixed $nodes The nodes to append. Strings are automatically converted to text nodes.
     * @link https://www.php.net/manual/en/domparentnode.append.php
     */
    public function append(...$nodes): void;

    /**
     * Prepends nodes before the first child node
     * @param mixed $nodes The nodes to prepend. Strings are automatically converted to text nodes.
     * @link https://www.php.net/manual/en/domparentnode.prepend.php
     */
    public function prepend(...$nodes): void;

    /**
     * Replace children in node
     * @param mixed $nodes The nodes replacing the children. Strings are automatically converted to
     *     text nodes.
     * @link https://www.php.net/manual/en/domparentnode.replacechildren.php
     */
    public function replaceChildren(...$nodes): void;
}

/**
 * Represents processing instruction in the document tree. Its interface includes
 * `data`, `target` and `__construct`.
 * @link https://www.php.net/manual/en/class.domprocessinginstruction.php
 */
class DOMProcessingInstruction extends DOMNode
{
    /**
     * Application-specific data.
     * @var string
     */
    public $data;

    /**
     * A string representing to what application the data is intended for.
     * @var string
     */
    public $target;

    /**
     * Creates a new `DOMProcessingInstruction` object
     * @param string $name The tag name of the processing instruction.
     * @param string $value The value of the processing instruction.
     * @link https://www.php.net/manual/en/domprocessinginstruction.construct.php
     */
    public function __construct(string $name, string $value = '') {}
}

/**
 * If the specified range of text does not fit into a `string`.
 * @var int
 */
const DOMSTRING_SIZE_ERR = UNKNOWN;

/**
 * The `DOMText` class inherits from `DOMCharacterData` and represents the textual content of a
 *     `DOMElement` or `DOMAttr`.
 * @link https://www.php.net/manual/en/class.domtext.php
 */
class DOMText extends DOMCharacterData
{
    /**
     * Holds all the text of logically-adjacent (not separated by Element, Comment
     * or Processing Instruction) Text nodes.
     * @var string
     */
    public $wholeText;

    /**
     * Creates a new `DOMText` object
     * @param string $data The value of the text node. If not supplied an empty text node is created.
     * @link https://www.php.net/manual/en/domtext.construct.php
     */
    public function __construct(string $data = '') {}

    /**
     * Returns whether this text node contains whitespace in element content
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domtext.iselementcontentwhitespace.php
     */
    public function isElementContentWhitespace(): bool {}

    /**
     * Indicates whether this text node contains whitespace
     * @return bool Returns `true` if node contains zero or more whitespace characters and nothing
     *     else. Returns `false` otherwise.
     * @link https://www.php.net/manual/en/domtext.iswhitespaceinelementcontent.php
     */
    public function isWhitespaceInElementContent(): bool {}

    /**
     * Breaks this node into two nodes at the specified offset
     * @param int $offset The offset at which to split, starting from 0.
     * @return mixed The new node of the same type, which contains all the content at and after the
     *     `offset`.
     * @link https://www.php.net/manual/en/domtext.splittext.php
     */
    public function splitText(int $offset) {}
}

/**
 * Represents x path in the document tree. Its interface includes `document`,
 * `registerNodeNamespaces`, `__construct` and `evaluate`.
 * @link https://www.php.net/manual/en/class.domxpath.php
 */
class DOMXPath
{
    /**
     * The document that is linked to this object.
     * @var DOMDocument
     */
    public $document;

    /**
     * When set to `true`, namespaces in the node are registered.
     * @var bool
     */
    public $registerNodeNamespaces;

    /**
     * Creates a new `DOMXPath` object
     * @param DOMDocument $document The `DOMDocument` associated with the `DOMXPath`.
     * @link https://www.php.net/manual/en/domxpath.construct.php
     */
    public function __construct(DOMDocument $document, bool $registerNodeNS = true) {}

    /**
     * Evaluates the given XPath expression and returns a typed result if possible
     * @param string $expression The XPath expression to execute.
     * @param ?DOMNode $contextNode The optional `contextNode` can be specified for doing relative
     *     XPath queries. By default, the queries are relative to the root element.
     * @return mixed Returns a typed result if possible or a `DOMNodeList` containing all nodes
     *     matching the given XPath `expression`.
     * @link https://www.php.net/manual/en/domxpath.evaluate.php
     */
    public function evaluate(string $expression, ?DOMNode $contextNode = NULL, bool $registerNodeNS = true): mixed {}

    /**
     * Evaluates the given XPath expression
     * @param string $expression The XPath expression to execute.
     * @param ?DOMNode $contextNode The optional `contextNode` can be specified for doing relative
     *     XPath queries. By default, the queries are relative to the root element.
     * @return mixed Returns a `DOMNodeList` containing all nodes matching the given XPath
     *     `expression`. Any expression which does not return nodes will return an empty `DOMNodeList`.
     * @link https://www.php.net/manual/en/domxpath.query.php
     */
    public function query(string $expression, ?DOMNode $contextNode = NULL, bool $registerNodeNS = true): mixed {}

    /**
     * Quotes a string for use in an XPath expression
     * @param string $str The string to quote.
     * @return string Returns a quoted string to be used in an XPath expression.
     * @link https://www.php.net/manual/en/domxpath.quote.php
     */
    public static function quote(string $str): string {}

    /**
     * Registers the namespace with the `DOMXPath` object
     * @param string $prefix The prefix.
     * @param string $namespace The URI of the namespace.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/domxpath.registernamespace.php
     */
    public function registerNamespace(string $prefix, string $namespace): bool {}

    /**
     * Register a PHP function as namespaced XPath function
     * @param string $namespaceURI The URI of the namespace.
     * @param string $name The local function name inside the namespace.
     * @param callable $callable The PHP function to call when the XPath function gets called within
     *     the XPath expression. When a node list is passed as parameter to the callback, they are arrays
     *     containing the matched DOM nodes.
     * @link https://www.php.net/manual/en/domxpath.registerphpfunctionns.php
     */
    public function registerPhpFunctionNS(string $namespaceURI, string $name, callable $callable): void {}

    /**
     * Register PHP functions as XPath functions
     * @param array|string|null $restrict Use this parameter to only allow certain functions to be
     *     called from XPath.
     * @link https://www.php.net/manual/en/domxpath.registerphpfunctions.php
     */
    public function registerPhpFunctions(array|string|null $restrict = NULL): void {}
}

/**
 * Raised if this node is of a type that does not allow children of the type of the
 * `node` node, or if the node to put in is one of this node's ancestors or this node
 * itself.
 * @var int
 */
const DOM_HIERARCHY_REQUEST_ERR = UNKNOWN;

/**
 * Raised if `offset` is negative or greater than the number of UTF-8 codepoints in
 * data, or if `count` is negative.
 * @var int
 */
const DOM_INDEX_SIZE_ERR = UNKNOWN;

/**
 * If an attempt is made to add an attribute that is already in use elsewhere.
 * @var int
 */
const DOM_INUSE_ATTRIBUTE_ERR = UNKNOWN;

/**
 * If a parameter or an operation is not supported by the underlying object.
 * @var int
 */
const DOM_INVALID_ACCESS_ERR = UNKNOWN;

/**
 * Raised if `target` contains an invalid character.
 * @var int
 */
const DOM_INVALID_CHARACTER_ERR = UNKNOWN;

/**
 * If an attempt is made to modify the type of the underlying object.
 * @var int
 */
const DOM_INVALID_MODIFICATION_ERR = UNKNOWN;

/**
 * If an attempt is made to use an object that is not, or is no longer, usable.
 * @var int
 */
const DOM_INVALID_STATE_ERR = UNKNOWN;

/**
 * Raised if there is an error with the namespace, as determined by `qualifiedName`.
 * @var int
 */
const DOM_NAMESPACE_ERR = UNKNOWN;

/**
 * Raised if `child` is not a child of this node.
 * @var int
 */
const DOM_NOT_FOUND_ERR = UNKNOWN;

/**
 * Raised if the node type is not supported for document transfers.
 * @var int
 */
const DOM_NOT_SUPPORTED_ERR = UNKNOWN;

/**
 * If data is specified for a node which does not support data.
 * @var int
 */
const DOM_NO_DATA_ALLOWED_ERR = UNKNOWN;

/**
 * Raised if this node is readonly or if the previous parent of the node being inserted
 * is readonly.
 * @var int
 */
const DOM_NO_MODIFICATION_ALLOWED_ERR = UNKNOWN;

/**
 * Error code not part of the DOM specification. Meant for PHP errors. Deprecated as of
 * PHP 8.4.0 because this is no longer used. Prior to PHP 8.4.0, this was
 * inconsistently used to indicate out-of-memory situations.
 * @var int
 */
const DOM_PHP_ERR = UNKNOWN;

/**
 * If an invalid or illegal string is specified.
 * @var int
 */
const DOM_SYNTAX_ERR = UNKNOWN;

/**
 * If a call to a method such as insertBefore or removeChild would make the Node
 * invalid with respect to "partial validity", this exception would be raised and the
 * operation would not be done.
 * @var int
 */
const DOM_VALIDATION_ERR = UNKNOWN;

/**
 * Raised if `node` was created from a different document than the one that created
 * this node.
 * @var int
 */
const DOM_WRONG_DOCUMENT_ERR = UNKNOWN;

/**
 * DOM attribute cdata identifier. Compare the node’s `nodeType` or the declaration’s
 * type to distinguish XML constructs.
 * @var int
 */
const XML_ATTRIBUTE_CDATA = UNKNOWN;

/**
 * DOM attribute decl node identifier. Compare the node’s `nodeType` or the
 * declaration’s type to distinguish XML constructs.
 * @var int
 */
const XML_ATTRIBUTE_DECL_NODE = UNKNOWN;

/**
 * DOM attribute entity identifier. Compare the node’s `nodeType` or the
 * declaration’s type to distinguish XML constructs.
 * @var int
 */
const XML_ATTRIBUTE_ENTITY = UNKNOWN;

/**
 * DOM attribute enumeration identifier. Compare the node’s `nodeType` or the
 * declaration’s type to distinguish XML constructs.
 * @var int
 */
const XML_ATTRIBUTE_ENUMERATION = UNKNOWN;

/**
 * DOM attribute ID identifier. Compare the node’s `nodeType` or the declaration’s
 * type to distinguish XML constructs.
 * @var int
 */
const XML_ATTRIBUTE_ID = UNKNOWN;

/**
 * DOM attribute idref identifier. Compare the node’s `nodeType` or the declaration’s
 * type to distinguish XML constructs.
 * @var int
 */
const XML_ATTRIBUTE_IDREF = UNKNOWN;

/**
 * DOM attribute idrefs identifier. Compare the node’s `nodeType` or the
 * declaration’s type to distinguish XML constructs.
 * @var int
 */
const XML_ATTRIBUTE_IDREFS = UNKNOWN;

/**
 * DOM attribute nmtoken identifier. Compare the node’s `nodeType` or the
 * declaration’s type to distinguish XML constructs.
 * @var int
 */
const XML_ATTRIBUTE_NMTOKEN = UNKNOWN;

/**
 * DOM attribute nmtokens identifier. Compare the node’s `nodeType` or the
 * declaration’s type to distinguish XML constructs.
 * @var int
 */
const XML_ATTRIBUTE_NMTOKENS = UNKNOWN;

/**
 * Node is a `DOMAttr` / `Dom\Attr`
 * @var int
 */
const XML_ATTRIBUTE_NODE = UNKNOWN;

/**
 * DOM attribute notation identifier. Compare the node’s `nodeType` or the
 * declaration’s type to distinguish XML constructs.
 * @var int
 */
const XML_ATTRIBUTE_NOTATION = UNKNOWN;

/**
 * Node is a `DOMCharacterData` / `Dom\CharacterData`
 * @var int
 */
const XML_CDATA_SECTION_NODE = UNKNOWN;

/**
 * Node is a `DOMComment` / `Dom\Comment`
 * @var int
 */
const XML_COMMENT_NODE = UNKNOWN;

/**
 * Node is a `DOMDocumentFragment` / `Dom\DocumentFragment`
 * @var int
 */
const XML_DOCUMENT_FRAG_NODE = UNKNOWN;

/**
 * Node is a `DOMDocument` / `Dom\Document`
 * @var int
 */
const XML_DOCUMENT_NODE = UNKNOWN;

/**
 * Node is a `DOMDocumentType` / `Dom\DocumentType`
 * @var int
 */
const XML_DOCUMENT_TYPE_NODE = UNKNOWN;

/**
 * DOM dtd node identifier. Compare the node’s `nodeType` or the declaration’s type
 * to distinguish XML constructs.
 * @var int
 */
const XML_DTD_NODE = UNKNOWN;

/**
 * DOM element decl node identifier. Compare the node’s `nodeType` or the
 * declaration’s type to distinguish XML constructs.
 * @var int
 */
const XML_ELEMENT_DECL_NODE = UNKNOWN;

/**
 * Node is a `DOMElement` / `Dom\Element`
 * @var int
 */
const XML_ELEMENT_NODE = UNKNOWN;

/**
 * DOM entity decl node identifier. Compare the node’s `nodeType` or the
 * declaration’s type to distinguish XML constructs.
 * @var int
 */
const XML_ENTITY_DECL_NODE = UNKNOWN;

/**
 * Node is a `DOMEntity` / `Dom\Entity`
 * @var int
 */
const XML_ENTITY_NODE = UNKNOWN;

/**
 * Node is a `DOMEntityReference` / `Dom\EntityReference`
 * @var int
 */
const XML_ENTITY_REF_NODE = UNKNOWN;

/**
 * DOM HTML document node identifier. Compare the node’s `nodeType` or the
 * declaration’s type to distinguish XML constructs.
 * @var int
 */
const XML_HTML_DOCUMENT_NODE = UNKNOWN;

/**
 * A namespace declaration node.
 * @var int
 */
const XML_LOCAL_NAMESPACE = UNKNOWN;

/**
 * DOM namespace decl node identifier. Compare the node’s `nodeType` or the
 * declaration’s type to distinguish XML constructs.
 * @var int
 */
const XML_NAMESPACE_DECL_NODE = UNKNOWN;

/**
 * Node is a `DOMNotation` / `Dom\Notation`
 * @var int
 */
const XML_NOTATION_NODE = UNKNOWN;

/**
 * Node is a `DOMProcessingInstruction` / `Dom\ProcessingInstruction`
 * @var int
 */
const XML_PI_NODE = UNKNOWN;

/**
 * Node is a `DOMText` / `Dom\Text`
 * @var int
 */
const XML_TEXT_NODE = UNKNOWN;

/**
 * Gets a `DOMAttr` or `DOMElement` object from a `SimpleXMLElement` object
 * @param object $node The attribute or element node to import (a `SimpleXMLElement` instance).
 * @return DOMAttr|DOMElement The `DOMAttr` or `DOMElement`.
 * @link https://www.php.net/manual/en/function.dom-import-simplexml.php
 */
function dom_import_simplexml(object $node): DOMAttr|DOMElement {}
}

/**
 * Create and inspect HTML and XML document trees with `Dom\HTMLDocument` and
 * `Dom\XMLDocument`. Nodes belong to their owning document.
 */
namespace Dom {
/**
 * Represents adjacent position in the document tree. Pass to
 * `Dom.Element.insertAdjacentElement()` and `Dom.Element.insertAdjacentHTML()`.
 * @link https://www.php.net/manual/en/enum.dom-adjacentposition.php
 */
class AdjacentPosition
{
    /**
     * Name of this enum case as written in its declaration. This can differ from the
     * backing value.
     * @var string
     */
    public $name;

    /**
     * DOM value information for `Dom\AdjacentPosition`. Read it from the node when
     * inspecting document structure.
     * @var string
     */
    public $value;

    /**
     * Insert inside the element, before its first child.
     * @var Dom\AdjacentPosition
     */
    public const AfterBegin = UNKNOWN;

    /**
     * Insert as a sibling immediately after the element.
     * @var Dom\AdjacentPosition
     */
    public const AfterEnd = UNKNOWN;

    /**
     * Insert as a sibling immediately before the element.
     * @var Dom\AdjacentPosition
     */
    public const BeforeBegin = UNKNOWN;

    /**
     * Insert inside the element, after its last child.
     * @var Dom\AdjacentPosition
     */
    public const BeforeEnd = UNKNOWN;

    /**
     * Return the enum cases in declaration order.
     */
    public static function cases(): array {}

    /**
     * Look up a case by backing value. An unknown value raises `ValueError`.
     */
    public static function from(string|int $value): static {}

    /**
     * Look up a case by backing value, returning `null` if there is no match.
     */
    public static function tryFrom(string|int $value): ?static {}
}

/**
 * `DOMAttr` represents an attribute in the `DOMElement` object.
 * @link https://www.php.net/manual/en/class.dom-attr.php
 */
class Attr extends \Dom\Node
{
    /**
     * The local name of the attribute.
     * @var string
     */
    public $localName;

    /**
     * The qualified name of the attribute.
     * @var string
     */
    public $name;

    /**
     * The namespace URI of the attribute.
     * @var ?string
     */
    public $namespaceURI;

    /**
     * The element that contains the attribute or `null`.
     * @var ?Dom\Element
     */
    public $ownerElement;

    /**
     * The namespace prefix of the attribute.
     * @var ?string
     */
    public $prefix;

    /**
     * Legacy option, always is `true`.
     * @var bool
     */
    public $specified;

    /**
     * The value of the attribute.
     * @var string
     */
    public $value;

    /**
     * Checks if attribute is a defined ID
     * @link https://www.php.net/manual/en/dom-attr.isid.php
     */
    public function isId(): bool {}

    /**
     * Changes the qualified name or namespace of an attribute
     * @param ?string $namespaceURI The new namespace URI of the attribute.
     * @param string $qualifiedName The new qualified name of the attribute.
     * @link https://www.php.net/manual/en/dom-attr.rename.php
     */
    public function rename(?string $namespaceURI, string $qualifiedName): void {}
}

/**
 * The `DOMCdataSection` class inherits from `DOMText` for textual representation of
 * CData constructs.
 * @link https://www.php.net/manual/en/class.dom-cdatasection.php
 */
class CDATASection extends \Dom\Text {}

/**
 * Represents nodes with character data. No nodes directly correspond to this class,
 * but other nodes do inherit from it.
 * @link https://www.php.net/manual/en/class.dom-characterdata.php
 */
class CharacterData extends \Dom\Node
{
    /**
     * The contents of the node.
     * @var string
     */
    public $data;

    /**
     * The length of the contents.
     * @var int
     */
    public $length;

    /**
     * The next sibling element or `null`.
     * @var ?Dom\Element
     */
    public $nextElementSibling;

    /**
     * The previous sibling element or `null`.
     * @var ?Dom\Element
     */
    public $previousElementSibling;

    /**
     * Adds nodes after the character data
     * @link https://www.php.net/manual/en/dom-characterdata.after.php
     */
    public function after(Dom\Node|string ...$nodes): void {}

    /**
     * Append the string to the end of the character data of the node
     * @link https://www.php.net/manual/en/dom-characterdata.appenddata.php
     */
    public function appendData(string $data): void {}

    /**
     * Adds nodes before the character data
     * @link https://www.php.net/manual/en/dom-characterdata.before.php
     */
    public function before(Dom\Node|string ...$nodes): void {}

    /**
     * Remove a range of characters from the character data
     * @link https://www.php.net/manual/en/dom-characterdata.deletedata.php
     */
    public function deleteData(int $offset, int $count): void {}

    /**
     * Insert a string at the specified UTF-8 codepoint offset
     * @link https://www.php.net/manual/en/dom-characterdata.insertdata.php
     */
    public function insertData(int $offset, string $data): void {}

    /**
     * Removes the character data node
     * @link https://www.php.net/manual/en/dom-characterdata.remove.php
     */
    public function remove(): void {}

    /**
     * Replace a substring within the character data
     * @link https://www.php.net/manual/en/dom-characterdata.replacedata.php
     */
    public function replaceData(int $offset, int $count, string $data): void {}

    /**
     * Replaces the character data with new nodes
     * @link https://www.php.net/manual/en/dom-characterdata.replacewith.php
     */
    public function replaceWith(Dom\Node|string ...$nodes): void {}

    /**
     * Extracts a range of data from the character data then all UTF-8 codepoints to the
     * end of the data are returned.
     * @link https://www.php.net/manual/en/dom-characterdata.substringdata.php
     */
    public function substringData(int $offset, int $count): string {}
}

/**
 * Represents child node in the document tree. Its interface includes `after`,
 * `before`, `remove` and `replaceWith`.
 * @link https://www.php.net/manual/en/class.dom-childnode.php
 */
interface ChildNode
{
    /**
     * Adds nodes after the node
     * @link https://www.php.net/manual/en/dom-childnode.after.php
     */
    public function after(Dom\Node|string ...$nodes): void;

    /**
     * Adds nodes before the node
     * @link https://www.php.net/manual/en/dom-childnode.before.php
     */
    public function before(Dom\Node|string ...$nodes): void;

    /**
     * Removes the node
     * @link https://www.php.net/manual/en/dom-childnode.remove.php
     */
    public function remove(): void;

    /**
     * Replaces the node with new nodes
     * @link https://www.php.net/manual/en/dom-childnode.replacewith.php
     */
    public function replaceWith(Dom\Node|string ...$nodes): void;
}

/**
 * Represents comment nodes, characters delimited by `<!--` and `-->`.
 * @link https://www.php.net/manual/en/class.dom-comment.php
 */
class Comment extends \Dom\CharacterData {}

/**
 * Alias of \DOMException. Catch it around operations on a Dom\Document.
 */
class DOMException extends \DOMException {}

/**
 * Represents an entire HTML or XML document; serves as the root of the document
 * tree.
 * @link https://www.php.net/manual/en/class.dom-document.php
 */
class Document extends \Dom\Node
{
    /**
     * Equivalent to `documentURI`.
     * @var string
     */
    public $URL;

    /**
     * The first child of the `html` element that is either a `body` tag or a
     * `frameset` tag. These need to be in the HTML namespace. If no element
     * matches, this evaluates to `null`.
     * @var ?Dom\HTMLElement
     */
    public $body;

    /**
     * The encoding of the document used for serialization. Upon parsing a
     * document, this is set to the input encoding of that document.
     * @var string
     */
    public $characterSet;

    /**
     * Legacy alias for `characterSet`.
     * @var string
     */
    public $charset;

    /**
     * The number of child elements.
     * @var int
     */
    public $childElementCount;

    /**
     * Live collection of direct element children. Text and comment nodes are excluded.
     * @var Dom\HTMLCollection
     */
    public $children;

    /**
     * The Document Type Declaration associated with this document.
     * @var ?Dom\DocumentType
     */
    public $doctype;

    /**
     * The `Dom\Element` that is the document element. This evaluates to `null` for
     * document without elements.
     * @var ?Dom\Element
     */
    public $documentElement;

    /**
     * The location of the document or `null` if undefined.
     * @var string
     */
    public $documentURI;

    /**
     * First child element or `null`.
     * @var ?Dom\Element
     */
    public $firstElementChild;

    /**
     * The first `head` element that is a child of the `html` element. These need
     * to be in the HTML namespace. If no element matches, this evaluates to
     * `null`.
     * @var ?Dom\HTMLElement
     */
    public $head;

    /**
     * The `DOMImplementation` object that handles this document.
     * @var Dom\Implementation
     */
    public $implementation;

    /**
     * Legacy alias for `characterSet`.
     * @var string
     */
    public $inputEncoding;

    /**
     * Last child element or `null`.
     * @var ?Dom\Element
     */
    public $lastElementChild;

    /**
     * The title of the document as set by the `title` element for HTML or the SVG
     * `title` element for SVG. If there is no title, this evaluates to the empty
     * string.
     * @var string
     */
    public $title;

    /**
     * Transfer a node from another document
     */
    public function adoptNode(Dom\Node $node): Dom\Node {}

    /**
     * Appends nodes after the last child node
     */
    public function append(Dom\Node|string ...$nodes): void {}

    /**
     * Create new attribute
     */
    public function createAttribute(string $localName): Dom\Attr {}

    /**
     * Create new attribute node with an associated namespace
     */
    public function createAttributeNS(?string $namespace, string $qualifiedName): Dom\Attr {}

    /**
     * Create new cdata node
     */
    public function createCDATASection(string $data): Dom\CDATASection {}

    /**
     * Create new comment node
     */
    public function createComment(string $data): Dom\Comment {}

    /**
     * Create new document fragment
     */
    public function createDocumentFragment(): Dom\DocumentFragment {}

    /**
     * Create new element node
     */
    public function createElement(string $localName): Dom\Element {}

    /**
     * Create new element node with an associated namespace
     */
    public function createElementNS(?string $namespace, string $qualifiedName): Dom\Element {}

    /**
     * Creates new PI node
     */
    public function createProcessingInstruction(string $target, string $data): Dom\ProcessingInstruction {}

    /**
     * Create new text node
     */
    public function createTextNode(string $data): Dom\Text {}

    /**
     * Searches for an element with a certain id
     */
    public function getElementById(string $elementId): ?Dom\Element {}

    /**
     * Returns a collection of descendant elements that have the given classes collection
     * is empty if no element matches, or if `classNames` contains no class name, for
     * example when it is an empty string or only whitespace.
     */
    public function getElementsByClassName(string $classNames): Dom\HTMLCollection {}

    /**
     * Searches for all elements with given local tag name
     */
    public function getElementsByTagName(string $qualifiedName): Dom\HTMLCollection {}

    /**
     * Searches for all elements with given tag name in specified namespace
     */
    public function getElementsByTagNameNS(?string $namespace, string $localName): Dom\HTMLCollection {}

    /**
     * DOM import legacy node information for `Dom\Document`. Read it from the node when
     * inspecting document structure.
     */
    public function importLegacyNode(DOMNode $node, bool $deep = false): Dom\Node {}

    /**
     * Import node into current document
     */
    public function importNode(?Dom\Node $node, bool $deep = false): Dom\Node {}

    /**
     * Prepends nodes before the first child node
     */
    public function prepend(Dom\Node|string ...$nodes): void {}

    /**
     * Returns the first element that matches the CSS selectors if no element matches.
     */
    public function querySelector(string $selectors): ?Dom\Element {}

    /**
     * Returns a collection of elements that match the CSS selectors specified in
     * `selectors`.
     */
    public function querySelectorAll(string $selectors): Dom\NodeList {}

    /**
     * Register extended class used to create base node type
     */
    public function registerNodeClass(string $baseClass, ?string $extendedClass): void {}

    /**
     * Performs relaxNG validation on the document
     */
    public function relaxNgValidate(string $filename): bool {}

    /**
     * Performs relaxNG validation on the document
     */
    public function relaxNgValidateSource(string $source): bool {}

    /**
     * Replace children in document
     */
    public function replaceChildren(Dom\Node|string ...$nodes): void {}

    /**
     * Validates a document based on a schema. Only XML Schema 1.0 is supported.
     */
    public function schemaValidate(string $filename, int $flags = 0): bool {}

    /**
     * Validates a document based on a schema
     */
    public function schemaValidateSource(string $source, int $flags = 0): bool {}
}

/**
 * Represents document fragment in the document tree. Returned by
 * `Dom.Document.createDocumentFragment()`.
 * @link https://www.php.net/manual/en/class.dom-documentfragment.php
 */
class DocumentFragment extends \Dom\Node
{
    /**
     * The number of child elements.
     * @var int
     */
    public $childElementCount;

    /**
     * Live collection of direct element children. Text and comment nodes are excluded.
     * @var Dom\HTMLCollection
     */
    public $children;

    /**
     * First child element or `null`.
     * @var ?Dom\Element
     */
    public $firstElementChild;

    /**
     * Last child element or `null`.
     * @var ?Dom\Element
     */
    public $lastElementChild;

    /**
     * Appends nodes after the last child node
     */
    public function append(Dom\Node|string ...$nodes): void {}

    /**
     * Append raw XML data
     */
    public function appendXml(string $data): bool {}

    /**
     * Prepends nodes before the first child node
     */
    public function prepend(Dom\Node|string ...$nodes): void {}

    /**
     * Returns the first element that matches the CSS selectors if no element matches.
     */
    public function querySelector(string $selectors): ?Dom\Element {}

    /**
     * Returns a collection of elements that match the CSS selectors specified in
     * `selectors`.
     */
    public function querySelectorAll(string $selectors): Dom\NodeList {}

    /**
     * Replace children in fragment
     */
    public function replaceChildren(Dom\Node|string ...$nodes): void {}
}

/**
 * Each `DOMDocument` has a `doctype` attribute whose value is either `null` or a
 * `DOMDocumentType` object.
 * @link https://www.php.net/manual/en/class.dom-documenttype.php
 */
class DocumentType extends \Dom\Node
{
    /**
     * A `Dom\DtdNamedNodeMap` containing the general entities, both external and
     * internal, declared in the DTD.
     * @var Dom\DtdNamedNodeMap
     */
    public $entities;

    /**
     * The internal subset as a string, or `null` if there is none. This does not contain
     * the delimiting square brackets.
     * @var ?string
     */
    public $internalSubset;

    /**
     * The name of DTD; i.e., the name immediately following the `DOCTYPE` keyword.
     * @var string
     */
    public $name;

    /**
     * A `Dom\DtdNamedNodeMap` containing the notations declared in the DTD.
     * @var Dom\DtdNamedNodeMap
     */
    public $notations;

    /**
     * The public identifier of the external subset.
     * @var string
     */
    public $publicId;

    /**
     * The system identifier of the external subset. This may be an absolute URI or not.
     * @var string
     */
    public $systemId;

    /**
     * Adds nodes after the element
     */
    public function after(Dom\Node|string ...$nodes): void {}

    /**
     * Adds nodes before the element
     */
    public function before(Dom\Node|string ...$nodes): void {}

    /**
     * Removes the element
     */
    public function remove(): void {}

    /**
     * Replaces the element with new nodes
     */
    public function replaceWith(Dom\Node|string ...$nodes): void {}
}

/**
 * Represents dtd named node map in the document tree. Its interface includes
 * `length`, `count`, `getIterator` and `getNamedItem`.
 * @link https://www.php.net/manual/en/class.dom-dtdnamednodemap.php
 */
class DtdNamedNodeMap
{
    /**
     * The total number of entities and notation nodes.
     * @var int
     */
    public $length;

    /**
     * Number of nodes currently in the collection. It can change as the document is
     * edited.
     */
    public function count(): int {}

    /**
     * Iterate through the dates in this period.
     */
    public function getIterator(): Iterator {}

    /**
     * Look up a node by its name, returning null when there is no entry.
     */
    public function getNamedItem(string $qualifiedName): Dom\Entity|Dom\Notation|null {}

    /**
     * Match a node using its namespace URI and local name rather than the document’s
     * chosen prefix.
     */
    public function getNamedItemNS(?string $namespace, string $localName): Dom\Entity|Dom\Notation|null {}

    /**
     * Find a node by its zero-based position. Returns null when the position is outside
     * the collection.
     */
    public function item(int $index): Dom\Entity|Dom\Notation|null {}
}

/**
 * Represents element in the document tree. Returned by
 * `Dom.Document.createElement()` and `Dom.Document.createElementNS()`.
 * @link https://www.php.net/manual/en/class.dom-element.php
 */
class Element extends \Dom\Node
{
    /**
     * Returns an instance of `Dom\NamedNodeMap` that represents the attributes of
     * this element.
     * @var Dom\NamedNodeMap
     */
    public $attributes;

    /**
     * The number of child elements.
     * @var int
     */
    public $childElementCount;

    /**
     * Live collection of direct element children. Text and comment nodes are excluded.
     * @var Dom\HTMLCollection
     */
    public $children;

    /**
     * Returns an instance of `Dom\TokenList` to easily manage the classes on this
     * element.
     * @var Dom\TokenList
     */
    public $classList;

    /**
     * A string representing the classes of the element separated by spaces.
     * @var string
     */
    public $className;

    /**
     * First child element or `null`.
     * @var ?Dom\Element
     */
    public $firstElementChild;

    /**
     * Reflects the element ID through the `"id"` attribute.
     * @var string
     */
    public $id;

    /**
     * The inner HTML (or XML for XML documents) of the element.
     * @var string
     */
    public $innerHTML;

    /**
     * Last child element or `null`.
     * @var ?Dom\Element
     */
    public $lastElementChild;

    /**
     * The local name of the element.
     * @var string
     */
    public $localName;

    /**
     * The namespace URI of the element.
     * @var ?string
     */
    public $namespaceURI;

    /**
     * The next sibling element or `null`.
     * @var ?Dom\Element
     */
    public $nextElementSibling;

    /**
     * The outer HTML (or XML for XML documents) of the element, including the
     * element itself. Available as of PHP 8.5.0.
     * @var string
     */
    public $outerHTML;

    /**
     * The namespace prefix of the element.
     * @var ?string
     */
    public $prefix;

    /**
     * The previous sibling element or `null`.
     * @var ?Dom\Element
     */
    public $previousElementSibling;

    /**
     * The node value with entity substitution enabled.
     * @var string
     */
    public $substitutedNodeValue;

    /**
     * The HTML-uppercased qualified name of the element.
     * @var string
     */
    public $tagName;

    /**
     * Adds nodes after the element
     */
    public function after(Dom\Node|string ...$nodes): void {}

    /**
     * Appends nodes after the last child node
     */
    public function append(Dom\Node|string ...$nodes): void {}

    /**
     * Adds nodes before the element
     */
    public function before(Dom\Node|string ...$nodes): void {}

    /**
     * Return the element itself or the nearest ancestor matching the CSS selector, or
     * null if none matches.
     */
    public function closest(string $selectors): ?Dom\Element {}

    /**
     * Returns value of attribute `qualifiedName` is found.
     */
    public function getAttribute(string $qualifiedName): ?string {}

    /**
     * Returns value of attribute `localName` and `namespace` is found.
     */
    public function getAttributeNS(?string $namespace, string $localName): ?string {}

    /**
     * Get attribute names
     */
    public function getAttributeNames(): array {}

    /**
     * Returns attribute node `xmlns:*` attributes) an instance of `DOMNameSpaceNode` is
     * returned instead of a `DOMAttr`.
     */
    public function getAttributeNode(string $qualifiedName): ?Dom\Attr {}

    /**
     * Returns attribute node `xmlns:*` attributes) an instance of `DOMNameSpaceNode` is
     * returned instead of a `DOMAttr` object.
     */
    public function getAttributeNodeNS(?string $namespace, string $localName): ?Dom\Attr {}

    /**
     * Collect namespace information for descendants of this element.
     */
    public function getDescendantNamespaces(): array {}

    /**
     * Returns a collection of descendant elements that have the given classes
     * @param string $classNames One or more class names separated by ASCII whitespace. An element
     *     only matches if it has every one of these classes, in any order.
     * @return Dom\HTMLCollection Returns a `Dom\HTMLCollection` of the matching elements. The
     *     collection is empty if no element matches, or if `classNames` contains no class name, for
     *     example when it is an empty string or only whitespace.
     * @link https://www.php.net/manual/en/dom-element.getelementsbyclassname.php
     */
    public function getElementsByClassName(string $classNames): Dom\HTMLCollection {}

    /**
     * Gets elements by tagname matched elements.
     */
    public function getElementsByTagName(string $qualifiedName): Dom\HTMLCollection {}

    /**
     * Get elements by namespaceURI and localName matched elements in the order in which
     * they are encountered in a preorder traversal of this element tree.
     */
    public function getElementsByTagNameNS(?string $namespace, string $localName): Dom\HTMLCollection {}

    /**
     * Return the namespace bindings visible at this element, including inherited
     * declarations.
     */
    public function getInScopeNamespaces(): array {}

    /**
     * Checks to see if attribute exists
     */
    public function hasAttribute(string $qualifiedName): bool {}

    /**
     * Checks to see if attribute exists
     */
    public function hasAttributeNS(?string $namespace, string $localName): bool {}

    /**
     * Checks if node has attributes
     */
    public function hasAttributes(): bool {}

    /**
     * Insert adjacent element
     */
    public function insertAdjacentElement(Dom\AdjacentPosition $where, Dom\Element $element): ?Dom\Element {}

    /**
     * Parses a string as HTML or XML and inserts the result at a given position
     * @param Dom\AdjacentPosition $where A Dom\AdjacentPosition case that specifies where the nodes
     *     are inserted relative to this element.
     * @param string $string The HTML or XML markup to parse. In an XML document it must be a
     *     well-formed XML fragment.
     * @link https://www.php.net/manual/en/dom-element.insertadjacenthtml.php
     */
    public function insertAdjacentHTML(Dom\AdjacentPosition $where, string $string): void {}

    /**
     * Insert adjacent text
     */
    public function insertAdjacentText(Dom\AdjacentPosition $where, string $data): void {}

    /**
     * Test whether the current element matches the supplied CSS selector.
     */
    public function matches(string $selectors): bool {}

    /**
     * Prepends nodes before the first child node
     */
    public function prepend(Dom\Node|string ...$nodes): void {}

    /**
     * Returns the first element that matches the CSS selectors if no element matches.
     */
    public function querySelector(string $selectors): ?Dom\Element {}

    /**
     * Returns a collection of elements that match the CSS selectors specified in
     * `selectors`.
     */
    public function querySelectorAll(string $selectors): Dom\NodeList {}

    /**
     * Removes the element
     */
    public function remove(): void {}

    /**
     * Remove the attribute with the given qualified name. An absent attribute leaves the element unchanged.
     */
    public function removeAttribute(string $qualifiedName): void {}

    /**
     * Remove the attribute identified by its namespace URI and local name. Omit the prefix from `$localName`.
     */
    public function removeAttributeNS(?string $namespace, string $localName): void {}

    /**
     * Detach the supplied attribute from this element and return it. The attribute must belong to this element.
     */
    public function removeAttributeNode(Dom\Attr $attr): Dom\Attr {}

    /**
     * Change the namespace and qualified name of this node. Invalid prefix and namespace
     * combinations raise a DOM exception.
     */
    public function rename(?string $namespaceURI, string $qualifiedName): void {}

    /**
     * Replace children in element
     */
    public function replaceChildren(Dom\Node|string ...$nodes): void {}

    /**
     * Replaces the element with new nodes
     */
    public function replaceWith(Dom\Node|string ...$nodes): void {}

    /**
     * Adds new or modifies existing attribute
     */
    public function setAttribute(string $qualifiedName, string $value): void {}

    /**
     * Set an attribute using a namespace URI and qualified name. Include the prefix in `$qualifiedName` when needed.
     */
    public function setAttributeNS(?string $namespace, string $qualifiedName, string $value): void {}

    /**
     * Adds new attribute node to element attribute. If a `DOM_WRONG_DOCUMENT_ERR` error
     * is raised, and `strictErrorChecking` is `false`, `false` is returned.
     */
    public function setAttributeNode(Dom\Attr $attr): ?Dom\Attr {}

    /**
     * Adds new attribute node to element attribute. If a `DOM_WRONG_DOCUMENT_ERR` error
     * is raised, and `strictErrorChecking` is `false`, `false` is returned.
     */
    public function setAttributeNodeNS(Dom\Attr $attr): ?Dom\Attr {}

    /**
     * Declares the attribute specified by name to be of type ID
     */
    public function setIdAttribute(string $qualifiedName, bool $isId): void {}

    /**
     * Declares the attribute specified by local name and namespace URI to be of type ID
     */
    public function setIdAttributeNS(?string $namespace, string $qualifiedName, bool $isId): void {}

    /**
     * Declares the attribute specified by node to be of type ID
     */
    public function setIdAttributeNode(Dom\Attr $attr, bool $isId): void {}

    /**
     * Toggle attribute otherwise.
     */
    public function toggleAttribute(string $qualifiedName, ?bool $force = NULL): bool {}
}

/**
 * This interface represents a known entity, either parsed or unparsed, in an XML
 * document.
 * @link https://www.php.net/manual/en/class.dom-entity.php
 */
class Entity extends \Dom\Node
{
    /**
     * For unparsed entities, the name of the notation for the entity. For parsed
     * entities, this is `null`.
     * @var ?string
     */
    public $notationName;

    /**
     * The public identifier associated with the entity if specified, and `null`
     * otherwise.
     * @var ?string
     */
    public $publicId;

    /**
     * The system identifier associated with the entity if specified, and `null`
     * otherwise. This may be an absolute URI or not.
     * @var ?string
     */
    public $systemId;
}

/**
 * Represents entity reference in the document tree. Returned by
 * `Dom.XMLDocument.createEntityReference()`.
 * @link https://www.php.net/manual/en/class.dom-entityreference.php
 */
class EntityReference extends \Dom\Node {}

/**
 * If any node is inserted somewhere it doesn't belong
 * @var int
 */
const HIERARCHY_REQUEST_ERR = UNKNOWN;

/**
 * Represents HTML collection in the document tree. Returned by
 * `Dom.Document.getElementsByClassName()` and `Dom.Document.getElementsByTagName()`.
 * @link https://www.php.net/manual/en/class.dom-htmlcollection.php
 */
class HTMLCollection
{
    /**
     * The number of elements.
     * @var int
     */
    public $length;

    /**
     * Number of nodes currently in the collection. It can change as the document is
     * edited.
     */
    public function count(): int {}

    /**
     * Iterate through the dates in this period.
     */
    public function getIterator(): Iterator {}

    /**
     * Find a node by its zero-based position. Returns null when the position is outside
     * the collection.
     */
    public function item(int $index): ?Dom\Element {}

    /**
     * Look up an element by ID or name. Returns null when the collection has no match.
     */
    public function namedItem(string $key): ?Dom\Element {}
}

/**
 * Represents an entire HTML or XML document; serves as the root of the document
 * tree.
 * @link https://www.php.net/manual/en/class.dom-htmldocument.php
 */
class HTMLDocument extends \Dom\Document
{
    /**
     * Creates an empty HTML document
     * @param string $encoding The character encoding of the document, used for serialization when
     *     calling the save methods.
     * @return Dom\HTMLDocument An empty HTML document.
     * @link https://www.php.net/manual/en/dom-htmldocument.createempty.php
     */
    public static function createEmpty(string $encoding = 'UTF-8'): Dom\HTMLDocument {}

    /**
     * Parses an HTML document from a file
     * @param string $path The path to the file to parse.
     * @return Dom\HTMLDocument The parsed document as an `Dom\HTMLDocument` instance.
     * @link https://www.php.net/manual/en/dom-htmldocument.createfromfile.php
     */
    public static function createFromFile(string $path, int $options = 0, ?string $overrideEncoding = NULL): Dom\HTMLDocument {}

    /**
     * Parses an HTML document from a string
     * @param string $source The string containing the HTML to parse.
     * @return Dom\HTMLDocument The parsed document as an `Dom\HTMLDocument` instance.
     * @link https://www.php.net/manual/en/dom-htmldocument.createfromstring.php
     */
    public static function createFromString(string $source, int $options = 0, ?string $overrideEncoding = NULL): Dom\HTMLDocument {}

    /**
     * Serializes the document as an HTML string
     * @param ?Dom\Node $node The node to serialize. If not provided, the entire document is
     *     serialized.
     * @return string The serialized HTML document string in the current document encoding.
     * @link https://www.php.net/manual/en/dom-htmldocument.savehtml.php
     */
    public function saveHtml(?Dom\Node $node = NULL): string {}

    /**
     * Serializes the document as an HTML file
     * @param string $filename The path to the file to save to.
     * @return int|false The number of bytes written on success, or `false` on failure.
     * @link https://www.php.net/manual/en/dom-htmldocument.savehtmlfile.php
     */
    public function saveHtmlFile(string $filename): int|false {}

    /**
     * Serializes the document as an XML string
     * @param ?Dom\Node $node The node to serialize. If not provided, the entire document is
     *     serialized.
     * @return string|false The serialized XML document string in the current document encoding, or
     *     `false` on failure.
     * @link https://www.php.net/manual/en/dom-htmldocument.savexml.php
     */
    public function saveXml(?Dom\Node $node = NULL, int $options = 0): string|false {}

    /**
     * Serializes the document as an XML file
     * @param string $filename The path to the file to save to.
     * @return int|false The number of bytes written on success, or `false` on failure.
     * @link https://www.php.net/manual/en/dom-htmldocument.savexmlfile.php
     */
    public function saveXmlFile(string $filename, int $options = 0): int|false {}
}

/**
 * Represents HTML element in the document tree. Use the owning document to create or
 * retrieve this node.
 * @link https://www.php.net/manual/en/class.dom-htmlelement.php
 */
class HTMLElement extends \Dom\Element {}

/**
 * This disables setting the namespace of elements during parsing when using
 * `Dom\HTMLDocument`. This exists for backwards compatibility with `DOMDocument`.
 * @var int
 */
const HTML_NO_DEFAULT_NS = UNKNOWN;

/**
 * If index or size is negative, or greater than the allowed value.
 * @var int
 */
const INDEX_SIZE_ERR = UNKNOWN;

/**
 * If an attempt is made to add an attribute that is already in use elsewhere.
 * @var int
 */
const INUSE_ATTRIBUTE_ERR = UNKNOWN;

/**
 * If an invalid or illegal character is specified, such as in a name.
 * @var int
 */
const INVALID_CHARACTER_ERR = UNKNOWN;

/**
 * Raised if there already exists an attribute in the element with the same qualified
 * name.
 * @var int
 */
const INVALID_MODIFICATION_ERR = UNKNOWN;

/**
 * If an attempt is made to use an object that is not, or is no longer, usable.
 * @var int
 */
const INVALID_STATE_ERR = UNKNOWN;

/**
 * Represents implementation in the document tree. Its interface includes
 * `createDocument`, `createDocumentType` and `createHTMLDocument`.
 * @link https://www.php.net/manual/en/class.dom-implementation.php
 */
class Implementation
{
    /**
     * Creates a DOMDocument object of the specified type with its document element are
     * null, the returned `DOMDocument` is empty with no document element.
     */
    public function createDocument(?string $namespace, string $qualifiedName, ?Dom\DocumentType $doctype = NULL): Dom\XMLDocument {}

    /**
     * Creates an empty DOMDocumentType object error.
     */
    public function createDocumentType(string $qualifiedName, string $publicId, string $systemId): Dom\DocumentType {}

    /**
     * Construct an HTML document with the standard element structure and an optional
     * title.
     */
    public function createHTMLDocument(?string $title = NULL): Dom\HTMLDocument {}
}

/**
 * Raised if there is an error with the namespace, as determined by `qualifiedName`.
 * @var int
 */
const NAMESPACE_ERR = UNKNOWN;

/**
 * If an attempt is made to reference a node in a context where it does not exist.
 * @var int
 */
const NOT_FOUND_ERR = UNKNOWN;

/**
 * If the implementation does not support the requested type of object or operation.
 * @var int
 */
const NOT_SUPPORTED_ERR = UNKNOWN;

/**
 * If data is specified for a node which does not support data.
 * @var int
 */
const NO_DATA_ALLOWED_ERR = UNKNOWN;

/**
 * If an attempt is made to modify an object where modifications are not allowed.
 * @var int
 */
const NO_MODIFICATION_ALLOWED_ERR = UNKNOWN;

/**
 * Represents named node map in the document tree. Its interface includes `length`,
 * `count`, `getIterator` and `getNamedItem`.
 * @link https://www.php.net/manual/en/class.dom-namednodemap.php
 */
class NamedNodeMap
{
    /**
     * The number of attributes.
     * @var int
     */
    public $length;

    /**
     * Get number of nodes in the map
     */
    public function count(): int {}

    /**
     * Iterate through the dates in this period.
     */
    public function getIterator(): Iterator {}

    /**
     * Retrieves a node specified by name found.
     */
    public function getNamedItem(string $qualifiedName): ?Dom\Attr {}

    /**
     * Retrieves a node specified by local name and namespace URI `null` if no node is
     * found.
     */
    public function getNamedItemNS(?string $namespace, string $localName): ?Dom\Attr {}

    /**
     * Retrieves a node specified by index valid index (greater than or equal to the
     * number of nodes in this map).
     */
    public function item(int $index): ?Dom\Attr {}
}

/**
 * Represents namespace info in the document tree. Its interface includes `element`,
 * `namespaceURI` and `prefix`.
 * @link https://www.php.net/manual/en/class.dom-namespaceinfo.php
 */
class NamespaceInfo
{
    /**
     * The element that this namespace information is about.
     * @var Dom\Element
     */
    public $element;

    /**
     * The namespace URI of the attribute.
     * @var ?string
     */
    public $namespaceURI;

    /**
     * The namespace prefix of the attribute.
     * @var ?string
     */
    public $prefix;
}

/**
 * Represents node in the document tree. Pass to `Dom.CharacterData.after()` and
 * `Dom.CharacterData.before()`.
 * @link https://www.php.net/manual/en/class.dom-node.php
 */
class Node
{
    /**
     * The absolute base URI of this node or `null` if the implementation wasn't able to
     * obtain an absolute URI.
     * @var string
     */
    public $baseURI;

    /**
     * A `Dom\NodeList` that contains all children of this node. If there are no
     * children, this is an empty `Dom\NodeList`.
     * @var Dom\NodeList
     */
    public $childNodes;

    /**
     * The first child of this node. If there is no such node, this returns `null`.
     * @var ?Dom\Node
     */
    public $firstChild;

    /**
     * Whether the node is connected to a document
     * @var bool
     */
    public $isConnected;

    /**
     * The last child of this node. If there is no such node, this returns `null`.
     * @var ?Dom\Node
     */
    public $lastChild;

    /**
     * The node immediately following this node. If there is no such node, this returns
     * `null`.
     * @var ?Dom\Node
     */
    public $nextSibling;

    /**
     * Returns the most accurate name for the current node type.
     * @var string
     */
    public $nodeName;

    /**
     * Gets the type of the node. One of the predefined `XML_*_NODE` constants
     * @var int
     */
    public $nodeType;

    /**
     * The value of this node, depending on its type.
     * @var ?string
     */
    public $nodeValue;

    /**
     * The `Dom\Document` object associated with this node, or `null` if this node
     * is a document.
     * @var ?Dom\Document
     */
    public $ownerDocument;

    /**
     * The parent element of this element. If there is no such element, this returns
     * `null`.
     * @var ?Dom\Element
     */
    public $parentElement;

    /**
     * The parent of this node. If there is no such node, this returns `null`.
     * @var ?Dom\Node
     */
    public $parentNode;

    /**
     * The node immediately preceding this node. If there is no such node, this returns
     * `null`.
     * @var ?Dom\Node
     */
    public $previousSibling;

    /**
     * The text content of this node and its descendants.
     * @var ?string
     */
    public $textContent;

    /**
     * Canonicalize nodes to a string
     */
    public function C14N(bool $exclusive = false, bool $withComments = false, ?array $xpath = NULL, ?array $nsPrefixes = NULL): string|false {}

    /**
     * Canonicalize nodes to a file
     */
    public function C14NFile(string $uri, bool $exclusive = false, bool $withComments = false, ?array $xpath = NULL, ?array $nsPrefixes = NULL): int|false {}

    /**
     * Set when the other node is a descendant of the reference node.
     * @var int
     */
    public const DOCUMENT_POSITION_CONTAINED_BY = UNKNOWN;

    /**
     * Set when the other node is an ancestor of the reference node.
     * @var int
     */
    public const DOCUMENT_POSITION_CONTAINS = UNKNOWN;

    /**
     * Set when the other node and reference node are not in the same tree.
     * @var int
     */
    public const DOCUMENT_POSITION_DISCONNECTED = UNKNOWN;

    /**
     * Set when the other node follows the reference node.
     * @var int
     */
    public const DOCUMENT_POSITION_FOLLOWING = UNKNOWN;

    /**
     * Set when the result depends on implementation-specific behaviour and may not be
     * portable. This may happen with disconnected nodes or with attribute nodes.
     * @var int
     */
    public const DOCUMENT_POSITION_IMPLEMENTATION_SPECIFIC = UNKNOWN;

    /**
     * Set when the other node precedes the reference node.
     * @var int
     */
    public const DOCUMENT_POSITION_PRECEDING = UNKNOWN;

    /**
     * Forbids serialization unless serialization methods are implemented in a subclass
     */
    public function __sleep(): array {}

    /**
     * Restore internal state after deserialization.
     */
    public function __wakeup(): void {}

    /**
     * Adds new child at the end of the children
     */
    public function appendChild(Dom\Node $node): Dom\Node {}

    /**
     * Copy the node without inserting it in the document. Set `$deep` to include descendants.
     */
    public function cloneNode(bool $deep = false): Dom\Node {}

    /**
     * Compares the position of two nodes
     */
    public function compareDocumentPosition(Dom\Node $other): int {}

    /**
     * Checks if node contains other node
     */
    public function contains(?Dom\Node $other): bool {}

    /**
     * Get line number for a node created manually, the return value will be `0`.
     */
    public function getLineNo(): int {}

    /**
     * Get an XPath for a node
     */
    public function getNodePath(): string {}

    /**
     * Follow parent links to the top of this tree. A detached subtree can have a root other than the document.
     */
    public function getRootNode(array $options = []): Dom\Node {}

    /**
     * Checks if node has children
     */
    public function hasChildNodes(): bool {}

    /**
     * Adds a new child before a reference node
     */
    public function insertBefore(Dom\Node $node, ?Dom\Node $child): Dom\Node {}

    /**
     * Checks if the specified namespaceURI is the default namespace or not
     */
    public function isDefaultNamespace(?string $namespace): bool {}

    /**
     * Checks that both nodes are equal
     */
    public function isEqualNode(?Dom\Node $otherNode): bool {}

    /**
     * Indicates if two nodes are the same node
     */
    public function isSameNode(?Dom\Node $otherNode): bool {}

    /**
     * Gets the namespace URI of the node based on the prefix
     */
    public function lookupNamespaceURI(?string $prefix): ?string {}

    /**
     * Gets the namespace prefix of the node based on the namespace URI
     */
    public function lookupPrefix(?string $namespace): ?string {}

    /**
     * Normalizes the node
     */
    public function normalize(): void {}

    /**
     * Removes child from list of children error.
     */
    public function removeChild(Dom\Node $child): Dom\Node {}

    /**
     * Replace a direct child and return the displaced node. Inserting an existing node moves it from its former parent.
     */
    public function replaceChild(Dom\Node $node, Dom\Node $child): Dom\Node {}
}

/**
 * Represents node list in the document tree. Returned by
 * `Dom.Document.querySelectorAll()` and `Dom.DocumentFragment.querySelectorAll()`.
 * @link https://www.php.net/manual/en/class.dom-nodelist.php
 */
class NodeList
{
    /**
     * The number of nodes in the list. The range of valid child node indices is 0 to
     * `length - 1` inclusive.
     * @var int
     */
    public $length;

    /**
     * Get number of nodes in the list
     */
    public function count(): int {}

    /**
     * Iterate through the dates in this period.
     */
    public function getIterator(): Iterator {}

    /**
     * Retrieves a node specified by index a valid index.
     */
    public function item(int $index): ?Dom\Node {}
}

/**
 * Represents notation in the document tree. Its interface includes `publicId` and
 * `systemId`.
 * @link https://www.php.net/manual/en/class.dom-notation.php
 */
class Notation extends \Dom\Node
{
    /**
     * The public identifier associated with the notation.
     * @var string
     */
    public $publicId;

    /**
     * The system identifier associated with the notation.
     * @var string
     */
    public $systemId;
}

/**
 * Represents parent node in the document tree. Its interface includes `append`,
 * `prepend`, `querySelector` and `querySelectorAll`.
 * @link https://www.php.net/manual/en/class.dom-parentnode.php
 */
interface ParentNode
{
    /**
     * Appends nodes after the last child node
     * @link https://www.php.net/manual/en/dom-parentnode.append.php
     */
    public function append(Dom\Node|string ...$nodes): void;

    /**
     * Prepends nodes before the first child node
     * @link https://www.php.net/manual/en/dom-parentnode.prepend.php
     */
    public function prepend(Dom\Node|string ...$nodes): void;

    /**
     * Returns the first element that matches the CSS selectors
     * @param string $selectors A string containing one or more CSS selectors.
     * @return ?Dom\Element Returns the first `Dom\Element` that matches `selectors`. Returns `null`
     *     if no element matches.
     * @link https://www.php.net/manual/en/dom-parentnode.queryselector.php
     */
    public function querySelector(string $selectors): ?Dom\Element;

    /**
     * Returns a collection of elements that match the CSS selectors
     * @return Dom\NodeList Returns a static collection of elements that match the CSS selectors
     *     specified in `selectors`.
     * @link https://www.php.net/manual/en/dom-parentnode.queryselectorall.php
     */
    public function querySelectorAll(string $selectors): Dom\NodeList;

    /**
     * Replace children in node
     * @link https://www.php.net/manual/en/dom-parentnode.replacechildren.php
     */
    public function replaceChildren(Dom\Node|string ...$nodes): void;
}

/**
 * Represents processing instruction in the document tree. Returned by
 * `Dom.Document.createProcessingInstruction()`.
 * @link https://www.php.net/manual/en/class.dom-processinginstruction.php
 */
class ProcessingInstruction extends \Dom\CharacterData
{
    /**
     * A string representing to what application the data is intended for.
     * @var string
     */
    public $target;
}

/**
 * If the specified range of text does not fit into a `string`.
 * @var int
 */
const STRING_SIZE_ERR = UNKNOWN;

/**
 * If an invalid or illegal string is specified.
 * @var int
 */
const SYNTAX_ERR = UNKNOWN;

/**
 * The `DOMText` class inherits from `DOMCharacterData` and represents the textual
 * content of a `DOMElement` or `DOMAttr`.
 * @link https://www.php.net/manual/en/class.dom-text.php
 */
class Text extends \Dom\CharacterData
{
    /**
     * Holds all the text of logically-adjacent (not separated by Element, Comment or
     * Processing Instruction) Text nodes.
     * @var string
     */
    public $wholeText;

    /**
     * Breaks this node into two nodes at the specified offset `offset`.
     * @link https://www.php.net/manual/en/dom-text.splittext.php
     */
    public function splitText(int $offset): Dom\Text {}
}

/**
 * Represents token list in the document tree. Its interface includes `length`,
 * `value`, `add` and `contains`.
 * @link https://www.php.net/manual/en/class.dom-tokenlist.php
 */
class TokenList
{
    /**
     * The number of tokens.
     * @var int
     */
    public $length;

    /**
     * The value of the attribute linked to this object.
     * @var string
     */
    public $value;

    /**
     * Adds the given tokens to the list
     * @param string $tokens The tokens to add.
     * @link https://www.php.net/manual/en/dom-tokenlist.add.php
     */
    public function add(string ...$tokens): void {}

    /**
     * Returns whether the list contains a given token
     * @param string $token The token.
     * @return bool Returns `true` if the list contains `token`, `false` otherwise.
     * @link https://www.php.net/manual/en/dom-tokenlist.contains.php
     */
    public function contains(string $token): bool {}

    /**
     * Returns the number of tokens in the list
     * @return int The number of tokens in the list.
     * @link https://www.php.net/manual/en/dom-tokenlist.count.php
     */
    public function count(): int {}

    /**
     * Returns an iterator over the token list
     * @return Iterator An iterator over the token list.
     * @link https://www.php.net/manual/en/dom-tokenlist.getiterator.php
     */
    public function getIterator(): Iterator {}

    /**
     * Returns a token from the list
     * @param int $index The token index.
     * @return ?string Returns the token at `index` or `null` when the index is out of bounds.
     * @link https://www.php.net/manual/en/dom-tokenlist.item.php
     */
    public function item(int $index): ?string {}

    /**
     * Removes the given tokens from the list
     * @param string $tokens The tokens to remove.
     * @link https://www.php.net/manual/en/dom-tokenlist.remove.php
     */
    public function remove(string ...$tokens): void {}

    /**
     * Replaces a token in the list with another one
     * @param string $token The token to replace.
     * @param string $newToken The new token.
     * @return bool Returns `true` if `token` was in the list, `false` otherwise.
     * @link https://www.php.net/manual/en/dom-tokenlist.replace.php
     */
    public function replace(string $token, string $newToken): bool {}

    /**
     * Returns whether the given token is supported
     * @param string $token The token.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/dom-tokenlist.supports.php
     */
    public function supports(string $token): bool {}

    /**
     * Toggles the presence of a token in the list
     * @param string $token The token to toggle.
     * @param ?bool $force If `force` is provided, setting it to `true` will add the token, and
     *     setting it to `false` will remove the token.
     * @return bool Returns `true` if the token is in the list after the call, `false` otherwise.
     * @link https://www.php.net/manual/en/dom-tokenlist.toggle.php
     */
    public function toggle(string $token, ?bool $force = NULL): bool {}
}

/**
 * If a call to a method such as insertBefore or removeChild would make the Node
 * invalid with respect to "partial validity", this exception would be raised and the
 * operation would not be done.
 * @var int
 */
const VALIDATION_ERR = UNKNOWN;

/**
 * If a node is used in a different document than the one that created it.
 * @var int
 */
const WRONG_DOCUMENT_ERR = UNKNOWN;

/**
 * Represents an entire HTML or XML document; serves as the root of the document
 * tree.
 * @link https://www.php.net/manual/en/class.dom-xmldocument.php
 */
class XMLDocument extends \Dom\Document
{
    /**
     * Nicely formats output with indentation and extra space.
     * @var bool
     */
    public $formatOutput;

    /**
     * An attribute specifying, as part of the XML declaration, the encoding of this
     * document. This is `null` when unspecified or when it is not known, such as when
     * the Document was created in memory.
     * @var string
     */
    public $xmlEncoding;

    /**
     * An attribute specifying, as part of the XML declaration, whether this document is
     * standalone. This is `false` when unspecified. A standalone document is one where
     * there are no external markup declarations. An example of such a markup declaration
     * is when the DTD declares an attribute with a default value.
     * @var bool
     */
    public $xmlStandalone;

    /**
     * An attribute specifying, as part of the XML declaration, the version number of
     * this document. If there is no declaration and if this document supports the "XML"
     * feature, the value is "1.0".
     * @var string
     */
    public $xmlVersion;

    /**
     * Construct a blank XML document. Add a root element before serializing it.
     */
    public static function createEmpty(string $version = '1.0', string $encoding = 'UTF-8'): Dom\XMLDocument {}

    /**
     * Create new entity reference node
     */
    public function createEntityReference(string $name): Dom\EntityReference {}

    /**
     * Read and parse an XML document at the supplied path. Use `createFromString()` for
     * in-memory XML.
     */
    public static function createFromFile(string $path, int $options = 0, ?string $overrideEncoding = NULL): Dom\XMLDocument {}

    /**
     * Parse the supplied XML source into a new document. Use `createFromFile()` for a
     * path.
     */
    public static function createFromString(string $source, int $options = 0, ?string $overrideEncoding = NULL): Dom\XMLDocument {}

    /**
     * Dumps the internal XML tree back into a string
     */
    public function saveXml(?Dom\Node $node = NULL, int $options = 0): string|false {}

    /**
     * Serialize this XML document to a file. Check the result before treating the write
     * as successful.
     */
    public function saveXmlFile(string $filename, int $options = 0): int|false {}

    /**
     * Validates the document based on its DTD this method will return `false`.
     */
    public function validate(): bool {}

    /**
     * Substitutes XIncludes in a DOMDocument Object failed, or `false` if there were no
     * substitutions.
     */
    public function xinclude(int $options = 0): int {}
}

/**
 * Represents x path in the document tree. Its interface includes `document`,
 * `registerNodeNamespaces`, `__construct` and `evaluate`.
 * @link https://www.php.net/manual/en/class.dom-xpath.php
 */
class XPath
{
    /**
     * The document that is linked to this object.
     * @var Dom\Document
     */
    public $document;

    /**
     * When set to `true`, namespaces in the node are registered.
     * @var bool
     */
    public $registerNodeNamespaces;

    /**
     * Creates a new `DOMXPath` object
     */
    public function __construct(Dom\Document $document, bool $registerNodeNS = true) {}

    /**
     * Evaluates the given XPath expression and returns a typed result if possible
     * matching the given XPath `expression`.
     */
    public function evaluate(string $expression, ?Dom\Node $contextNode = NULL, bool $registerNodeNS = true): Dom\NodeList|string|float|bool|null {}

    /**
     * Evaluates the given XPath expression `expression`. Any expression which does not
     * return nodes will return an empty `DOMNodeList`.
     */
    public function query(string $expression, ?Dom\Node $contextNode = NULL, bool $registerNodeNS = true): Dom\NodeList {}

    /**
     * Quotes a string for use in an XPath expression
     */
    public static function quote(string $str): string {}

    /**
     * Registers the namespace with the `DOMXPath` object
     */
    public function registerNamespace(string $prefix, string $namespace): bool {}

    /**
     * Register a PHP function as namespaced XPath function
     */
    public function registerPhpFunctionNS(string $namespaceURI, string $name, callable $callable): void {}

    /**
     * Register PHP functions as XPath functions
     */
    public function registerPhpFunctions(array|string|null $restrict = NULL): void {}
}

/**
 * Gets a `Dom\Attr` or `Dom\Element` object from a `SimpleXMLElement` object
 * @return Dom\Attr|Dom\Element The `Dom\Attr` or `Dom\Element`.
 * @link https://www.php.net/manual/en/function.dom-ns-import-simplexml.php
 */
function import_simplexml(object $node): Dom\Attr|Dom\Element {}
}
