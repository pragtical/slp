using System.Xml;

/// <summary>Represents a reader that provides fast, noncached, forward-only access to XML data.</summary>
public class XmlReader {

  /// <summary>When overridden in a derived class, gets the number of attributes on the current node.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The number of attributes on the current node.</returns>
  public int AttributeCount { get; }

  /// <summary>When overridden in a derived class, gets the base URI of the current node.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The base URI of the current node.</returns>
  public string BaseURI { get; }

  /// <summary>Gets a value indicating whether the `System.Xml.XmlReader` implements the binary content read methods.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>`true` if the binary content read methods are implemented; otherwise `false`.</returns>
  public bool CanReadBinaryContent { get; }

  /// <summary>Gets a value indicating whether the `System.Xml.XmlReader` implements the `System.Xml.XmlReader.ReadValueChunk(System.Char[],System.Int32,System.Int32)` method.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>`true` if the `System.Xml.XmlReader` implements the `System.Xml.XmlReader.ReadValueChunk(System.Char[],System.Int32,System.Int32)` method; otherwise `false`.</returns>
  public bool CanReadValueChunk { get; }

  /// <summary>Gets a value indicating whether this reader can parse and resolve entities.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>`true` if the reader can parse and resolve entities; otherwise, `false`.</returns>
  public bool CanResolveEntity { get; }

  /// <summary>When overridden in a derived class, gets the depth of the current node in the XML document.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The depth of the current node in the XML document.</returns>
  public int Depth { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether the reader is positioned at the end of the stream.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>`true` if the reader is positioned at the end of the stream; otherwise, `false`.</returns>
  public bool EOF { get; }

  /// <summary>Gets a value indicating whether the current node has any attributes.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>`true` if the current node has attributes; otherwise, `false`.</returns>
  public bool HasAttributes { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether the current node can have a `System.Xml.XmlReader.Value`.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>`true` if the node on which the reader is currently positioned can have a `Value`; otherwise, `false`. If `false`, the node has a value of `String.Empty`.</returns>
  public bool HasValue { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether the current node is an attribute that was generated from the default value defined in the DTD or schema.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>`true` if the current node is an attribute whose value was generated from the default value defined in the DTD or schema; `false` if the attribute value was explicitly set.</returns>
  public bool IsDefault { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether the current node is an empty element (for example, `&lt;MyElement/&gt;`).</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>`true` if the current node is an element (`System.Xml.XmlReader.NodeType` equals `XmlNodeType.Element`) that ends with `/&gt;`; otherwise, `false`.</returns>
  public bool IsEmptyElement { get; }

  /// <summary>When overridden in a derived class, gets the value of the attribute with the specified index.</summary>
  /// <param name="i">The index of the attribute.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The value of the specified attribute.</returns>
  public string Item { get; }

  /// <summary>When overridden in a derived class, gets the value of the attribute with the specified `System.Xml.XmlReader.Name`.</summary>
  /// <param name="name">The qualified name of the attribute.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The value of the specified attribute. If the attribute is not found, `null` is returned.</returns>
  public string Item { get; }

  /// <summary>When overridden in a derived class, gets the value of the attribute with the specified `System.Xml.XmlReader.LocalName` and `System.Xml.XmlReader.NamespaceURI`.</summary>
  /// <param name="name">The local name of the attribute.</param>
  /// <param name="namespaceURI">The namespace URI of the attribute.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The value of the specified attribute. If the attribute is not found, `null` is returned.</returns>
  public string Item { get; }

  /// <summary>When overridden in a derived class, gets the local name of the current node.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The name of the current node with the prefix removed. For example, `LocalName` is `book` for the element `&lt;bk:book&gt;`. For node types that do not have a name (like `Text`, `Comment`, and so on), this property returns `String.Empty`.</returns>
  public string LocalName { get; }

  /// <summary>When overridden in a derived class, gets the qualified name of the current node.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The qualified name of the current node. For example, `Name` is `bk:book` for the element `&lt;bk:book&gt;`. The name returned is dependent on the `System.Xml.XmlReader.NodeType` of the node. The following node types return the listed values. All other node types return an empty string. ``` Node type`` Name`````Attribute``` The name of the attribute.`````DocumentType``` The document type name.`````Element``` The tag name.`````EntityReference``` The name of the entity referenced.`````ProcessingInstruction``` The target of the processing instruction.`````XmlDeclaration``` The literal string `xml`.```</returns>
  public string Name { get; }

  /// <summary>When overridden in a derived class, gets the namespace URI (as defined in the W3C Namespace specification) of the node on which the reader is positioned.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The namespace URI of the current node; otherwise an empty string.</returns>
  public string NamespaceURI { get; }

  /// <summary>When overridden in a derived class, gets the `System.Xml.XmlNameTable` associated with this implementation.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The `XmlNameTable` enabling you to get the atomized version of a string within the node.</returns>
  public XmlNameTable NameTable { get; }

  /// <summary>When overridden in a derived class, gets the type of the current node.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>One of the enumeration values that specify the type of the current node.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>When overridden in a derived class, gets the namespace prefix associated with the current node.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The namespace prefix associated with the current node.</returns>
  public string Prefix { get; }

  /// <summary>When overridden in a derived class, gets the quotation mark character used to enclose the value of an attribute node.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The quotation mark character (" or ') used to enclose the value of an attribute node.</returns>
  public char QuoteChar { get; }

  /// <summary>When overridden in a derived class, gets the state of the reader.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>One of the enumeration values that specifies the state of the reader.</returns>
  public ReadState ReadState { get; }

  /// <summary>Gets the schema information that has been assigned to the current node as a result of schema validation.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>An `System.Xml.Schema.IXmlSchemaInfo` object containing the schema information for the current node. Schema information can be set on elements, attributes, or on text nodes with a non-null `System.Xml.XmlReader.ValueType` (typed values). If the current node is not one of the above node types, or if the `XmlReader` instance does not report schema information, this property returns `null`. If this property is called from an `System.Xml.XmlTextReader` or an `System.Xml.XmlValidatingReader` object, this property always returns `null`. These `XmlReader` implementations do not expose schema information through the `SchemaInfo` property.</returns>
  public IXmlSchemaInfo SchemaInfo { get; }

  /// <summary>Gets the `System.Xml.XmlReaderSettings` object used to create this `System.Xml.XmlReader` instance.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The `System.Xml.XmlReaderSettings` object used to create this reader instance. If this reader was not created using the `erload:System.Xml.XmlReader.Create` method, this property returns `null`.</returns>
  public XmlReaderSettings Settings { get; }

  /// <summary>When overridden in a derived class, gets the text value of the current node.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The value returned depends on the `System.Xml.XmlReader.NodeType` of the node. The following table lists node types that have a value to return. All other node types return `String.Empty`. ``` Node type`` Value`````Attribute``` The value of the attribute.`````CDATA``` The content of the CDATA section.`````Comment``` The content of the comment.`````DocumentType``` The internal subset.`````ProcessingInstruction``` The entire content, excluding the target.`````SignificantWhitespace``` The white space between markup in a mixed content model.`````Text``` The content of the text node.`````Whitespace``` The white space between markup.`````XmlDeclaration``` The content of the declaration.```</returns>
  public string Value { get; }

  /// <summary>Gets The Common Language Runtime (CLR) type for the current node.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The CLR type that corresponds to the typed value of the node. The default is `System.String`.</returns>
  public Type ValueType { get; }

  /// <summary>When overridden in a derived class, gets the current `xml:lang` scope.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The current `xml:lang` scope.</returns>
  public string XmlLang { get; }

  /// <summary>When overridden in a derived class, gets the current `xml:space` scope.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>One of the `System.Xml.XmlSpace` values. If no `xml:space` scope exists, this property defaults to `XmlSpace.None`.</returns>
  public XmlSpace XmlSpace { get; }

  /// <summary>When overridden in a derived class, changes the `System.Xml.XmlReader.ReadState` to `System.Xml.ReadState.Closed`.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void Close();

  /// <summary>Creates a new `System.Xml.XmlReader` instance using the specified stream with default settings.</summary>
  /// <param name="input">The stream that contains the XML data. The `System.Xml.XmlReader` scans the first bytes of the stream looking for a byte order mark or other sign of encoding. When encoding is determined, the encoding is used to continue reading the stream, and processing continues parsing the input as a stream of (Unicode) characters.</param>
  /// <exception cref="T:System.ArgumentNullException">The `input` value is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The `System.Xml.XmlReader` does not have sufficient permissions to access the location of the XML data.</exception>
  /// <returns>An object that is used to read the XML data in the stream.</returns>
  public static XmlReader Create(Stream input);

  /// <summary>Creates a new `System.Xml.XmlReader` instance with the specified stream and settings.</summary>
  /// <param name="input">The stream that contains the XML data. The `System.Xml.XmlReader` scans the first bytes of the stream looking for a byte order mark or other sign of encoding. When encoding is determined, the encoding is used to continue reading the stream, and processing continues parsing the input as a stream of (Unicode) characters.</param>
  /// <param name="settings">The settings for the new `System.Xml.XmlReader` instance. This value can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `input` value is `null`.</exception>
  /// <returns>An object that is used to read the XML data in the stream.</returns>
  public static XmlReader Create(Stream input, XmlReaderSettings settings);

  /// <summary>Creates a new `System.Xml.XmlReader` instance using the specified stream, base URI, and settings.</summary>
  /// <param name="input">The stream that contains the XML data. The `System.Xml.XmlReader` scans the first bytes of the stream looking for a byte order mark or other sign of encoding. When encoding is determined, the encoding is used to continue reading the stream, and processing continues parsing the input as a stream of (Unicode) characters.</param>
  /// <param name="settings">The settings for the new `System.Xml.XmlReader` instance. This value can be `null`.</param>
  /// <param name="baseUri">The base URI for the entity or document being read. This value can be `null`. Security Note The base URI is used to resolve the relative URI of the XML document. Do not use a base URI from an untrusted source.</param>
  /// <exception cref="T:System.ArgumentNullException">The `input` value is `null`.</exception>
  /// <returns>An object that is used to read the XML data in the stream.</returns>
  public static XmlReader Create(Stream input, XmlReaderSettings settings, string baseUri);

  /// <summary>Creates a new `System.Xml.XmlReader` instance using the specified stream, settings, and context information for parsing.</summary>
  /// <param name="input">The stream that contains the XML data. The `System.Xml.XmlReader` scans the first bytes of the stream looking for a byte order mark or other sign of encoding. When encoding is determined, the encoding is used to continue reading the stream, and processing continues parsing the input as a stream of (Unicode) characters.</param>
  /// <param name="settings">The settings for the new `System.Xml.XmlReader` instance. This value can be `null`.</param>
  /// <param name="inputContext">The context information required to parse the XML fragment. The context information can include the `System.Xml.XmlNameTable` to use, encoding, namespace scope, the current `xml:lang` and `xml:space` scope, base URI, and document type definition. This value can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `input` value is `null`.</exception>
  /// <returns>An object that is used to read the XML data in the stream.</returns>
  public static XmlReader Create(Stream input, XmlReaderSettings settings, XmlParserContext inputContext);

  /// <summary>Creates a new `System.Xml.XmlReader` instance by using the specified text reader.</summary>
  /// <param name="input">The text reader from which to read the XML data. A text reader returns a stream of Unicode characters, so the encoding specified in the XML declaration is not used by the XML reader to decode the data stream.</param>
  /// <exception cref="T:System.ArgumentNullException">The `input` value is `null`.</exception>
  /// <returns>An object that is used to read the XML data in the stream.</returns>
  public static XmlReader Create(TextReader input);

  /// <summary>Creates a new `System.Xml.XmlReader` instance by using the specified text reader and settings.</summary>
  /// <param name="input">The text reader from which to read the XML data. A text reader returns a stream of Unicode characters, so the encoding specified in the XML declaration isn't used by the XML reader to decode the data stream.</param>
  /// <param name="settings">The settings for the new `System.Xml.XmlReader`. This value can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `input` value is `null`.</exception>
  /// <returns>An object that is used to read the XML data in the stream.</returns>
  public static XmlReader Create(TextReader input, XmlReaderSettings settings);

  /// <summary>Creates a new `System.Xml.XmlReader` instance by using the specified text reader, settings, and base URI.</summary>
  /// <param name="input">The text reader from which to read the XML data. A text reader returns a stream of Unicode characters, so the encoding specified in the XML declaration isn't used by the `System.Xml.XmlReader` to decode the data stream.</param>
  /// <param name="settings">The settings for the new `System.Xml.XmlReader` instance. This value can be `null`.</param>
  /// <param name="baseUri">The base URI for the entity or document being read. This value can be `null`. Security Note The base URI is used to resolve the relative URI of the XML document. Do not use a base URI from an untrusted source.</param>
  /// <exception cref="T:System.ArgumentNullException">The `input` value is `null`.</exception>
  /// <returns>An object that is used to read the XML data in the stream.</returns>
  public static XmlReader Create(TextReader input, XmlReaderSettings settings, string baseUri);

  /// <summary>Creates a new `System.Xml.XmlReader` instance by using the specified text reader, settings, and context information for parsing.</summary>
  /// <param name="input">The text reader from which to read the XML data. A text reader returns a stream of Unicode characters, so the encoding specified in the XML declaration isn't used by the XML reader to decode the data stream.</param>
  /// <param name="settings">The settings for the new `System.Xml.XmlReader` instance. This value can be `null`.</param>
  /// <param name="inputContext">The context information required to parse the XML fragment. The context information can include the `System.Xml.XmlNameTable` to use, encoding, namespace scope, the current `xml:lang` and `xml:space` scope, base URI, and document type definition. This value can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `input` value is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Xml.XmlReaderSettings.NameTable` and `System.Xml.XmlParserContext.NameTable` properties both contain values. (Only one of these `NameTable` properties can be set and used.)</exception>
  /// <returns>An object that is used to read the XML data in the stream.</returns>
  public static XmlReader Create(TextReader input, XmlReaderSettings settings, XmlParserContext inputContext);

  /// <summary>Creates a new `System.Xml.XmlReader` instance with specified URI.</summary>
  /// <param name="inputUri">The URI for the file that contains the XML data. The `System.Xml.XmlUrlResolver` class is used to convert the path to a canonical data representation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `inputUri` value is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The `System.Xml.XmlReader` does not have sufficient permissions to access the location of the XML data.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file identified by the URI does not exist.</exception>
  /// <exception cref="T:System.UriFormatException">The URI format is not correct. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.FormatException`, instead.</exception>
  /// <returns>An object that is used to read the XML data in the stream.</returns>
  public static XmlReader Create(string inputUri);

  /// <summary>Creates a new `System.Xml.XmlReader` instance by using the specified URI and settings.</summary>
  /// <param name="inputUri">The URI for the file containing the XML data. The `System.Xml.XmlResolver` object on the `System.Xml.XmlReaderSettings` object is used to convert the path to a canonical data representation. If `System.Xml.XmlReaderSettings.XmlResolver` is `null`, a new `System.Xml.XmlUrlResolver` object is used.</param>
  /// <param name="settings">The settings for the new `System.Xml.XmlReader` instance. This value can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `inputUri` value is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified by the URI cannot be found.</exception>
  /// <exception cref="T:System.UriFormatException">The URI format is not correct. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.FormatException`, instead.</exception>
  /// <returns>An object that is used to read the XML data in the stream.</returns>
  public static XmlReader Create(string inputUri, XmlReaderSettings settings);

  /// <summary>Creates a new `System.Xml.XmlReader` instance by using the specified URI, settings, and context information for parsing.</summary>
  /// <param name="inputUri">The URI for the file containing the XML data. The `System.Xml.XmlResolver` object on the `System.Xml.XmlReaderSettings` object is used to convert the path to a canonical data representation. If `System.Xml.XmlReaderSettings.XmlResolver` is `null`, a new `System.Xml.XmlUrlResolver` object is used.</param>
  /// <param name="settings">The settings for the new `System.Xml.XmlReader` instance. This value can be `null`.</param>
  /// <param name="inputContext">The context information required to parse the XML fragment. The context information can include the `System.Xml.XmlNameTable` to use, encoding, namespace scope, the current `xml:lang` and `xml:space` scope, base URI, and document type definition. This value can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `inputUri` value is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The `System.Xml.XmlReader` does not have sufficient permissions to access the location of the XML data.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Xml.XmlReaderSettings.NameTable` and `System.Xml.XmlParserContext.NameTable` properties both contain values. (Only one of these `NameTable` properties can be set and used).</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified by the URI cannot be found.</exception>
  /// <exception cref="T:System.UriFormatException">The URI format is not correct.</exception>
  /// <returns>An object that is used to read the XML data in the stream.</returns>
  public static XmlReader Create(string inputUri, XmlReaderSettings settings, XmlParserContext inputContext);

  /// <summary>Creates a new `System.Xml.XmlReader` instance by using the specified XML reader and settings.</summary>
  /// <param name="reader">The object that you want to use as the underlying XML reader.</param>
  /// <param name="settings">The settings for the new `System.Xml.XmlReader` instance. The conformance level of the `System.Xml.XmlReaderSettings` object must either match the conformance level of the underlying reader, or it must be set to `System.Xml.ConformanceLevel.Auto`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `reader` value is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">If the `System.Xml.XmlReaderSettings` object specifies a conformance level that is not consistent with conformance level of the underlying reader. -or- The underlying `System.Xml.XmlReader` is in an `System.Xml.ReadState.Error` or `System.Xml.ReadState.Closed` state.</exception>
  /// <returns>An object that is wrapped around the specified `System.Xml.XmlReader` object.</returns>
  public static XmlReader Create(XmlReader reader, XmlReaderSettings settings);

  /// <summary>Releases all resources used by the current instance of the `System.Xml.XmlReader` class.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void Dispose();

  /// <summary>When overridden in a derived class, gets the value of the attribute with the specified index.</summary>
  /// <param name="i">The index of the attribute. The index is zero-based. (The first attribute has index 0.)</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`i` is out of range. It must be non-negative and less than the size of the attribute collection.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The value of the specified attribute. This method does not move the reader.</returns>
  public string GetAttribute(int i);

  /// <summary>When overridden in a derived class, gets the value of the attribute with the specified `System.Xml.XmlReader.Name`.</summary>
  /// <param name="name">The qualified name of the attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The value of the specified attribute. If the attribute is not found or the value is `String.Empty`, `null` is returned.</returns>
  public string GetAttribute(string name);

  /// <summary>When overridden in a derived class, gets the value of the attribute with the specified `System.Xml.XmlReader.LocalName` and `System.Xml.XmlReader.NamespaceURI`.</summary>
  /// <param name="name">The local name of the attribute.</param>
  /// <param name="namespaceURI">The namespace URI of the attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The value of the specified attribute. If the attribute is not found or the value is `String.Empty`, `null` is returned. This method does not move the reader.</returns>
  public string GetAttribute(string name, string namespaceURI);

  /// <summary>Asynchronously gets the value of the current node.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress". -or- An `System.Xml.XmlReader` asynchronous method was called without setting the `System.Xml.XmlReaderSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlReaderSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The value of the current node.</returns>
  public Task<string> GetValueAsync();

  /// <summary>Returns a value indicating whether the string argument is a valid XML name.</summary>
  /// <param name="str">The name to validate.</param>
  /// <exception cref="T:System.ArgumentNullException">The `str` value is `null`.</exception>
  /// <returns>`true` if the name is valid; otherwise, `false`.</returns>
  public static bool IsName(string str);

  /// <summary>Returns a value indicating whether or not the string argument is a valid XML name token.</summary>
  /// <param name="str">The name token to validate.</param>
  /// <exception cref="T:System.ArgumentNullException">The `str` value is `null`.</exception>
  /// <returns>`true` if it is a valid name token; otherwise `false`.</returns>
  public static bool IsNameToken(string str);

  /// <summary>Calls `System.Xml.XmlReader.MoveToContent` and tests if the current content node is a start tag or empty element tag.</summary>
  /// <exception cref="T:System.Xml.XmlException">Incorrect XML is encountered in the input stream.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>`true` if `System.Xml.XmlReader.MoveToContent` finds a start tag or empty element tag; `false` if a node type other than `XmlNodeType.Element` was found.</returns>
  public bool IsStartElement();

  /// <summary>Calls `System.Xml.XmlReader.MoveToContent` and tests if the current content node is a start tag or empty element tag and if the `System.Xml.XmlReader.Name` property of the element found matches the given argument.</summary>
  /// <param name="name">The string matched against the `Name` property of the element found.</param>
  /// <exception cref="T:System.Xml.XmlException">Incorrect XML is encountered in the input stream.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>`true` if the resulting node is an element and the `Name` property matches the specified string. `false` if a node type other than `XmlNodeType.Element` was found or if the element `Name` property does not match the specified string.</returns>
  public bool IsStartElement(string name);

  /// <summary>Calls `System.Xml.XmlReader.MoveToContent` and tests if the current content node is a start tag or empty element tag and if the `System.Xml.XmlReader.LocalName` and `System.Xml.XmlReader.NamespaceURI` properties of the element found match the given strings.</summary>
  /// <param name="localname">The string to match against the `LocalName` property of the element found.</param>
  /// <param name="ns">The string to match against the `NamespaceURI` property of the element found.</param>
  /// <exception cref="T:System.Xml.XmlException">Incorrect XML is encountered in the input stream.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>`true` if the resulting node is an element. `false` if a node type other than `XmlNodeType.Element` was found or if the `LocalName` and `NamespaceURI` properties of the element do not match the specified strings.</returns>
  public bool IsStartElement(string localname, string ns);

  /// <summary>When overridden in a derived class, resolves a namespace prefix in the current element's scope.</summary>
  /// <param name="prefix">The prefix whose namespace URI you want to resolve. To match the default namespace, pass an empty string.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The namespace URI to which the prefix maps or `null` if no matching prefix is found.</returns>
  public string LookupNamespace(string prefix);

  /// <summary>When overridden in a derived class, moves to the attribute with the specified index.</summary>
  /// <param name="i">The index of the attribute.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The parameter has a negative value.</exception>
  public void MoveToAttribute(int i);

  /// <summary>When overridden in a derived class, moves to the attribute with the specified `System.Xml.XmlReader.Name`.</summary>
  /// <param name="name">The qualified name of the attribute.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.ArgumentException">The parameter is an empty string.</exception>
  /// <returns>`true` if the attribute is found; otherwise, `false`. If `false`, the reader's position does not change.</returns>
  public bool MoveToAttribute(string name);

  /// <summary>When overridden in a derived class, moves to the attribute with the specified `System.Xml.XmlReader.LocalName` and `System.Xml.XmlReader.NamespaceURI`.</summary>
  /// <param name="name">The local name of the attribute.</param>
  /// <param name="ns">The namespace URI of the attribute.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.ArgumentNullException">Both parameter values are `null`.</exception>
  /// <returns>`true` if the attribute is found; otherwise, `false`. If `false`, the reader's position does not change.</returns>
  public bool MoveToAttribute(string name, string ns);

  /// <summary>Checks whether the current node is a content (non-white space text, `CDATA`, `Element`, `EndElement`, `EntityReference`, or `EndEntity`) node. If the node is not a content node, the reader skips ahead to the next content node or end of file. It skips over nodes of the following type: `ProcessingInstruction`, `DocumentType`, `Comment`, `Whitespace`, or `SignificantWhitespace`.</summary>
  /// <exception cref="T:System.Xml.XmlException">Incorrect XML encountered in the input stream.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The `System.Xml.XmlReader.NodeType` of the current node found by the method or `XmlNodeType.None` if the reader has reached the end of the input stream.</returns>
  public XmlNodeType MoveToContent();

  /// <summary>Asynchronously checks whether the current node is a content node. If the node is not a content node, the reader skips ahead to the next content node or end of file.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlReader` asynchronous method was called without setting the `System.Xml.XmlReaderSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlReaderSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The `System.Xml.XmlReader.NodeType` of the current node found by the method or `XmlNodeType.None` if the reader has reached the end of the input stream.</returns>
  public Task<XmlNodeType> MoveToContentAsync();

  /// <summary>When overridden in a derived class, moves to the element that contains the current attribute node.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>`true` if the reader is positioned on an attribute (the reader moves to the element that owns the attribute); `false` if the reader is not positioned on an attribute (the position of the reader does not change).</returns>
  public bool MoveToElement();

  /// <summary>When overridden in a derived class, moves to the first attribute.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>`true` if an attribute exists (the reader moves to the first attribute); otherwise, `false` (the position of the reader does not change).</returns>
  public bool MoveToFirstAttribute();

  /// <summary>When overridden in a derived class, moves to the next attribute.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>`true` if there is a next attribute; `false` if there are no more attributes.</returns>
  public bool MoveToNextAttribute();

  /// <summary>When overridden in a derived class, reads the next node from the stream.</summary>
  /// <exception cref="T:System.Xml.XmlException">An error occurred while parsing the XML.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>`true` if the next node was read successfully; otherwise, `false`.</returns>
  public bool Read();

  /// <summary>Asynchronously reads the next node from the stream.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlReader` asynchronous method was called without setting the `System.Xml.XmlReaderSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlReaderSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>`true` if the next node was read successfully; `false` if there are no more nodes to read.</returns>
  public Task<bool> ReadAsync();

  /// <summary>When overridden in a derived class, parses the attribute value into one or more `Text`, `EntityReference`, or `EndEntity` nodes.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>`true` if there are nodes to return. `false` if the reader is not positioned on an attribute node when the initial call is made or if all the attribute values have been read. An empty attribute, such as, `misc=""`, returns `true` with a single node with a value of `String.Empty`.</returns>
  public bool ReadAttributeValue();

  /// <summary>Reads the content as an object of the type specified.</summary>
  /// <param name="returnType">The type of the value to be returned. Note With the release of the .NET Framework 3.5, the value of the `returnType` parameter can now be the `System.DateTimeOffset` type.</param>
  /// <param name="namespaceResolver">An `System.Xml.IXmlNamespaceResolver` object that is used to resolve any namespace prefixes related to type conversion. For example, this can be used when converting an `System.Xml.XmlQualifiedName` object to an `xs:string`. This value can be `null`.</param>
  /// <exception cref="T:System.FormatException">The content is not in the correct format for the target type.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast is not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `returnType` value is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current node is not a supported node type. See the table below for details. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.OverflowException">Read `Decimal.MaxValue`.</exception>
  /// <returns>The concatenated text content or attribute value converted to the requested type.</returns>
  public object ReadContentAs(Type returnType, IXmlNamespaceResolver namespaceResolver);

  /// <summary>Asynchronously reads the content as an object of the type specified.</summary>
  /// <param name="returnType">The type of the value to be returned.</param>
  /// <param name="namespaceResolver">An `System.Xml.IXmlNamespaceResolver` object that is used to resolve any namespace prefixes related to type conversion.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlReader` asynchronous method was called without setting the `System.Xml.XmlReaderSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlReaderSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The concatenated text content or attribute value converted to the requested type.</returns>
  public Task<object> ReadContentAsAsync(Type returnType, IXmlNamespaceResolver namespaceResolver);

  /// <summary>Reads the content and returns the Base64 decoded binary bytes.</summary>
  /// <param name="buffer">The buffer into which to copy the resulting text. This value cannot be `null`.</param>
  /// <param name="index">The offset into the buffer where to start copying the result.</param>
  /// <param name="count">The maximum number of bytes to copy into the buffer. The actual number of bytes copied is returned from this method.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` value is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Xml.XmlReader.ReadContentAsBase64(System.Byte[],System.Int32,System.Int32)` is not supported on the current node. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index into the buffer or index + count is larger than the allocated buffer size.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XmlReader` implementation does not support this method.</exception>
  /// <returns>The number of bytes written to the buffer.</returns>
  public int ReadContentAsBase64(byte[] buffer, int index, int count);

  /// <summary>Asynchronously reads the content and returns the Base64 decoded binary bytes.</summary>
  /// <param name="buffer">The buffer into which to copy the resulting text. This value cannot be `null`.</param>
  /// <param name="index">The offset into the buffer where to start copying the result.</param>
  /// <param name="count">The maximum number of bytes to copy into the buffer. The actual number of bytes copied is returned from this method.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlReader` asynchronous method was called without setting the `System.Xml.XmlReaderSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlReaderSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The number of bytes written to the buffer.</returns>
  public Task<int> ReadContentAsBase64Async(byte[] buffer, int index, int count);

  /// <summary>Reads the content and returns the `BinHex` decoded binary bytes.</summary>
  /// <param name="buffer">The buffer into which to copy the resulting text. This value cannot be `null`.</param>
  /// <param name="index">The offset into the buffer where to start copying the result.</param>
  /// <param name="count">The maximum number of bytes to copy into the buffer. The actual number of bytes copied is returned from this method.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` value is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Xml.XmlReader.ReadContentAsBinHex(System.Byte[],System.Int32,System.Int32)` is not supported on the current node. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index into the buffer or index + count is larger than the allocated buffer size.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XmlReader` implementation does not support this method.</exception>
  /// <returns>The number of bytes written to the buffer.</returns>
  public int ReadContentAsBinHex(byte[] buffer, int index, int count);

  /// <summary>Asynchronously reads the content and returns the `BinHex` decoded binary bytes.</summary>
  /// <param name="buffer">The buffer into which to copy the resulting text. This value cannot be `null`.</param>
  /// <param name="index">The offset into the buffer where to start copying the result.</param>
  /// <param name="count">The maximum number of bytes to copy into the buffer. The actual number of bytes copied is returned from this method.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlReader` asynchronous method was called without setting the `System.Xml.XmlReaderSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlReaderSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The number of bytes written to the buffer.</returns>
  public Task<int> ReadContentAsBinHexAsync(byte[] buffer, int index, int count);

  /// <summary>Reads the text content at the current position as a `Boolean`.</summary>
  /// <exception cref="T:System.InvalidCastException">The attempted cast is not valid.</exception>
  /// <exception cref="T:System.FormatException">The string format is not valid.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The text content as a `System.Boolean` object.</returns>
  public bool ReadContentAsBoolean();

  /// <summary>Reads the text content at the current position as a `System.DateTime` object.</summary>
  /// <exception cref="T:System.InvalidCastException">The attempted cast is not valid.</exception>
  /// <exception cref="T:System.FormatException">The string format is not valid.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The text content as a `System.DateTime` object.</returns>
  public DateTime ReadContentAsDateTime();

  /// <summary>Reads the text content at the current position as a `System.DateTimeOffset` object.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The text content as a `System.DateTimeOffset` object.</returns>
  public DateTimeOffset ReadContentAsDateTimeOffset();

  /// <summary>Reads the text content at the current position as a `System.Decimal` object.</summary>
  /// <exception cref="T:System.InvalidCastException">The attempted cast is not valid.</exception>
  /// <exception cref="T:System.FormatException">The string format is not valid.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The text content at the current position as a `System.Decimal` object.</returns>
  public decimal ReadContentAsDecimal();

  /// <summary>Reads the text content at the current position as a double-precision floating-point number.</summary>
  /// <exception cref="T:System.InvalidCastException">The attempted cast is not valid.</exception>
  /// <exception cref="T:System.FormatException">The string format is not valid.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The text content as a double-precision floating-point number.</returns>
  public double ReadContentAsDouble();

  /// <summary>Reads the text content at the current position as a single-precision floating point number.</summary>
  /// <exception cref="T:System.InvalidCastException">The attempted cast is not valid.</exception>
  /// <exception cref="T:System.FormatException">The string format is not valid.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The text content at the current position as a single-precision floating point number.</returns>
  public float ReadContentAsFloat();

  /// <summary>Reads the text content at the current position as a 32-bit signed integer.</summary>
  /// <exception cref="T:System.InvalidCastException">The attempted cast is not valid.</exception>
  /// <exception cref="T:System.FormatException">The string format is not valid.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The text content as a 32-bit signed integer.</returns>
  public int ReadContentAsInt();

  /// <summary>Reads the text content at the current position as a 64-bit signed integer.</summary>
  /// <exception cref="T:System.InvalidCastException">The attempted cast is not valid.</exception>
  /// <exception cref="T:System.FormatException">The string format is not valid.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The text content as a 64-bit signed integer.</returns>
  public long ReadContentAsLong();

  /// <summary>Reads the text content at the current position as an `System.Object`.</summary>
  /// <exception cref="T:System.InvalidCastException">The attempted cast is not valid.</exception>
  /// <exception cref="T:System.FormatException">The string format is not valid.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The text content as the most appropriate common language runtime (CLR) object.</returns>
  public object ReadContentAsObject();

  /// <summary>Asynchronously reads the text content at the current position as an `System.Object`.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlReader` asynchronous method was called without setting the `System.Xml.XmlReaderSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlReaderSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The text content as the most appropriate common language runtime (CLR) object.</returns>
  public Task<object> ReadContentAsObjectAsync();

  /// <summary>Reads the text content at the current position as a `System.String` object.</summary>
  /// <exception cref="T:System.InvalidCastException">The attempted cast is not valid.</exception>
  /// <exception cref="T:System.FormatException">The string format is not valid.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The text content as a `System.String` object.</returns>
  public string ReadContentAsString();

  /// <summary>Asynchronously reads the text content at the current position as a `System.String` object.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlReader` asynchronous method was called without setting the `System.Xml.XmlReaderSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlReaderSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The text content as a `System.String` object.</returns>
  public Task<string> ReadContentAsStringAsync();

  /// <summary>Reads the element content as the requested type.</summary>
  /// <param name="returnType">The type of the value to be returned. Note With the release of the .NET Framework 3.5, the value of the `returnType` parameter can now be the `System.DateTimeOffset` type.</param>
  /// <param name="namespaceResolver">An `System.Xml.IXmlNamespaceResolver` object that is used to resolve any namespace prefixes related to type conversion.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to the requested type.</exception>
  /// <exception cref="T:System.ArgumentNullException">The method is called with `null` arguments.</exception>
  /// <exception cref="T:System.OverflowException">Read `Decimal.MaxValue`.</exception>
  /// <returns>The element content converted to the requested typed object.</returns>
  public object ReadElementContentAs(Type returnType, IXmlNamespaceResolver namespaceResolver);

  /// <summary>Checks that the specified local name and namespace URI matches that of the current element, then reads the element content as the requested type.</summary>
  /// <param name="returnType">The type of the value to be returned. Note With the release of the .NET Framework 3.5, the value of the `returnType` parameter can now be the `System.DateTimeOffset` type.</param>
  /// <param name="namespaceResolver">An `System.Xml.IXmlNamespaceResolver` object that is used to resolve any namespace prefixes related to type conversion.</param>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceURI">The namespace URI of the element.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to the requested type.</exception>
  /// <exception cref="T:System.ArgumentNullException">The method is called with `null` arguments.</exception>
  /// <exception cref="T:System.ArgumentException">The specified local name and namespace URI do not match that of the current element being read.</exception>
  /// <exception cref="T:System.OverflowException">Read `Decimal.MaxValue`.</exception>
  /// <returns>The element content converted to the requested typed object.</returns>
  public object ReadElementContentAs(Type returnType, IXmlNamespaceResolver namespaceResolver, string localName, string namespaceURI);

  /// <summary>Asynchronously reads the element content as the requested type.</summary>
  /// <param name="returnType">The type of the value to be returned.</param>
  /// <param name="namespaceResolver">An `System.Xml.IXmlNamespaceResolver` object that is used to resolve any namespace prefixes related to type conversion.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlReader` asynchronous method was called without setting the `System.Xml.XmlReaderSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlReaderSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The element content converted to the requested typed object.</returns>
  public Task<object> ReadElementContentAsAsync(Type returnType, IXmlNamespaceResolver namespaceResolver);

  /// <summary>Reads the element and decodes the `Base64` content.</summary>
  /// <param name="buffer">The buffer into which to copy the resulting text. This value cannot be `null`.</param>
  /// <param name="index">The offset into the buffer where to start copying the result.</param>
  /// <param name="count">The maximum number of bytes to copy into the buffer. The actual number of bytes copied is returned from this method.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` value is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current node is not an element node. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index into the buffer or index + count is larger than the allocated buffer size.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XmlReader` implementation does not support this method.</exception>
  /// <exception cref="T:System.Xml.XmlException">The element contains mixed-content.</exception>
  /// <exception cref="T:System.FormatException">The content cannot be converted to the requested type.</exception>
  /// <returns>The number of bytes written to the buffer.</returns>
  public int ReadElementContentAsBase64(byte[] buffer, int index, int count);

  /// <summary>Asynchronously reads the element and decodes the `Base64` content.</summary>
  /// <param name="buffer">The buffer into which to copy the resulting text. This value cannot be `null`.</param>
  /// <param name="index">The offset into the buffer where to start copying the result.</param>
  /// <param name="count">The maximum number of bytes to copy into the buffer. The actual number of bytes copied is returned from this method.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlReader` asynchronous method was called without setting the `System.Xml.XmlReaderSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlReaderSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The number of bytes written to the buffer.</returns>
  public Task<int> ReadElementContentAsBase64Async(byte[] buffer, int index, int count);

  /// <summary>Reads the element and decodes the `BinHex` content.</summary>
  /// <param name="buffer">The buffer into which to copy the resulting text. This value cannot be `null`.</param>
  /// <param name="index">The offset into the buffer where to start copying the result.</param>
  /// <param name="count">The maximum number of bytes to copy into the buffer. The actual number of bytes copied is returned from this method.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` value is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current node is not an element node. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index into the buffer or index + count is larger than the allocated buffer size.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XmlReader` implementation does not support this method.</exception>
  /// <exception cref="T:System.Xml.XmlException">The element contains mixed-content.</exception>
  /// <exception cref="T:System.FormatException">The content cannot be converted to the requested type.</exception>
  /// <returns>The number of bytes written to the buffer.</returns>
  public int ReadElementContentAsBinHex(byte[] buffer, int index, int count);

  /// <summary>Asynchronously reads the element and decodes the `BinHex` content.</summary>
  /// <param name="buffer">The buffer into which to copy the resulting text. This value cannot be `null`.</param>
  /// <param name="index">The offset into the buffer where to start copying the result.</param>
  /// <param name="count">The maximum number of bytes to copy into the buffer. The actual number of bytes copied is returned from this method.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlReader` asynchronous method was called without setting the `System.Xml.XmlReaderSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlReaderSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The number of bytes written to the buffer.</returns>
  public Task<int> ReadElementContentAsBinHexAsync(byte[] buffer, int index, int count);

  /// <summary>Reads the current element and returns the contents as a `System.Boolean` object.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to a `System.Boolean` object.</exception>
  /// <exception cref="T:System.ArgumentNullException">The method is called with `null` arguments.</exception>
  /// <returns>The element content as a `System.Boolean` object.</returns>
  public bool ReadElementContentAsBoolean();

  /// <summary>Checks that the specified local name and namespace URI matches that of the current element, then reads the current element and returns the contents as a `System.Boolean` object.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceURI">The namespace URI of the element.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to the requested type.</exception>
  /// <exception cref="T:System.ArgumentNullException">The method is called with `null` arguments.</exception>
  /// <exception cref="T:System.ArgumentException">The specified local name and namespace URI do not match that of the current element being read.</exception>
  /// <returns>The element content as a `System.Boolean` object.</returns>
  public bool ReadElementContentAsBoolean(string localName, string namespaceURI);

  /// <summary>Reads the current element and returns the contents as a `System.DateTime` object.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to a `System.DateTime` object.</exception>
  /// <exception cref="T:System.ArgumentNullException">The method is called with `null` arguments.</exception>
  /// <returns>The element content as a `System.DateTime` object.</returns>
  public DateTime ReadElementContentAsDateTime();

  /// <summary>Checks that the specified local name and namespace URI matches that of the current element, then reads the current element and returns the contents as a `System.DateTime` object.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceURI">The namespace URI of the element.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to the requested type.</exception>
  /// <exception cref="T:System.ArgumentNullException">The method is called with `null` arguments.</exception>
  /// <exception cref="T:System.ArgumentException">The specified local name and namespace URI do not match that of the current element being read.</exception>
  /// <returns>The element contents as a `System.DateTime` object.</returns>
  public DateTime ReadElementContentAsDateTime(string localName, string namespaceURI);

  /// <summary>Reads the current element and returns the contents as a `System.Decimal` object.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to a `System.Decimal`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The method is called with `null` arguments.</exception>
  /// <returns>The element content as a `System.Decimal` object.</returns>
  public decimal ReadElementContentAsDecimal();

  /// <summary>Checks that the specified local name and namespace URI matches that of the current element, then reads the current element and returns the contents as a `System.Decimal` object.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceURI">The namespace URI of the element.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to a `System.Decimal`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The method is called with `null` arguments.</exception>
  /// <exception cref="T:System.ArgumentException">The specified local name and namespace URI do not match that of the current element being read.</exception>
  /// <returns>The element content as a `System.Decimal` object.</returns>
  public decimal ReadElementContentAsDecimal(string localName, string namespaceURI);

  /// <summary>Reads the current element and returns the contents as a double-precision floating-point number.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to a double-precision floating-point number.</exception>
  /// <exception cref="T:System.ArgumentNullException">The method is called with `null` arguments.</exception>
  /// <returns>The element content as a double-precision floating-point number.</returns>
  public double ReadElementContentAsDouble();

  /// <summary>Checks that the specified local name and namespace URI matches that of the current element, then reads the current element and returns the contents as a double-precision floating-point number.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceURI">The namespace URI of the element.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to the requested type.</exception>
  /// <exception cref="T:System.ArgumentNullException">The method is called with `null` arguments.</exception>
  /// <exception cref="T:System.ArgumentException">The specified local name and namespace URI do not match that of the current element being read.</exception>
  /// <returns>The element content as a double-precision floating-point number.</returns>
  public double ReadElementContentAsDouble(string localName, string namespaceURI);

  /// <summary>Reads the current element and returns the contents as single-precision floating-point number.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to a single-precision floating-point number.</exception>
  /// <exception cref="T:System.ArgumentNullException">The method is called with `null` arguments.</exception>
  /// <returns>The element content as a single-precision floating point number.</returns>
  public float ReadElementContentAsFloat();

  /// <summary>Checks that the specified local name and namespace URI matches that of the current element, then reads the current element and returns the contents as a single-precision floating-point number.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceURI">The namespace URI of the element.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to a single-precision floating-point number.</exception>
  /// <exception cref="T:System.ArgumentNullException">The method is called with `null` arguments.</exception>
  /// <exception cref="T:System.ArgumentException">The specified local name and namespace URI do not match that of the current element being read.</exception>
  /// <returns>The element content as a single-precision floating point number.</returns>
  public float ReadElementContentAsFloat(string localName, string namespaceURI);

  /// <summary>Reads the current element and returns the contents as a 32-bit signed integer.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to a 32-bit signed integer.</exception>
  /// <returns>The element content as a 32-bit signed integer.</returns>
  public int ReadElementContentAsInt();

  /// <summary>Checks that the specified local name and namespace URI matches that of the current element, then reads the current element and returns the contents as a 32-bit signed integer.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceURI">The namespace URI of the element.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to a 32-bit signed integer.</exception>
  /// <exception cref="T:System.ArgumentNullException">The method is called with `null` arguments.</exception>
  /// <exception cref="T:System.ArgumentException">The specified local name and namespace URI do not match that of the current element being read.</exception>
  /// <returns>The element content as a 32-bit signed integer.</returns>
  public int ReadElementContentAsInt(string localName, string namespaceURI);

  /// <summary>Reads the current element and returns the contents as a 64-bit signed integer.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to a 64-bit signed integer.</exception>
  /// <exception cref="T:System.ArgumentNullException">The method is called with `null` arguments.</exception>
  /// <returns>The element content as a 64-bit signed integer.</returns>
  public long ReadElementContentAsLong();

  /// <summary>Checks that the specified local name and namespace URI matches that of the current element, then reads the current element and returns the contents as a 64-bit signed integer.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceURI">The namespace URI of the element.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to a 64-bit signed integer.</exception>
  /// <exception cref="T:System.ArgumentNullException">The method is called with `null` arguments.</exception>
  /// <exception cref="T:System.ArgumentException">The specified local name and namespace URI do not match that of the current element being read.</exception>
  /// <returns>The element content as a 64-bit signed integer.</returns>
  public long ReadElementContentAsLong(string localName, string namespaceURI);

  /// <summary>Reads the current element and returns the contents as an `System.Object`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to the requested type</exception>
  /// <exception cref="T:System.ArgumentNullException">The method is called with `null` arguments.</exception>
  /// <returns>A boxed common language runtime (CLR) object of the most appropriate type. The `System.Xml.XmlReader.ValueType` property determines the appropriate CLR type. If the content is typed as a list type, this method returns an array of boxed objects of the appropriate type.</returns>
  public object ReadElementContentAsObject();

  /// <summary>Checks that the specified local name and namespace URI matches that of the current element, then reads the current element and returns the contents as an `System.Object`.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceURI">The namespace URI of the element.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to the requested type.</exception>
  /// <exception cref="T:System.ArgumentNullException">The method is called with `null` arguments.</exception>
  /// <exception cref="T:System.ArgumentException">The specified local name and namespace URI do not match that of the current element being read.</exception>
  /// <returns>A boxed common language runtime (CLR) object of the most appropriate type. The `System.Xml.XmlReader.ValueType` property determines the appropriate CLR type. If the content is typed as a list type, this method returns an array of boxed objects of the appropriate type.</returns>
  public object ReadElementContentAsObject(string localName, string namespaceURI);

  /// <summary>Asynchronously reads the current element and returns the contents as an `System.Object`.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlReader` asynchronous method was called without setting the `System.Xml.XmlReaderSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlReaderSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>A boxed common language runtime (CLR) object of the most appropriate type. The `System.Xml.XmlReader.ValueType` property determines the appropriate CLR type. If the content is typed as a list type, this method returns an array of boxed objects of the appropriate type.</returns>
  public Task<object> ReadElementContentAsObjectAsync();

  /// <summary>Reads the current element and returns the contents as a `System.String` object.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to a `System.String` object.</exception>
  /// <exception cref="T:System.ArgumentNullException">The method is called with `null` arguments.</exception>
  /// <returns>The element content as a `System.String` object.</returns>
  public string ReadElementContentAsString();

  /// <summary>Checks that the specified local name and namespace URI matches that of the current element, then reads the current element and returns the contents as a `System.String` object.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceURI">The namespace URI of the element.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on an element. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.Xml.XmlException">The current element contains child elements. -or- The element content cannot be converted to a `System.String` object.</exception>
  /// <exception cref="T:System.ArgumentNullException">The method is called with `null` arguments.</exception>
  /// <exception cref="T:System.ArgumentException">The specified local name and namespace URI do not match that of the current element being read.</exception>
  /// <returns>The element content as a `System.String` object.</returns>
  public string ReadElementContentAsString(string localName, string namespaceURI);

  /// <summary>Asynchronously reads the current element and returns the contents as a `System.String` object.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` asynchronous method was called without setting the `System.Xml.XmlReaderSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlReaderSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The element content as a `System.String` object.</returns>
  public Task<string> ReadElementContentAsStringAsync();

  /// <summary>Reads a text-only element. However, we recommend that you use the `System.Xml.XmlReader.ReadElementContentAsString` method instead, because it provides a more straightforward way to handle this operation.</summary>
  /// <exception cref="T:System.Xml.XmlException">The next content node is not a start tag; or the element found does not contain a simple text value.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The text contained in the element that was read. An empty string if the element is empty.</returns>
  public string ReadElementString();

  /// <summary>Checks that the `System.Xml.XmlReader.Name` property of the element found matches the given string before reading a text-only element. However, we recommend that you use the `System.Xml.XmlReader.ReadElementContentAsString` method instead, because it provides a more straightforward way to handle this operation.</summary>
  /// <param name="name">The name to check.</param>
  /// <exception cref="T:System.Xml.XmlException">If the next content node is not a start tag; if the element `Name` does not match the given argument; or if the element found does not contain a simple text value.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The text contained in the element that was read. An empty string if the element is empty.</returns>
  public string ReadElementString(string name);

  /// <summary>Checks that the `System.Xml.XmlReader.LocalName` and `System.Xml.XmlReader.NamespaceURI` properties of the element found matches the given strings before reading a text-only element. However, we recommend that you use the `System.Xml.XmlReader.ReadElementContentAsString(System.String,System.String)` method instead, because it provides a more straightforward way to handle this operation.</summary>
  /// <param name="localname">The local name to check.</param>
  /// <param name="ns">The namespace URI to check.</param>
  /// <exception cref="T:System.Xml.XmlException">If the next content node is not a start tag; if the element `LocalName` or `NamespaceURI` do not match the given arguments; or if the element found does not contain a simple text value.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The text contained in the element that was read. An empty string if the element is empty.</returns>
  public string ReadElementString(string localname, string ns);

  /// <summary>Checks that the current content node is an end tag and advances the reader to the next node.</summary>
  /// <exception cref="T:System.Xml.XmlException">The current node is not an end tag or if incorrect XML is encountered in the input stream.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void ReadEndElement();

  /// <summary>When overridden in a derived class, reads all the content, including markup, as a string.</summary>
  /// <exception cref="T:System.Xml.XmlException">The XML was not well-formed, or an error occurred while parsing the XML.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>All the XML content, including markup, in the current node. If the current node has no children, an empty string is returned. If the current node is neither an element nor attribute, an empty string is returned.</returns>
  public string ReadInnerXml();

  /// <summary>Asynchronously reads all the content, including markup, as a string.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlReader` asynchronous method was called without setting the `System.Xml.XmlReaderSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlReaderSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>All the XML content, including markup, in the current node. If the current node has no children, an empty string is returned.</returns>
  public Task<string> ReadInnerXmlAsync();

  /// <summary>When overridden in a derived class, reads the content, including markup, representing this node and all its children.</summary>
  /// <exception cref="T:System.Xml.XmlException">The XML was not well-formed, or an error occurred while parsing the XML.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>If the reader is positioned on an element or an attribute node, this method returns all the XML content, including markup, of the current node and all its children; otherwise, it returns an empty string.</returns>
  public string ReadOuterXml();

  /// <summary>Asynchronously reads the content, including markup, representing this node and all its children.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` asynchronous method was called without setting the `System.Xml.XmlReaderSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlReaderSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>If the reader is positioned on an element or an attribute node, this method returns all the XML content, including markup, of the current node and all its children; otherwise, it returns an empty string.</returns>
  public Task<string> ReadOuterXmlAsync();

  /// <summary>Checks that the current node is an element and advances the reader to the next node.</summary>
  /// <exception cref="T:System.Xml.XmlException">Incorrect XML was encountered in the input stream.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void ReadStartElement();

  /// <summary>Checks that the current content node is an element with the given `System.Xml.XmlReader.Name` and advances the reader to the next node.</summary>
  /// <param name="name">The qualified name of the element.</param>
  /// <exception cref="T:System.Xml.XmlException">Incorrect XML was encountered in the input stream. -or- The `System.Xml.XmlReader.Name` of the element does not match the given `name`.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void ReadStartElement(string name);

  /// <summary>Checks that the current content node is an element with the given `System.Xml.XmlReader.LocalName` and `System.Xml.XmlReader.NamespaceURI` and advances the reader to the next node.</summary>
  /// <param name="localname">The local name of the element.</param>
  /// <param name="ns">The namespace URI of the element.</param>
  /// <exception cref="T:System.Xml.XmlException">Incorrect XML was encountered in the input stream. -or- The `System.Xml.XmlReader.LocalName` and `System.Xml.XmlReader.NamespaceURI` properties of the element found do not match the given arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void ReadStartElement(string localname, string ns);

  /// <summary>When overridden in a derived class, reads the contents of an element or text node as a string. However, we recommend that you use the `erload:System.Xml.XmlReader.ReadElementContentAsString` method instead, because it provides a more straightforward way to handle this operation.</summary>
  /// <exception cref="T:System.Xml.XmlException">An error occurred while parsing the XML.</exception>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>The contents of the element or an empty string.</returns>
  public string ReadString();

  /// <summary>Returns a new `XmlReader` instance that can be used to read the current node, and all its descendants.</summary>
  /// <exception cref="T:System.InvalidOperationException">The XML reader isn't positioned on an element when this method is called. -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <returns>A new XML reader instance set to `System.Xml.ReadState.Initial`. Calling the `System.Xml.XmlReader.Read` method positions the new reader on the node that was current before the call to the `System.Xml.XmlReader.ReadSubtree` method.</returns>
  public XmlReader ReadSubtree();

  /// <summary>Advances the `System.Xml.XmlReader` to the next descendant element with the specified qualified name.</summary>
  /// <param name="name">The qualified name of the element you wish to move to.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.ArgumentException">The parameter is an empty string.</exception>
  /// <returns>`true` if a matching descendant element is found; otherwise `false`. If a matching descendant element is not found, the `System.Xml.XmlReader` is positioned on the end tag (`System.Xml.XmlReader.NodeType` is `XmlNodeType.EndElement`) of the element. If the `System.Xml.XmlReader` is not positioned on an element when `System.Xml.XmlReader.ReadToDescendant(System.String)` was called, this method returns `false` and the position of the `System.Xml.XmlReader` is not changed.</returns>
  public bool ReadToDescendant(string name);

  /// <summary>Advances the `System.Xml.XmlReader` to the next descendant element with the specified local name and namespace URI.</summary>
  /// <param name="localName">The local name of the element you wish to move to.</param>
  /// <param name="namespaceURI">The namespace URI of the element you wish to move to.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.ArgumentNullException">Both parameter values are `null`.</exception>
  /// <returns>`true` if a matching descendant element is found; otherwise `false`. If a matching descendant element is not found, the `System.Xml.XmlReader` is positioned on the end tag (`System.Xml.XmlReader.NodeType` is `XmlNodeType.EndElement`) of the element. If the `System.Xml.XmlReader` is not positioned on an element when `System.Xml.XmlReader.ReadToDescendant(System.String,System.String)` was called, this method returns `false` and the position of the `System.Xml.XmlReader` is not changed.</returns>
  public bool ReadToDescendant(string localName, string namespaceURI);

  /// <summary>Reads until an element with the specified qualified name is found.</summary>
  /// <param name="name">The qualified name of the element.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.ArgumentException">The parameter is an empty string.</exception>
  /// <returns>`true` if a matching element is found; otherwise `false` and the `System.Xml.XmlReader` is in an end of file state.</returns>
  public bool ReadToFollowing(string name);

  /// <summary>Reads until an element with the specified local name and namespace URI is found.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceURI">The namespace URI of the element.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.ArgumentNullException">Both parameter values are `null`.</exception>
  /// <returns>`true` if a matching element is found; otherwise `false` and the `System.Xml.XmlReader` is in an end of file state.</returns>
  public bool ReadToFollowing(string localName, string namespaceURI);

  /// <summary>Advances the `XmlReader` to the next sibling element with the specified qualified name.</summary>
  /// <param name="name">The qualified name of the sibling element you wish to move to.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.ArgumentException">The parameter is an empty string.</exception>
  /// <returns>`true` if a matching sibling element is found; otherwise `false`. If a matching sibling element is not found, the `XmlReader` is positioned on the end tag (`System.Xml.XmlReader.NodeType` is `XmlNodeType.EndElement`) of the parent element.</returns>
  public bool ReadToNextSibling(string name);

  /// <summary>Advances the `XmlReader` to the next sibling element with the specified local name and namespace URI.</summary>
  /// <param name="localName">The local name of the sibling element you wish to move to.</param>
  /// <param name="namespaceURI">The namespace URI of the sibling element you wish to move to.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.ArgumentNullException">Both parameter values are `null`.</exception>
  /// <returns>`true` if a matching sibling element is found; otherwise, `false`. If a matching sibling element is not found, the `XmlReader` is positioned on the end tag (`System.Xml.XmlReader.NodeType` is `XmlNodeType.EndElement`) of the parent element.</returns>
  public bool ReadToNextSibling(string localName, string namespaceURI);

  /// <summary>Reads large streams of text embedded in an XML document.</summary>
  /// <param name="buffer">The array of characters that serves as the buffer to which the text contents are written. This value cannot be `null`.</param>
  /// <param name="index">The offset within the buffer where the `System.Xml.XmlReader` can start to copy the results.</param>
  /// <param name="count">The maximum number of characters to copy into the buffer. The actual number of characters copied is returned from this method.</param>
  /// <exception cref="T:System.InvalidOperationException">The current node does not have a value (`System.Xml.XmlReader.HasValue` is `false`). -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` value is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The index into the buffer, or index + count is larger than the allocated buffer size.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XmlReader` implementation does not support this method.</exception>
  /// <exception cref="T:System.Xml.XmlException">The XML data is not well-formed.</exception>
  /// <returns>The number of characters read into the buffer. The value zero is returned when there is no more text content.</returns>
  public int ReadValueChunk(char[] buffer, int index, int count);

  /// <summary>Asynchronously reads large streams of text embedded in an XML document.</summary>
  /// <param name="buffer">The array of characters that serves as the buffer to which the text contents are written. This value cannot be `null`.</param>
  /// <param name="index">The offset within the buffer where the `System.Xml.XmlReader` can start to copy the results.</param>
  /// <param name="count">The maximum number of characters to copy into the buffer. The actual number of characters copied is returned from this method.</param>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlReader` asynchronous method was called without setting the `System.Xml.XmlReaderSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlReaderSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The number of characters read into the buffer. The value zero is returned when there is no more text content.</returns>
  public Task<int> ReadValueChunkAsync(char[] buffer, int index, int count);

  /// <summary>When overridden in a derived class, resolves the entity reference for `EntityReference` nodes.</summary>
  /// <exception cref="T:System.InvalidOperationException">The reader is not positioned on an `EntityReference` node; this implementation of the reader cannot resolve entities (`System.Xml.XmlReader.CanResolveEntity` returns `false`). -or- An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void ResolveEntity();

  /// <summary>Skips the children of the current node.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress."</exception>
  public void Skip();

  /// <summary>Asynchronously skips the children of the current node.</summary>
  /// <exception cref="T:System.InvalidOperationException">An `System.Xml.XmlReader` method was called before a previous asynchronous operation finished. In this case, `System.InvalidOperationException` is thrown with the message "An asynchronous operation is already in progress." -or- An `System.Xml.XmlReader` asynchronous method was called without setting the `System.Xml.XmlReaderSettings.Async` flag to `true`. In this case, `System.InvalidOperationException` is thrown with the message "Set XmlReaderSettings.Async to true if you want to use Async Methods."</exception>
  /// <returns>The current node.</returns>
  public Task SkipAsync();
}
