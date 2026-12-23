<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * Represents an element in an XML document.
 * @link https://www.php.net/manual/en/class.simplexmlelement.php
 */
class SimpleXMLElement
{
    /**
     * Creates a new SimpleXMLElement object
     * @param string $data A well-formed XML string or the path or URL to an XML document if
     *     `dataIsURL` is `true`.
     * @param int $options Optionally used to specify additional Libxml parameters, which affect
     *     reading of XML documents. Options which affect the output of XML documents (e.g.
     *     `LIBXML_NOEMPTYTAG`) are silently ignored.
     * @param bool $dataIsURL By default, `dataIsURL` is `false`. Use `true` to specify that `data` is
     *     a path or URL to an XML document instead of `string` data.
     * @param string $namespaceOrPrefix Namespace prefix or URI.
     * @param bool $isPrefix `true` if `namespaceOrPrefix` is a prefix, `false` if it's a URI;
     *     defaults to `false`.
     * @link https://www.php.net/manual/en/simplexmlelement.construct.php
     */
    public function __construct(string $data, int $options = 0, bool $dataIsURL = false, string $namespaceOrPrefix = '', bool $isPrefix = false) {}

    /**
     * Return the information displayed by `var_dump()`.
     */
    public function __debugInfo(): ?array {}

    /**
     * Returns the string content
     * @return string Returns the string content on success or an empty string on failure.
     * @link https://www.php.net/manual/en/simplexmlelement.tostring.php
     */
    public function __toString(): string {}

    /**
     * Adds an attribute to the SimpleXML element
     * @param string $qualifiedName The name of the attribute to add.
     * @param string $value The value of the attribute.
     * @param ?string $namespace If specified, the namespace to which the attribute belongs.
     * @link https://www.php.net/manual/en/simplexmlelement.addattribute.php
     */
    public function addAttribute(string $qualifiedName, string $value, ?string $namespace = NULL): void {}

    /**
     * Adds a child element to the XML node
     * @param string $qualifiedName The name of the child element to add.
     * @param ?string $value If specified, the value of the child element.
     * @param ?string $namespace If specified, the namespace to which the child element belongs.
     * @return ?SimpleXMLElement The `addChild` method returns a `SimpleXMLElement` object
     *     representing the child added to the XML node on success; `null` on failure.
     * @link https://www.php.net/manual/en/simplexmlelement.addchild.php
     */
    public function addChild(string $qualifiedName, ?string $value = NULL, ?string $namespace = NULL): ?SimpleXMLElement {}

    /**
     * Return a well-formed XML string based on SimpleXML element
     * @param ?string $filename If a `string` value is provided, the function writes the data to the
     *     file rather than returning it.
     * @return string|bool If the `filename` isn't specified, this function returns a `string` on
     *     success and `false` on error. If the parameter is specified, it returns `true` if the file was
     *     written successfully and `false` otherwise.
     * @link https://www.php.net/manual/en/simplexmlelement.asxml.php
     */
    public function asXML(?string $filename = NULL): string|bool {}

    /**
     * Identifies an element's attributes
     * @param ?string $namespaceOrPrefix An optional namespace for the retrieved attributes
     * @param bool $isPrefix Default to `false`
     * @return ?SimpleXMLElement Returns a `SimpleXMLElement` object that can be iterated over to loop
     *     through the attributes on the tag.
     * @link https://www.php.net/manual/en/simplexmlelement.attributes.php
     */
    public function attributes(?string $namespaceOrPrefix = NULL, bool $isPrefix = false): ?SimpleXMLElement {}

    /**
     * Finds children of given node
     * @param ?string $namespaceOrPrefix An XML namespace.
     * @param bool $isPrefix If `isPrefix` is `true`, `namespaceOrPrefix` will be regarded as a
     *     prefix. If `false`, `namespaceOrPrefix` will be regarded as a namespace URL.
     * @return ?SimpleXMLElement Returns a `SimpleXMLElement` element, whether the node has children
     *     or not, unless the node represents an attribute, in which case `null` is returned.
     * @link https://www.php.net/manual/en/simplexmlelement.children.php
     */
    public function children(?string $namespaceOrPrefix = NULL, bool $isPrefix = false): ?SimpleXMLElement {}

    /**
     * Counts the children of an element
     * @return int Returns the number of elements of an element.
     * @link https://www.php.net/manual/en/simplexmlelement.count.php
     */
    public function count(): int {}

    /**
     * Returns the current element
     * @return SimpleXMLElement Returns the current element as a `SimpleXMLElement` object.
     * @link https://www.php.net/manual/en/simplexmlelement.current.php
     */
    public function current(): SimpleXMLElement {}

    /**
     * Returns the sub-elements of the current element
     * @return ?SimpleXMLElement Returns a `SimpleXMLElement` object containing the sub-elements of
     *     the current element.
     * @link https://www.php.net/manual/en/simplexmlelement.getchildren.php
     */
    public function getChildren(): ?SimpleXMLElement {}

    /**
     * Returns namespaces declared in document
     * @param bool $recursive If specified, returns all namespaces declared in parent and child nodes.
     *     Otherwise, returns only namespaces declared in root node.
     * @param bool $fromRoot Allows you to recursively check namespaces under a child node instead of
     *     from the root of the XML doc.
     * @return array|false The `getDocNamespaces` method returns an `array` of namespace names with
     *     their associated URIs.
     * @link https://www.php.net/manual/en/simplexmlelement.getdocnamespaces.php
     */
    public function getDocNamespaces(bool $recursive = false, bool $fromRoot = true): array|false {}

    /**
     * Gets the name of the XML element
     * @return string The `getName` method returns as a `string` the name of the XML tag referenced by
     *     the SimpleXMLElement object.
     * @link https://www.php.net/manual/en/simplexmlelement.getname.php
     */
    public function getName(): string {}

    /**
     * Returns namespaces used in document
     * @param bool $recursive If specified, returns all namespaces used in parent and child nodes.
     *     Otherwise, returns only namespaces used in root node.
     * @return array The `getNamespaces` method returns an `array` of namespace names with their
     *     associated URIs.
     * @link https://www.php.net/manual/en/simplexmlelement.getnamespaces.php
     */
    public function getNamespaces(bool $recursive = false): array {}

    /**
     * Checks whether the current element has sub elements
     * @return bool `true` if the current element has sub-elements, otherwise `false`
     * @link https://www.php.net/manual/en/simplexmlelement.haschildren.php
     */
    public function hasChildren(): bool {}

    /**
     * Return current key
     * @return string Returns the XML tag name of the element referenced by the current
     *     `SimpleXMLElement` object.
     * @link https://www.php.net/manual/en/simplexmlelement.key.php
     */
    public function key(): string {}

    /**
     * Move to next element
     * @link https://www.php.net/manual/en/simplexmlelement.next.php
     */
    public function next(): void {}

    /**
     * Creates a prefix/ns context for the next XPath query
     * @param string $prefix The namespace prefix to use in the XPath query for the namespace given in
     *     `namespace`.
     * @param string $namespace The namespace to use for the XPath query. This must match a namespace
     *     in use by the XML document or the XPath query using `prefix` will not return any results.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/simplexmlelement.registerxpathnamespace.php
     */
    public function registerXPathNamespace(string $prefix, string $namespace): bool {}

    /**
     * Rewind to the first element
     * @link https://www.php.net/manual/en/simplexmlelement.rewind.php
     */
    public function rewind(): void {}

    /**
     * `SimpleXMLElement::asXML`
     * @link https://www.php.net/manual/en/simplexmlelement.savexml.php
     */
    public function saveXML(?string $filename = NULL): string|bool {}

    /**
     * Check whether the current element is valid
     * @return bool Returns `true` if the current element is valid, otherwise `false`
     * @link https://www.php.net/manual/en/simplexmlelement.valid.php
     */
    public function valid(): bool {}

    /**
     * Runs XPath query on XML data
     * @param string $expression An XPath path
     * @return array|false|null Returns an `array` of SimpleXMLElement objects on success; or `null`
     *     or `false` in case of an error.
     * @link https://www.php.net/manual/en/simplexmlelement.xpath.php
     */
    public function xpath(string $expression): array|false|null {}
}

/**
 * The SimpleXMLIterator provides recursive iteration over all nodes of a `SimpleXMLElement`
 *     object.
 * @link https://www.php.net/manual/en/class.simplexmliterator.php
 */
class SimpleXMLIterator extends SimpleXMLElement {}

/**
 * Get a `SimpleXMLElement` object from an XML or HTML node
 * @param object $node A DOM Element node
 * @param ?string $class_name You may use this optional parameter so that `simplexml_import_dom`
 *     will return an object of the specified class. That class must extend the `SimpleXMLElement`
 *     class.
 * @return ?SimpleXMLElement Returns a `SimpleXMLElement` or `null` on failure.
 * @link https://www.php.net/manual/en/function.simplexml-import-dom.php
 */
function simplexml_import_dom(object $node, ?string $class_name = 'SimpleXMLElement'): ?SimpleXMLElement {}

/**
 * Interprets an XML file into an object
 * @param string $filename Path to the XML file
 * @param ?string $class_name You may use this optional parameter so that `simplexml_load_file`
 *     will return an object of the specified class. That class should extend the `SimpleXMLElement`
 *     class.
 * @param string $namespace_or_prefix Namespace prefix or URI.
 * @param bool $is_prefix `true` if `namespace_or_prefix` is a prefix, `false` if it's a URI;
 *     defaults to `false`.
 * @return SimpleXMLElement|false Returns an `object` of class `SimpleXMLElement` with properties
 *     containing the data held within the XML document,Returns false on failure..
 * @link https://www.php.net/manual/en/function.simplexml-load-file.php
 */
function simplexml_load_file(string $filename, ?string $class_name = 'SimpleXMLElement', int $options = 0, string $namespace_or_prefix = '', bool $is_prefix = false): SimpleXMLElement|false {}

/**
 * Interprets a string of XML into an object
 * @param string $data A well-formed XML string
 * @param ?string $class_name You may use this optional parameter so that `simplexml_load_string`
 *     will return an object of the specified class. That class should extend the `SimpleXMLElement`
 *     class.
 * @param string $namespace_or_prefix Namespace prefix or URI.
 * @param bool $is_prefix `true` if `namespace_or_prefix` is a prefix, `false` if it's a URI;
 *     defaults to `false`.
 * @return SimpleXMLElement|false Returns an `object` of class `SimpleXMLElement` with properties
 *     containing the data held within the xml document,Returns false on failure..
 * @link https://www.php.net/manual/en/function.simplexml-load-string.php
 */
function simplexml_load_string(string $data, ?string $class_name = 'SimpleXMLElement', int $options = 0, string $namespace_or_prefix = '', bool $is_prefix = false): SimpleXMLElement|false {}
