using System.Xml;

/// <summary>Represents a reader that provides fast, non-cached, forward-only access to XML data. We recommend that you use the `System.Xml.XmlReader` class instead.</summary>
public class XmlTextReader : XmlReader {

  /// <summary>Gets the number of attributes on the current node.</summary>
  /// <returns>The number of attributes on the current node.</returns>
  public int AttributeCount { get; }

  /// <summary>Gets the base URI of the current node.</summary>
  /// <returns>The base URI of the current node.</returns>
  public string BaseURI { get; }

  /// <summary>Gets a value indicating whether the `System.Xml.XmlTextReader` implements the binary content read methods.</summary>
  /// <returns>`true` if the binary content read methods are implemented; otherwise `false`. The `System.Xml.XmlTextReader` class always returns `true`.</returns>
  public bool CanReadBinaryContent { get; }

  /// <summary>Gets a value indicating whether the `System.Xml.XmlTextReader` implements the `System.Xml.XmlReader.ReadValueChunk(System.Char[],System.Int32,System.Int32)` method.</summary>
  /// <returns>`true` if the `System.Xml.XmlTextReader` implements the `System.Xml.XmlReader.ReadValueChunk(System.Char[],System.Int32,System.Int32)` method; otherwise `false`. The `System.Xml.XmlTextReader` class always returns `false`.</returns>
  public bool CanReadValueChunk { get; }

  /// <summary>Gets a value indicating whether this reader can parse and resolve entities.</summary>
  /// <returns>`true` if the reader can parse and resolve entities; otherwise, `false`. The `XmlTextReader` class always returns `true`.</returns>
  public bool CanResolveEntity { get; }

  /// <summary>Gets the depth of the current node in the XML document.</summary>
  /// <returns>The depth of the current node in the XML document.</returns>
  public int Depth { get; }

  /// <summary>Gets or sets the `System.Xml.DtdProcessing` enumeration.</summary>
  /// <returns>The `System.Xml.DtdProcessing` enumeration.</returns>
  public DtdProcessing DtdProcessing { get; set; }

  /// <summary>Gets the encoding of the document.</summary>
  /// <returns>The encoding value. If no encoding attribute exists, and there is no byte-order mark, this defaults to UTF-8.</returns>
  public Encoding Encoding { get; }

  /// <summary>Gets or sets a value that specifies how the reader handles entities.</summary>
  /// <returns>One of the `System.Xml.EntityHandling` values. If no `EntityHandling` is specified, it defaults to `EntityHandling.ExpandCharEntities`.</returns>
  public EntityHandling EntityHandling { get; set; }

  /// <summary>Gets a value indicating whether the reader is positioned at the end of the stream.</summary>
  /// <returns>`true` if the reader is positioned at the end of the stream; otherwise, `false`.</returns>
  public bool EOF { get; }

  /// <summary>Gets a value indicating whether the current node can have a `System.Xml.XmlTextReader.Value` other than `String.Empty`.</summary>
  /// <returns>`true` if the node on which the reader is currently positioned can have a `Value`; otherwise, `false`.</returns>
  public bool HasValue { get; }

  /// <summary>Gets a value indicating whether the current node is an attribute that was generated from the default value defined in the DTD or schema.</summary>
  /// <returns>This property always returns `false`. (`System.Xml.XmlTextReader` does not expand default attributes.)</returns>
  public bool IsDefault { get; }

  /// <summary>Gets a value indicating whether the current node is an empty element (for example, `&lt;MyElement/&gt;`).</summary>
  /// <returns>`true` if the current node is an element (`System.Xml.XmlTextReader.NodeType` equals `XmlNodeType.Element`) that ends with `/&gt;`; otherwise, `false`.</returns>
  public bool IsEmptyElement { get; }

  /// <summary>Gets the current line number.</summary>
  /// <returns>The current line number.</returns>
  public int LineNumber { get; }

  /// <summary>Gets the current line position.</summary>
  /// <returns>The current line position.</returns>
  public int LinePosition { get; }

  /// <summary>Gets the local name of the current node.</summary>
  /// <returns>The name of the current node with the prefix removed. For example, `LocalName` is `book` for the element `&lt;bk:book&gt;`. For node types that do not have a name (like `Text`, `Comment`, and so on), this property returns `String.Empty`.</returns>
  public string LocalName { get; }

  /// <summary>Gets the qualified name of the current node.</summary>
  /// <returns>The qualified name of the current node. For example, `Name` is `bk:book` for the element `&lt;bk:book&gt;`. The name returned is dependent on the `System.Xml.XmlTextReader.NodeType` of the node. The following node types return the listed values. All other node types return an empty string. ``` Node Type`` Name`````Attribute``` The name of the attribute.`````DocumentType``` The document type name.`````Element``` The tag name.`````EntityReference``` The name of the entity referenced.`````ProcessingInstruction``` The target of the processing instruction.`````XmlDeclaration``` The literal string `xml`.```</returns>
  public string Name { get; }

  /// <summary>Gets or sets a value indicating whether to do namespace support.</summary>
  /// <exception cref="T:System.InvalidOperationException">Setting this property after a read operation has occurred (`System.Xml.XmlTextReader.ReadState` is not `ReadState.Initial`).</exception>
  /// <returns>`true` to do namespace support; otherwise, `false`. The default is `true`.</returns>
  public bool Namespaces { get; set; }

  /// <summary>Gets the namespace URI (as defined in the W3C Namespace specification) of the node on which the reader is positioned.</summary>
  /// <returns>The namespace URI of the current node; otherwise an empty string.</returns>
  public string NamespaceURI { get; }

  /// <summary>Gets the `System.Xml.XmlNameTable` associated with this implementation.</summary>
  /// <returns>The `XmlNameTable` enabling you to get the atomized version of a string within the node.</returns>
  public XmlNameTable NameTable { get; }

  /// <summary>Gets the type of the current node.</summary>
  /// <returns>One of the `System.Xml.XmlNodeType` values representing the type of the current node.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets or sets a value indicating whether to normalize white space and attribute values.</summary>
  /// <exception cref="T:System.InvalidOperationException">Setting this property when the reader is closed (`System.Xml.XmlTextReader.ReadState` is `ReadState.Closed`).</exception>
  /// <returns>`true` to normalize; otherwise, `false`. The default is `false`.</returns>
  public bool Normalization { get; set; }

  /// <summary>Gets the namespace prefix associated with the current node.</summary>
  /// <returns>The namespace prefix associated with the current node.</returns>
  public string Prefix { get; }

  /// <summary>Gets or sets a value indicating whether to allow DTD processing. This property is obsolete. Use `System.Xml.XmlTextReader.DtdProcessing` instead.</summary>
  /// <returns>`true` to disallow DTD processing; otherwise `false`. The default is `false`.</returns>
  public bool ProhibitDtd { get; set; }

  /// <summary>Gets the quotation mark character used to enclose the value of an attribute node.</summary>
  /// <returns>The quotation mark character (" or ') used to enclose the value of an attribute node.</returns>
  public char QuoteChar { get; }

  /// <summary>Gets the state of the reader.</summary>
  /// <returns>One of the `System.Xml.ReadState` values.</returns>
  public ReadState ReadState { get; }

  /// <summary>Gets the text value of the current node.</summary>
  /// <returns>The value returned depends on the `System.Xml.XmlTextReader.NodeType` of the node. The following table lists node types that have a value to return. All other node types return `String.Empty`. ``` Node Type`` Value`````Attribute``` The value of the attribute.`````CDATA``` The content of the CDATA section.`````Comment``` The content of the comment.`````DocumentType``` The internal subset.`````ProcessingInstruction``` The entire content, excluding the target.`````SignificantWhitespace``` The white space within an `xml:space`= 'preserve' scope.`````Text``` The content of the text node.`````Whitespace``` The white space between markup.`````XmlDeclaration``` The content of the declaration.```</returns>
  public string Value { get; }

  /// <summary>Gets or sets a value that specifies how white space is handled.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Invalid value specified.</exception>
  /// <exception cref="T:System.InvalidOperationException">Setting this property when the reader is closed (`System.Xml.XmlTextReader.ReadState` is `ReadState.Closed`).</exception>
  /// <returns>One of the `System.Xml.WhitespaceHandling` values. The default is `WhitespaceHandling.All` (returns `Whitespace` and `SignificantWhitespace` nodes).</returns>
  public WhitespaceHandling WhitespaceHandling { get; set; }

  /// <summary>Gets the current `xml:lang` scope.</summary>
  /// <returns>The current `xml:lang` scope.</returns>
  public string XmlLang { get; }

  /// <summary>Sets the `System.Xml.XmlResolver` used for resolving DTD references.</summary>
  /// <returns>The `XmlResolver` to use. If set to `null`, external resources are not resolved. In version 1.1 of the .NET Framework, the caller must be fully trusted in order to specify an `XmlResolver`.</returns>
  public XmlResolver XmlResolver { set; }

  /// <summary>Gets the current `xml:space` scope.</summary>
  /// <returns>One of the `System.Xml.XmlSpace` values. If no `xml:space` scope exists, this property defaults to `XmlSpace.None`.</returns>
  public XmlSpace XmlSpace { get; }

  /// <summary>Initializes a new instance of the `System.Xml.XmlTextReader` class with the specified stream.</summary>
  /// <param name="input">The stream containing the XML data to read.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  public XmlTextReader(Stream input);

  /// <summary>Initializes a new instance of the `System.Xml.XmlTextReader` class with the specified stream and `System.Xml.XmlNameTable`.</summary>
  /// <param name="input">The stream containing the XML data to read.</param>
  /// <param name="nt">The `XmlNameTable` to use.</param>
  /// <exception cref="T:System.NullReferenceException">The `input` or `nt` value is `null`.</exception>
  public XmlTextReader(Stream input, XmlNameTable nt);

  /// <summary>Initializes a new instance of the `System.Xml.XmlTextReader` class with the specified stream, `System.Xml.XmlNodeType`, and `System.Xml.XmlParserContext`.</summary>
  /// <param name="xmlFragment">The stream containing the XML fragment to parse.</param>
  /// <param name="fragType">The `System.Xml.XmlNodeType` of the XML fragment. This also determines what the fragment can contain. (See table below.)</param>
  /// <param name="context">The `System.Xml.XmlParserContext` in which the `xmlFragment` is to be parsed. This includes the `System.Xml.XmlNameTable` to use, encoding, namespace scope, the current `xml:lang`, and the `xml:space` scope.</param>
  /// <exception cref="T:System.Xml.XmlException">`fragType` is not an Element, Attribute, or Document `XmlNodeType`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`xmlFragment` is `null`.</exception>
  public XmlTextReader(Stream xmlFragment, XmlNodeType fragType, XmlParserContext context);

  /// <summary>Initializes a new instance of the `System.Xml.XmlTextReader` class with the specified `System.IO.TextReader`.</summary>
  /// <param name="input">The `TextReader` containing the XML data to read.</param>
  public XmlTextReader(TextReader input);

  /// <summary>Initializes a new instance of the `System.Xml.XmlTextReader` class with the specified `System.IO.TextReader` and `System.Xml.XmlNameTable`.</summary>
  /// <param name="input">The `TextReader` containing the XML data to read.</param>
  /// <param name="nt">The `XmlNameTable` to use.</param>
  /// <exception cref="T:System.NullReferenceException">The `nt` value is `null`.</exception>
  public XmlTextReader(TextReader input, XmlNameTable nt);

  /// <summary>Initializes a new instance of the `System.Xml.XmlTextReader` class with the specified file.</summary>
  /// <param name="url">The URL for the file containing the XML data. The `System.Xml.XmlTextReader.BaseURI` is set to this value.</param>
  /// <exception cref="T:System.IO.FileNotFoundException">The specified file cannot be found.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Part of the filename or directory cannot be found.</exception>
  /// <exception cref="T:System.InvalidOperationException">`url` is an empty string.</exception>
  /// <exception cref="T:System.Net.WebException">The remote filename cannot be resolved. -or- An error occurred while processing the request.</exception>
  /// <exception cref="T:System.UriFormatException">`url` is not a valid URI.</exception>
  public XmlTextReader(string url);

  /// <summary>Initializes a new instance of the `System.Xml.XmlTextReader` class with the specified URL and stream.</summary>
  /// <param name="url">The URL to use for resolving external resources. The `System.Xml.XmlTextReader.BaseURI` is set to this value.</param>
  /// <param name="input">The stream containing the XML data to read.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  public XmlTextReader(string url, Stream input);

  /// <summary>Initializes a new instance of the `System.Xml.XmlTextReader` class with the specified URL, stream and `System.Xml.XmlNameTable`.</summary>
  /// <param name="url">The URL to use for resolving external resources. The `System.Xml.XmlTextReader.BaseURI` is set to this value. If `url` is `null`, `BaseURI` is set to `String.Empty`.</param>
  /// <param name="input">The stream containing the XML data to read.</param>
  /// <param name="nt">The `XmlNameTable` to use.</param>
  /// <exception cref="T:System.NullReferenceException">The `input` or `nt` value is `null`.</exception>
  public XmlTextReader(string url, Stream input, XmlNameTable nt);

  /// <summary>Initializes a new instance of the `System.Xml.XmlTextReader` class with the specified URL and `System.IO.TextReader`.</summary>
  /// <param name="url">The URL to use for resolving external resources. The `System.Xml.XmlTextReader.BaseURI` is set to this value.</param>
  /// <param name="input">The `TextReader` containing the XML data to read.</param>
  public XmlTextReader(string url, TextReader input);

  /// <summary>Initializes a new instance of the `System.Xml.XmlTextReader` class with the specified URL, `System.IO.TextReader` and `System.Xml.XmlNameTable`.</summary>
  /// <param name="url">The URL to use for resolving external resources. The `System.Xml.XmlTextReader.BaseURI` is set to this value. If `url` is `null`, `BaseURI` is set to `String.Empty`.</param>
  /// <param name="input">The `TextReader` containing the XML data to read.</param>
  /// <param name="nt">The `XmlNameTable` to use.</param>
  /// <exception cref="T:System.ArgumentNullException">The `nt` value is `null`.</exception>
  public XmlTextReader(string url, TextReader input, XmlNameTable nt);

  /// <summary>Initializes a new instance of the `System.Xml.XmlTextReader` class with the specified file and `System.Xml.XmlNameTable`.</summary>
  /// <param name="url">The URL for the file containing the XML data to read.</param>
  /// <param name="nt">The `XmlNameTable` to use.</param>
  /// <exception cref="T:System.NullReferenceException">The `nt` value is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The specified file cannot be found.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Part of the filename or directory cannot be found.</exception>
  /// <exception cref="T:System.InvalidOperationException">`url` is an empty string.</exception>
  /// <exception cref="T:System.Net.WebException">The remote filename cannot be resolved. -or- An error occurred while processing the request.</exception>
  /// <exception cref="T:System.UriFormatException">`url` is not a valid URI.</exception>
  public XmlTextReader(string url, XmlNameTable nt);

  /// <summary>Initializes a new instance of the `System.Xml.XmlTextReader` class with the specified string, `System.Xml.XmlNodeType`, and `System.Xml.XmlParserContext`.</summary>
  /// <param name="xmlFragment">The string containing the XML fragment to parse.</param>
  /// <param name="fragType">The `System.Xml.XmlNodeType` of the XML fragment. This also determines what the fragment string can contain. (See table below.)</param>
  /// <param name="context">The `System.Xml.XmlParserContext` in which the `xmlFragment` is to be parsed. This includes the `System.Xml.XmlNameTable` to use, encoding, namespace scope, the current `xml:lang`, and the `xml:space` scope.</param>
  /// <exception cref="T:System.Xml.XmlException">`fragType` is not an `Element`, `Attribute`, or `Document``XmlNodeType`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`xmlFragment` is `null`.</exception>
  public XmlTextReader(string xmlFragment, XmlNodeType fragType, XmlParserContext context);

  /// <summary>Changes the `System.Xml.XmlReader.ReadState` to `Closed`.</summary>
  public void Close();

  /// <summary>Gets the value of the attribute with the specified index.</summary>
  /// <param name="i">The index of the attribute. The index is zero-based. (The first attribute has index 0.)</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `i` parameter is less than 0 or greater than or equal to `System.Xml.XmlTextReader.AttributeCount`.</exception>
  /// <returns>The value of the specified attribute.</returns>
  public string GetAttribute(int i);

  /// <summary>Gets the value of the attribute with the specified name.</summary>
  /// <param name="name">The qualified name of the attribute.</param>
  /// <returns>The value of the specified attribute. If the attribute is not found, `null` is returned.</returns>
  public string GetAttribute(string name);

  /// <summary>Gets the value of the attribute with the specified local name and namespace URI.</summary>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="namespaceURI">The namespace URI of the attribute.</param>
  /// <returns>The value of the specified attribute. If the attribute is not found, `null` is returned. This method does not move the reader.</returns>
  public string GetAttribute(string localName, string namespaceURI);

  /// <summary>Gets a collection that contains all namespaces currently in-scope.</summary>
  /// <param name="scope">An `System.Xml.XmlNamespaceScope` value that specifies the type of namespace nodes to return.</param>
  /// <returns>An `System.Collections.IDictionary` object that contains all the current in-scope namespaces. If the reader is not positioned on an element, an empty dictionary (no namespaces) is returned.</returns>
  public IDictionary<string,string> GetNamespacesInScope(XmlNamespaceScope scope);

  /// <summary>Gets the remainder of the buffered XML.</summary>
  /// <returns>A `System.IO.TextReader` containing the remainder of the buffered XML.</returns>
  public TextReader GetRemainder();

  /// <summary>Gets a value indicating whether the class can return line information.</summary>
  /// <returns>`true` if the class can return line information; otherwise, `false`.</returns>
  public bool HasLineInfo();

  /// <summary>Resolves a namespace prefix in the current element's scope.</summary>
  /// <param name="prefix">The prefix whose namespace URI you want to resolve. To match the default namespace, pass an empty string. This string does not have to be atomized.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.XmlTextReader.Namespaces` property is set to `true` and the `prefix` value is `null`.</exception>
  /// <returns>The namespace URI to which the prefix maps or `null` if no matching prefix is found.</returns>
  public string LookupNamespace(string prefix);

  /// <summary>Moves to the attribute with the specified index.</summary>
  /// <param name="i">The index of the attribute.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `i` parameter is less than 0 or greater than or equal to `System.Xml.XmlReader.AttributeCount`.</exception>
  public void MoveToAttribute(int i);

  /// <summary>Moves to the attribute with the specified name.</summary>
  /// <param name="name">The qualified name of the attribute.</param>
  /// <returns>`true` if the attribute is found; otherwise, `false`. If `false`, the reader's position does not change.</returns>
  public bool MoveToAttribute(string name);

  /// <summary>Moves to the attribute with the specified local name and namespace URI.</summary>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="namespaceURI">The namespace URI of the attribute.</param>
  /// <returns>`true` if the attribute is found; otherwise, `false`. If `false`, the reader's position does not change.</returns>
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
  /// <exception cref="T:System.Xml.XmlException">An error occurred while parsing the XML.</exception>
  /// <returns>`true` if the next node was read successfully; `false` if there are no more nodes to read.</returns>
  public bool Read();

  /// <summary>Parses the attribute value into one or more `Text`, `EntityReference`, or `EndEntity` nodes.</summary>
  /// <returns>`true` if there are nodes to return. `false` if the reader is not positioned on an attribute node when the initial call is made or if all the attribute values have been read. An empty attribute, such as, `misc=""`, returns `true` with a single node with a value of `String.Empty`.</returns>
  public bool ReadAttributeValue();

  /// <summary>Decodes Base64 and returns the decoded binary bytes.</summary>
  /// <param name="array">The array of characters that serves as the buffer to which the text contents are written.</param>
  /// <param name="offset">The zero-based index into the array specifying where the method can begin to write to the buffer.</param>
  /// <param name="len">The number of bytes to write into the buffer.</param>
  /// <exception cref="T:System.Xml.XmlException">The Base64 sequence is not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">The value of `array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` &lt; 0, or `len` &lt; 0, or `len` &gt; `array`.Length- `offset`.</exception>
  /// <returns>The number of bytes written to the buffer.</returns>
  public int ReadBase64(byte[] array, int offset, int len);

  /// <summary>Decodes `BinHex` and returns the decoded binary bytes.</summary>
  /// <param name="array">The byte array that serves as the buffer to which the decoded binary bytes are written.</param>
  /// <param name="offset">The zero-based index into the array specifying where the method can begin to write to the buffer.</param>
  /// <param name="len">The number of bytes to write into the buffer.</param>
  /// <exception cref="T:System.Xml.XmlException">The `BinHex` sequence is not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">The value of `array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` &lt; 0, or `len` &lt; 0, or `len` &gt; `array`.Length- `offset`.</exception>
  /// <returns>The number of bytes written to your buffer.</returns>
  public int ReadBinHex(byte[] array, int offset, int len);

  /// <summary>Reads the text contents of an element into a character buffer. This method is designed to read large streams of embedded text by calling it successively.</summary>
  /// <param name="buffer">The array of characters that serves as the buffer to which the text contents are written.</param>
  /// <param name="index">The position within `buffer` where the method can begin writing text contents.</param>
  /// <param name="count">The number of characters to write into `buffer`.</param>
  /// <exception cref="T:System.ArgumentException">`count` is greater than the space specified in the `buffer` (buffer size - `index`).</exception>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` value is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index``&lt; 0` or `count``&lt; 0`.</exception>
  /// <returns>The number of characters read. This can be `0` if the reader is not positioned on an element or if there is no more text content to return in the current context.</returns>
  public int ReadChars(char[] buffer, int index, int count);

  /// <summary>Reads the content and returns the `Base64` decoded binary bytes.</summary>
  /// <param name="buffer">The buffer into which to copy the resulting text. This value cannot be `null`.</param>
  /// <param name="index">The offset into the buffer where to start copying the result.</param>
  /// <param name="count">The maximum number of bytes to copy into the buffer. The actual number of bytes copied is returned from this method.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` value is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Xml.XmlTextReader.ReadContentAsBase64(System.Byte[],System.Int32,System.Int32)` is not supported in the current node.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index into the buffer or index + count is larger than the allocated buffer size.</exception>
  /// <returns>The number of bytes written to the buffer.</returns>
  public int ReadContentAsBase64(byte[] buffer, int index, int count);

  /// <summary>Reads the content and returns the `BinHex` decoded binary bytes.</summary>
  /// <param name="buffer">The buffer into which to copy the resulting text. This value cannot be `null`.</param>
  /// <param name="index">The offset into the buffer where to start copying the result.</param>
  /// <param name="count">The maximum number of bytes to copy into the buffer. The actual number of bytes copied is returned from this method.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` value is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Xml.XmlTextReader.ReadContentAsBinHex(System.Byte[],System.Int32,System.Int32)` is not supported on the current node.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index into the buffer or index + count is larger than the allocated buffer size.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XmlTextReader` implementation does not support this method.</exception>
  /// <returns>The number of bytes written to the buffer.</returns>
  public int ReadContentAsBinHex(byte[] buffer, int index, int count);

  /// <summary>Reads the element and decodes the Base64 content.</summary>
  /// <param name="buffer">The buffer into which to copy the resulting text. This value cannot be `null`.</param>
  /// <param name="index">The offset into the buffer where to start copying the result.</param>
  /// <param name="count">The maximum number of bytes to copy into the buffer. The actual number of bytes copied is returned from this method.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` value is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current node is not an element node.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index into the buffer or index + count is larger than the allocated buffer size.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XmlTextReader` implementation does not support this method.</exception>
  /// <exception cref="T:System.Xml.XmlException">The element contains mixed-content.</exception>
  /// <exception cref="T:System.FormatException">The content cannot be converted to the requested type.</exception>
  /// <returns>The number of bytes written to the buffer.</returns>
  public int ReadElementContentAsBase64(byte[] buffer, int index, int count);

  /// <summary>Reads the element and decodes the `BinHex` content.</summary>
  /// <param name="buffer">The buffer into which to copy the resulting text. This value cannot be `null`.</param>
  /// <param name="index">The offset into the buffer where to start copying the result.</param>
  /// <param name="count">The maximum number of bytes to copy into the buffer. The actual number of bytes copied is returned from this method.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` value is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current node is not an element node.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index into the buffer or index + count is larger than the allocated buffer size.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XmlReader` implementation does not support this method.</exception>
  /// <exception cref="T:System.Xml.XmlException">The element contains mixed-content.</exception>
  /// <exception cref="T:System.FormatException">The content cannot be converted to the requested type.</exception>
  /// <returns>The number of bytes written to the buffer.</returns>
  public int ReadElementContentAsBinHex(byte[] buffer, int index, int count);

  /// <summary>Reads the contents of an element or a text node as a string.</summary>
  /// <exception cref="T:System.Xml.XmlException">An error occurred while parsing the XML.</exception>
  /// <exception cref="T:System.InvalidOperationException">An invalid operation was attempted.</exception>
  /// <returns>The contents of the element or text node. This can be an empty string if the reader is positioned on something other than an element or text node, or if there is no more text content to return in the current context. `Note:` The text node can be either an element or an attribute text node.</returns>
  public string ReadString();

  /// <summary>Resets the state of the reader to ReadState.Initial.</summary>
  /// <exception cref="T:System.InvalidOperationException">Calling `ResetState` if the reader was constructed using an `System.Xml.XmlParserContext`.</exception>
  /// <exception cref="T:System.Xml.XmlException">Documents in a single stream do not share the same encoding.</exception>
  public void ResetState();

  /// <summary>Resolves the entity reference for `EntityReference` nodes.</summary>
  public void ResolveEntity();

  /// <summary>Skips the children of the current node.</summary>
  public void Skip();
}
