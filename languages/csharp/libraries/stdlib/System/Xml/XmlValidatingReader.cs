using System.Xml;

/// <summary>Represents a reader that provides document type definition (DTD), XML-Data Reduced (XDR) schema, and XML Schema definition language (XSD) validation. This class is obsolete. We recommend that you use the `System.Xml.XmlReaderSettings` class and the `erload:System.Xml.XmlReader.Create` method to create a validating XML reader.</summary>
public class XmlValidatingReader : XmlReader {

  /// <summary>Gets the number of attributes on the current node.</summary>
  /// <returns>The number of attributes on the current node. This number includes default attributes.</returns>
  public int AttributeCount { get; }

  /// <summary>Gets the base URI of the current node.</summary>
  /// <returns>The base URI of the current node.</returns>
  public string BaseURI { get; }

  /// <summary>Gets a value indicating whether the `System.Xml.XmlValidatingReader` implements the binary content read methods.</summary>
  /// <returns>`true` if the binary content read methods are implemented; otherwise `false`. The `System.Xml.XmlValidatingReader` class returns `true`.</returns>
  public bool CanReadBinaryContent { get; }

  /// <summary>Gets a value indicating whether this reader can parse and resolve entities.</summary>
  /// <returns>`true` if the reader can parse and resolve entities; otherwise, `false`. `XmlValidatingReader` always returns `true`.</returns>
  public bool CanResolveEntity { get; }

  /// <summary>Gets the depth of the current node in the XML document.</summary>
  /// <returns>The depth of the current node in the XML document.</returns>
  public int Depth { get; }

  /// <summary>Gets the encoding attribute for the document.</summary>
  /// <returns>The encoding value. If no encoding attribute exists, and there is not byte-order mark, this defaults to UTF-8.</returns>
  public Encoding Encoding { get; }

  /// <summary>Gets or sets a value that specifies how the reader handles entities.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Invalid value was specified.</exception>
  /// <returns>One of the `System.Xml.EntityHandling` values. If no `EntityHandling` is specified, it defaults to EntityHandling.ExpandEntities.</returns>
  public EntityHandling EntityHandling { get; set; }

  /// <summary>Gets a value indicating whether the reader is positioned at the end of the stream.</summary>
  /// <returns>`true` if the reader is positioned at the end of the stream; otherwise, `false`.</returns>
  public bool EOF { get; }

  /// <summary>Gets a value indicating whether the current node can have a `System.Xml.XmlValidatingReader.Value` other than String.Empty.</summary>
  /// <returns>`true` if the node on which the reader is currently positioned can have a `Value`; otherwise, `false`.</returns>
  public bool HasValue { get; }

  /// <summary>Gets a value indicating whether the current node is an attribute that was generated from the default value defined in the document type definition (DTD) or schema.</summary>
  /// <returns>`true` if the current node is an attribute whose value was generated from the default value defined in the DTD or schema; `false` if the attribute value was explicitly set.</returns>
  public bool IsDefault { get; }

  /// <summary>Gets a value indicating whether the current node is an empty element (for example, `&lt;MyElement/&gt;`).</summary>
  /// <returns>`true` if the current node is an element (`System.Xml.XmlValidatingReader.NodeType` equals `XmlNodeType.Element`) that ends with `/&gt;`; otherwise, `false`.</returns>
  public bool IsEmptyElement { get; }

  /// <summary>Gets the current line number.</summary>
  /// <returns>The current line number. The starting value for this property is 1.</returns>
  public int LineNumber { get; }

  /// <summary>Gets the current line position.</summary>
  /// <returns>The current line position. The starting value for this property is 1.</returns>
  public int LinePosition { get; }

  /// <summary>Gets the local name of the current node.</summary>
  /// <returns>The name of the current node with the prefix removed. For example, `LocalName` is `book` for the element `&lt;bk:book&gt;`. For node types that do not have a name (like `Text`, `Comment`, and so on), this property returns String.Empty.</returns>
  public string LocalName { get; }

  /// <summary>Gets the qualified name of the current node.</summary>
  /// <returns>The qualified name of the current node. For example, `Name` is `bk:book` for the element `&lt;bk:book&gt;`. The name returned is dependent on the `System.Xml.XmlValidatingReader.NodeType` of the node. The following node types return the listed values. All other node types return an empty string. ``` Node Type`` Name`````Attribute``` The name of the attribute.`````DocumentType``` The document type name.`````Element``` The tag name.`````EntityReference``` The name of the entity referenced.`````ProcessingInstruction``` The target of the processing instruction.`````XmlDeclaration``` The literal string `xml`.```</returns>
  public string Name { get; }

  /// <summary>Gets or sets a value indicating whether to do namespace support.</summary>
  /// <returns>`true` to do namespace support; otherwise, `false`. The default is `true`.</returns>
  public bool Namespaces { get; set; }

  /// <summary>Gets the namespace Uniform Resource Identifier (URI) (as defined in the World Wide Web Consortium (W3C) Namespace specification) of the node on which the reader is positioned.</summary>
  /// <returns>The namespace URI of the current node; otherwise an empty string.</returns>
  public string NamespaceURI { get; }

  /// <summary>Gets the `System.Xml.XmlNameTable` associated with this implementation.</summary>
  /// <returns>`XmlNameTable` that enables you to get the atomized version of a string within the node.</returns>
  public XmlNameTable NameTable { get; }

  /// <summary>Gets the type of the current node.</summary>
  /// <returns>One of the `System.Xml.XmlNodeType` values representing the type of the current node.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets the namespace prefix associated with the current node.</summary>
  /// <returns>The namespace prefix associated with the current node.</returns>
  public string Prefix { get; }

  /// <summary>Gets the quotation mark character used to enclose the value of an attribute node.</summary>
  /// <returns>The quotation mark character (" or ') used to enclose the value of an attribute node.</returns>
  public char QuoteChar { get; }

  /// <summary>Gets the `System.Xml.XmlReader` used to construct this `XmlValidatingReader`.</summary>
  /// <returns>The `XmlReader` specified in the constructor.</returns>
  public XmlReader Reader { get; }

  /// <summary>Gets the state of the reader.</summary>
  /// <returns>One of the `System.Xml.ReadState` values.</returns>
  public ReadState ReadState { get; }

  /// <summary>Gets a `System.Xml.Schema.XmlSchemaCollection` to use for validation.</summary>
  /// <returns>The `XmlSchemaCollection` to use for validation.</returns>
  public XmlSchemaCollection Schemas { get; }

  /// <summary>Gets a schema type object.</summary>
  /// <returns>`System.Xml.Schema.XmlSchemaDatatype`, `System.Xml.Schema.XmlSchemaSimpleType`, or `System.Xml.Schema.XmlSchemaComplexType` depending whether the node value is a built in XML Schema definition language (XSD) type or a user defined simpleType or complexType; `null` if the current node has no schema type.</returns>
  public object SchemaType { get; }

  /// <summary>Gets or sets a value indicating the type of validation to perform.</summary>
  /// <exception cref="T:System.InvalidOperationException">Setting the property after a Read has been called.</exception>
  /// <returns>One of the `System.Xml.ValidationType` values. If this property is not set, it defaults to ValidationType.Auto.</returns>
  public ValidationType ValidationType { get; set; }

  /// <summary>Gets the text value of the current node.</summary>
  /// <returns>The value returned depends on the `System.Xml.XmlValidatingReader.NodeType` of the node. The following table lists node types that have a value to return. All other node types return String.Empty. ``` Node Type`` Value`````Attribute``` The value of the attribute.`````CDATA``` The content of the CDATA section.`````Comment``` The content of the comment.`````DocumentType``` The internal subset.`````ProcessingInstruction``` The entire content, excluding the target.`````SignificantWhitespace``` The white space between markup in a mixed content model.`````Text``` The content of the text node.`````Whitespace``` The white space between markup.`````XmlDeclaration``` The content of the declaration.```</returns>
  public string Value { get; }

  /// <summary>Gets the current `xml:lang` scope.</summary>
  /// <returns>The current `xml:lang` scope.</returns>
  public string XmlLang { get; }

  /// <summary>Sets the `System.Xml.XmlResolver` used for resolving external document type definition (DTD) and schema location references. The `XmlResolver` is also used to handle any import or include elements found in XML Schema definition language (XSD) schemas.</summary>
  /// <returns>The `XmlResolver` to use. If set to `null`, external resources are not resolved. In version 1.1 of the .NET Framework, the caller must be fully trusted to specify an `XmlResolver`.</returns>
  public XmlResolver XmlResolver { set; }

  /// <summary>Gets the current `xml:space` scope.</summary>
  /// <returns>One of the `System.Xml.XmlSpace` values. If no `xml:space` scope exists, this property defaults to `XmlSpace.None`.</returns>
  public XmlSpace XmlSpace { get; }

  /// <summary>Sets an event handler for receiving information about document type definition (DTD), XML-Data Reduced (XDR) schema, and XML Schema definition language (XSD) schema validation errors.</summary>
  public event ValidationEventHandler ValidationEventHandler;

  /// <summary>Initializes a new instance of the `XmlValidatingReader` class with the specified values.</summary>
  /// <param name="xmlFragment">The stream containing the XML fragment to parse.</param>
  /// <param name="fragType">The `System.Xml.XmlNodeType` of the XML fragment. This determines what the fragment can contain (see table below).</param>
  /// <param name="context">The `System.Xml.XmlParserContext` in which the XML fragment is to be parsed. This includes the `System.Xml.XmlNameTable` to use, encoding, namespace scope, current `xml:lang`, and `xml:space` scope.</param>
  /// <exception cref="T:System.Xml.XmlException">`fragType` is not one of the node types listed in the table below.</exception>
  public XmlValidatingReader(Stream xmlFragment, XmlNodeType fragType, XmlParserContext context);

  /// <summary>Initializes a new instance of the `XmlValidatingReader` class with the specified values.</summary>
  /// <param name="xmlFragment">The string containing the XML fragment to parse.</param>
  /// <param name="fragType">The `System.Xml.XmlNodeType` of the XML fragment. This also determines what the fragment string can contain (see table below).</param>
  /// <param name="context">The `System.Xml.XmlParserContext` in which the XML fragment is to be parsed. This includes the `System.Xml.NameTable` to use, encoding, namespace scope, current xml:lang, and xml:space scope.</param>
  /// <exception cref="T:System.Xml.XmlException">`fragType` is not one of the node types listed in the table below.</exception>
  public XmlValidatingReader(string xmlFragment, XmlNodeType fragType, XmlParserContext context);

  /// <summary>Initializes a new instance of the `XmlValidatingReader` class that validates the content returned from the given `System.Xml.XmlReader`.</summary>
  /// <param name="reader">The `XmlReader` to read from while validating. The current implementation supports only `System.Xml.XmlTextReader`.</param>
  /// <exception cref="T:System.ArgumentException">The reader specified is not an `XmlTextReader`.</exception>
  public XmlValidatingReader(XmlReader reader);

  /// <summary>Changes the `System.Xml.XmlReader.ReadState` to Closed.</summary>
  public void Close();

  /// <summary>Gets the value of the attribute with the specified index.</summary>
  /// <param name="i">The index of the attribute. The index is zero-based. (The first attribute has index 0.)</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `i` parameter is less than 0 or greater than or equal to `System.Xml.XmlValidatingReader.AttributeCount`.</exception>
  /// <returns>The value of the specified attribute.</returns>
  public string GetAttribute(int i);

  /// <summary>Gets the value of the attribute with the specified name.</summary>
  /// <param name="name">The qualified name of the attribute.</param>
  /// <returns>The value of the specified attribute. If the attribute is not found, `null` is returned.</returns>
  public string GetAttribute(string name);

  /// <summary>Gets the value of the attribute with the specified local name and namespace Uniform Resource Identifier (URI).</summary>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="namespaceURI">The namespace URI of the attribute.</param>
  /// <returns>The value of the specified attribute. If the attribute is not found, `null` is returned. This method does not move the reader.</returns>
  public string GetAttribute(string localName, string namespaceURI);

  /// <summary>Gets a value indicating whether the class can return line information.</summary>
  /// <returns>`true` if the class can return line information; otherwise, `false`.</returns>
  public bool HasLineInfo();

  /// <summary>Resolves a namespace prefix in the current element's scope.</summary>
  /// <param name="prefix">The prefix whose namespace Uniform Resource Identifier (URI) you want to resolve. To match the default namespace, pass an empty string.</param>
  /// <returns>The namespace URI to which the prefix maps or `null` if no matching prefix is found.</returns>
  public string LookupNamespace(string prefix);

  /// <summary>Moves to the attribute with the specified index.</summary>
  /// <param name="i">The index of the attribute.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `i` parameter is less than 0 or greater than or equal to `System.Xml.XmlReader.AttributeCount`.</exception>
  public void MoveToAttribute(int i);

  /// <summary>Moves to the attribute with the specified name.</summary>
  /// <param name="name">The qualified name of the attribute.</param>
  /// <returns>`true` if the attribute is found; otherwise, `false`. If `false`, the position of the reader does not change.</returns>
  public bool MoveToAttribute(string name);

  /// <summary>Moves to the attribute with the specified local name and namespace Uniform Resource Identifier (URI).</summary>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="namespaceURI">The namespace URI of the attribute.</param>
  /// <returns>`true` if the attribute is found; otherwise, `false`. If `false`, the position of the reader does not change.</returns>
  public bool MoveToAttribute(string localName, string namespaceURI);

  /// <summary>Moves to the element that contains the current attribute node.</summary>
  /// <returns>`true` if the reader is positioned on an attribute (the reader moves to the element that owns the attribute); `false` if the reader is not positioned on an attribute (the position of the reader does not change).</returns>
  public bool MoveToElement();

  /// <summary>Moves to the first attribute.</summary>
  /// <returns>`true` if an attribute exists (the reader moves to the first attribute); otherwise, `false` (the position of the reader does not change).</returns>
  public bool MoveToFirstAttribute();

  /// <summary>Moves to the next attribute.</summary>
  /// <returns>`true` if there is a next attribute; `false` if there are no more attributes.</returns>
  public bool MoveToNextAttribute();

  /// <summary>Reads the next node from the stream.</summary>
  /// <returns>`true` if the next node was read successfully; `false` if there are no more nodes to read.</returns>
  public bool Read();

  /// <summary>Parses the attribute value into one or more `Text`, `EntityReference`, or `EndEntity` nodes.</summary>
  /// <returns>`true` if there are nodes to return. `false` if the reader is not positioned on an attribute node when the initial call is made or if all the attribute values have been read. An empty attribute, such as, `misc=""`, returns `true` with a single node with a value of String.Empty.</returns>
  public bool ReadAttributeValue();

  /// <summary>Reads the content and returns the Base64 decoded binary bytes.</summary>
  /// <param name="buffer">The buffer into which to copy the resulting text. This value cannot be `null`.</param>
  /// <param name="index">The offset into the buffer where to start copying the result.</param>
  /// <param name="count">The maximum number of bytes to copy into the buffer. The actual number of bytes copied is returned from this method.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` value is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Xml.XmlValidatingReader.ReadContentAsBase64(System.Byte[],System.Int32,System.Int32)` is not supported on the current node.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index into the buffer or index + count is larger than the allocated buffer size.</exception>
  /// <returns>The number of bytes written to the buffer.</returns>
  public int ReadContentAsBase64(byte[] buffer, int index, int count);

  /// <summary>Reads the content and returns the BinHex decoded binary bytes.</summary>
  /// <param name="buffer">The buffer into which to copy the resulting text. This value cannot be `null`.</param>
  /// <param name="index">The offset into the buffer where to start copying the result.</param>
  /// <param name="count">The maximum number of bytes to copy into the buffer. The actual number of bytes copied is returned from this method.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` value is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Xml.XmlValidatingReader.ReadContentAsBinHex(System.Byte[],System.Int32,System.Int32)` is not supported on the current node.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index into the buffer or index + count is larger than the allocated buffer size.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XmlValidatingReader` implementation does not support this method.</exception>
  /// <returns>The number of bytes written to the buffer.</returns>
  public int ReadContentAsBinHex(byte[] buffer, int index, int count);

  /// <summary>Reads the element and decodes the Base64 content.</summary>
  /// <param name="buffer">The buffer into which to copy the resulting text. This value cannot be `null`.</param>
  /// <param name="index">The offset into the buffer where to start copying the result.</param>
  /// <param name="count">The maximum number of bytes to copy into the buffer. The actual number of bytes copied is returned from this method.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` value is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current node is not an element node.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index into the buffer or index + count is larger than the allocated buffer size.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XmlValidatingReader` implementation does not support this method.</exception>
  /// <exception cref="T:System.Xml.XmlException">The element contains mixed-content.</exception>
  /// <exception cref="T:System.FormatException">The content cannot be converted to the requested type.</exception>
  /// <returns>The number of bytes written to the buffer.</returns>
  public int ReadElementContentAsBase64(byte[] buffer, int index, int count);

  /// <summary>Reads the element and decodes the BinHex content.</summary>
  /// <param name="buffer">The buffer into which to copy the resulting text. This value cannot be `null`.</param>
  /// <param name="index">The offset into the buffer where to start copying the result.</param>
  /// <param name="count">The maximum number of bytes to copy into the buffer. The actual number of bytes copied is returned from this method.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` value is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current node is not an element node.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index into the buffer or index + count is larger than the allocated buffer size.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XmlValidatingReader` implementation does not support this method.</exception>
  /// <exception cref="T:System.Xml.XmlException">The element contains mixed-content.</exception>
  /// <exception cref="T:System.FormatException">The content cannot be converted to the requested type.</exception>
  /// <returns>The number of bytes written to the buffer.</returns>
  public int ReadElementContentAsBinHex(byte[] buffer, int index, int count);

  /// <summary>Reads the contents of an element or text node as a string.</summary>
  /// <returns>The contents of the element or text node. This can be an empty string if the reader is positioned on something other than an element or text node, or if there is no more text content to return in the current context.</returns>
  public string ReadString();

  /// <summary>Gets the common language runtime type for the specified XML Schema definition language (XSD) type.</summary>
  /// <returns>The common language runtime type for the specified XML Schema type.</returns>
  public object ReadTypedValue();

  /// <summary>Resolves the entity reference for `EntityReference` nodes.</summary>
  /// <exception cref="T:System.InvalidOperationException">The reader is not positioned on an `EntityReference` node.</exception>
  public void ResolveEntity();
}
