using System.Xml;

/// <summary>Represents an XML document. You can use this class to load, validate, edit, add, and position XML in a document.</summary>
public class XmlDocument : XmlNode {

  /// <summary>Gets the base URI of the current node.</summary>
  /// <returns>The location from which the node was loaded.</returns>
  public string BaseURI { get; }

  /// <summary>Gets the root `System.Xml.XmlElement` for the document.</summary>
  /// <returns>The `XmlElement` that represents the root of the XML document tree. If no root exists, `null` is returned.</returns>
  public XmlElement DocumentElement { get; }

  /// <summary>Gets the node containing the DOCTYPE declaration.</summary>
  /// <returns>The `System.Xml.XmlNode` containing the DocumentType (DOCTYPE declaration).</returns>
  public XmlDocumentType DocumentType { get; }

  /// <summary>Gets the `System.Xml.XmlImplementation` object for the current document.</summary>
  /// <returns>The `XmlImplementation` object for the current document.</returns>
  public XmlImplementation Implementation { get; }

  /// <summary>Throws an `System.InvalidOperationException` in all cases.</summary>
  /// <exception cref="T:System.InvalidOperationException">In all cases.</exception>
  /// <returns>The values of the node and all its child nodes.</returns>
  public string InnerText { set; }

  /// <summary>Gets or sets the markup representing the children of the current node.</summary>
  /// <exception cref="T:System.Xml.XmlException">The XML specified when setting this property is not well-formed.</exception>
  /// <returns>The markup of the children of the current node.</returns>
  public string InnerXml { get; set; }

  /// <summary>Gets a value indicating whether the current node is read-only.</summary>
  /// <returns>`true` if the current node is read-only; otherwise `false`. `XmlDocument` nodes always return `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets the local name of the node.</summary>
  /// <returns>For `XmlDocument` nodes, the local name is #document.</returns>
  public string LocalName { get; }

  /// <summary>Gets the qualified name of the node.</summary>
  /// <returns>For `XmlDocument` nodes, the name is #document.</returns>
  public string Name { get; }

  /// <summary>Gets the `System.Xml.XmlNameTable` associated with this implementation.</summary>
  /// <returns>An `XmlNameTable` enabling you to get the atomized version of a string within the document.</returns>
  public XmlNameTable NameTable { get; }

  /// <summary>Gets the type of the current node.</summary>
  /// <returns>The node type. For `XmlDocument` nodes, this value is XmlNodeType.Document.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets the `System.Xml.XmlDocument` to which the current node belongs.</summary>
  /// <returns>For `XmlDocument` nodes (`System.Xml.XmlDocument.NodeType` equals XmlNodeType.Document), this property always returns `null`.</returns>
  public XmlDocument OwnerDocument { get; }

  /// <summary>Gets the parent node of this node (for nodes that can have parents).</summary>
  /// <returns>Always returns `null`.</returns>
  public XmlNode ParentNode { get; }

  /// <summary>Gets or sets a value indicating whether to preserve white space in element content.</summary>
  /// <returns>`true` to preserve white space; otherwise `false`. The default is `false`.</returns>
  public bool PreserveWhitespace { get; set; }

  /// <summary>Returns the Post-Schema-Validation-Infoset (PSVI) of the node.</summary>
  /// <returns>The `System.Xml.Schema.IXmlSchemaInfo` object representing the PSVI of the node.</returns>
  public IXmlSchemaInfo SchemaInfo { get; }

  /// <summary>Gets or sets the `System.Xml.Schema.XmlSchemaSet` object associated with this `System.Xml.XmlDocument`.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaSet` object containing the XML Schema Definition Language (XSD) schemas associated with this `System.Xml.XmlDocument`; otherwise, an empty `System.Xml.Schema.XmlSchemaSet` object.</returns>
  public XmlSchemaSet Schemas { get; set; }

  /// <summary>Sets the `System.Xml.XmlResolver` to use for resolving external resources.</summary>
  /// <exception cref="T:System.Xml.XmlException">This property is set to `null` and an external DTD or entity is encountered.</exception>
  /// <returns>The `XmlResolver` to use. In version 1.1 of the.NET Framework, the caller must be fully trusted in order to specify an `XmlResolver`.</returns>
  public XmlResolver XmlResolver { set; }

  /// <summary>Occurs when the `System.Xml.XmlNode.Value` of a node belonging to this document has been changed.</summary>
  public event XmlNodeChangedEventHandler NodeChanged;

  /// <summary>Occurs when the `System.Xml.XmlNode.Value` of a node belonging to this document is about to be changed.</summary>
  public event XmlNodeChangedEventHandler NodeChanging;

  /// <summary>Occurs when a node belonging to this document has been inserted into another node.</summary>
  public event XmlNodeChangedEventHandler NodeInserted;

  /// <summary>Occurs when a node belonging to this document is about to be inserted into another node.</summary>
  public event XmlNodeChangedEventHandler NodeInserting;

  /// <summary>Occurs when a node belonging to this document has been removed from its parent.</summary>
  public event XmlNodeChangedEventHandler NodeRemoved;

  /// <summary>Occurs when a node belonging to this document is about to be removed from the document.</summary>
  public event XmlNodeChangedEventHandler NodeRemoving;

  /// <summary>Initializes a new instance of the `System.Xml.XmlDocument` class.</summary>
  public XmlDocument();

  /// <summary>Initializes a new instance of the `XmlDocument` class with the specified `System.Xml.XmlNameTable`.</summary>
  /// <param name="nt">The `XmlNameTable` to use.</param>
  public XmlDocument(XmlNameTable nt);

  /// <summary>Creates a duplicate of this node.</summary>
  /// <param name="deep">`true` to recursively clone the subtree under the specified node; `false` to clone only the node itself.</param>
  /// <returns>The cloned `XmlDocument` node.</returns>
  public XmlNode CloneNode(bool deep);

  /// <summary>Creates an `System.Xml.XmlAttribute` with the specified `System.Xml.XmlDocument.Name`.</summary>
  /// <param name="name">The qualified name of the attribute. If the name contains a colon, the `System.Xml.XmlNode.Prefix` property reflects the part of the name preceding the first colon and the `System.Xml.XmlDocument.LocalName` property reflects the part of the name following the first colon. The `System.Xml.XmlNode.NamespaceURI` remains empty unless the prefix is a recognized built-in prefix such as xmlns. In this case `NamespaceURI` has a value of `http://www.w3.org/2000/xmlns/`.</param>
  /// <returns>The new `XmlAttribute`.</returns>
  public XmlAttribute CreateAttribute(string name);

  /// <summary>Creates an `System.Xml.XmlAttribute` with the specified qualified name and `System.Xml.XmlNode.NamespaceURI`.</summary>
  /// <param name="qualifiedName">The qualified name of the attribute. If the name contains a colon then the `System.Xml.XmlNode.Prefix` property will reflect the part of the name preceding the colon and the `System.Xml.XmlDocument.LocalName` property will reflect the part of the name after the colon.</param>
  /// <param name="namespaceURI">The namespaceURI of the attribute. If the qualified name includes a prefix of xmlns, then this parameter must be `http://www.w3.org/2000/xmlns/`.</param>
  /// <returns>The new `XmlAttribute`.</returns>
  public XmlAttribute CreateAttribute(string qualifiedName, string namespaceURI);

  /// <summary>Creates an `System.Xml.XmlAttribute` with the specified `System.Xml.XmlNode.Prefix`, `System.Xml.XmlDocument.LocalName`, and `System.Xml.XmlNode.NamespaceURI`.</summary>
  /// <param name="prefix">The prefix of the attribute (if any). String.Empty and `null` are equivalent.</param>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="namespaceURI">The namespace URI of the attribute (if any). String.Empty and `null` are equivalent. If `prefix` is xmlns, then this parameter must be `http://www.w3.org/2000/xmlns/`; otherwise an exception is thrown.</param>
  /// <returns>The new `XmlAttribute`.</returns>
  public XmlAttribute CreateAttribute(string prefix, string localName, string namespaceURI);

  /// <summary>Creates an `System.Xml.XmlCDataSection` containing the specified data.</summary>
  /// <param name="data">The content of the new `XmlCDataSection`.</param>
  /// <returns>The new `XmlCDataSection`.</returns>
  public XmlCDataSection CreateCDataSection(string data);

  /// <summary>Creates an `System.Xml.XmlComment` containing the specified data.</summary>
  /// <param name="data">The content of the new `XmlComment`.</param>
  /// <returns>The new `XmlComment`.</returns>
  public XmlComment CreateComment(string data);

  /// <summary>Creates an `System.Xml.XmlDocumentFragment`.</summary>
  /// <returns>The new `XmlDocumentFragment`.</returns>
  public XmlDocumentFragment CreateDocumentFragment();

  /// <summary>Returns a new `System.Xml.XmlDocumentType` object.</summary>
  /// <param name="name">Name of the document type.</param>
  /// <param name="publicId">The public identifier of the document type or `null`. You can specify a public URI and also a system identifier to identify the location of the external DTD subset.</param>
  /// <param name="systemId">The system identifier of the document type or `null`. Specifies the URL of the file location for the external DTD subset.</param>
  /// <param name="internalSubset">The DTD internal subset of the document type or `null`.</param>
  /// <returns>The new `XmlDocumentType`.</returns>
  public XmlDocumentType CreateDocumentType(string name, string publicId, string systemId, string internalSubset);

  /// <summary>Creates an element with the specified name.</summary>
  /// <param name="name">The qualified name of the element. If the name contains a colon then the `System.Xml.XmlNode.Prefix` property reflects the part of the name preceding the colon and the `System.Xml.XmlDocument.LocalName` property reflects the part of the name after the colon. The qualified name cannot include a prefix of 'xmlns'.</param>
  /// <returns>The new `XmlElement`.</returns>
  public XmlElement CreateElement(string name);

  /// <summary>Creates an `System.Xml.XmlElement` with the qualified name and `System.Xml.XmlNode.NamespaceURI`.</summary>
  /// <param name="qualifiedName">The qualified name of the element. If the name contains a colon then the `System.Xml.XmlNode.Prefix` property will reflect the part of the name preceding the colon and the `System.Xml.XmlDocument.LocalName` property will reflect the part of the name after the colon. The qualified name cannot include a prefix of 'xmlns'.</param>
  /// <param name="namespaceURI">The namespace URI of the element.</param>
  /// <returns>The new `XmlElement`.</returns>
  public XmlElement CreateElement(string qualifiedName, string namespaceURI);

  /// <summary>Creates an element with the specified `System.Xml.XmlNode.Prefix`, `System.Xml.XmlDocument.LocalName`, and `System.Xml.XmlNode.NamespaceURI`.</summary>
  /// <param name="prefix">The prefix of the new element (if any). String.Empty and `null` are equivalent.</param>
  /// <param name="localName">The local name of the new element.</param>
  /// <param name="namespaceURI">The namespace URI of the new element (if any). String.Empty and `null` are equivalent.</param>
  /// <returns>The new `System.Xml.XmlElement`.</returns>
  public XmlElement CreateElement(string prefix, string localName, string namespaceURI);

  /// <summary>Creates an `System.Xml.XmlEntityReference` with the specified name.</summary>
  /// <param name="name">The name of the entity reference.</param>
  /// <exception cref="T:System.ArgumentException">The name is invalid (for example, names starting with'#' are invalid.)</exception>
  /// <returns>The new `XmlEntityReference`.</returns>
  public XmlEntityReference CreateEntityReference(string name);

  /// <summary>Creates a new `System.Xml.XPath.XPathNavigator` object for navigating this document.</summary>
  /// <returns>An `System.Xml.XPath.XPathNavigator` object.</returns>
  public XPathNavigator CreateNavigator();

  /// <summary>Creates an `System.Xml.XmlNode` with the specified node type, `System.Xml.XmlDocument.Name`, and `System.Xml.XmlNode.NamespaceURI`.</summary>
  /// <param name="nodeTypeString">String version of the `System.Xml.XmlNodeType` of the new node. This parameter must be one of the values listed in the table below.</param>
  /// <param name="name">The qualified name of the new node. If the name contains a colon, it is parsed into `System.Xml.XmlNode.Prefix` and `System.Xml.XmlDocument.LocalName` components.</param>
  /// <param name="namespaceURI">The namespace URI of the new node.</param>
  /// <exception cref="T:System.ArgumentException">The name was not provided and the `XmlNodeType` requires a name; or `nodeTypeString` is not one of the strings listed below.</exception>
  /// <returns>The new `XmlNode`.</returns>
  public XmlNode CreateNode(string nodeTypeString, string name, string namespaceURI);

  /// <summary>Creates an `System.Xml.XmlNode` with the specified `System.Xml.XmlNodeType`, `System.Xml.XmlDocument.Name`, and `System.Xml.XmlNode.NamespaceURI`.</summary>
  /// <param name="type">The `XmlNodeType` of the new node.</param>
  /// <param name="name">The qualified name of the new node. If the name contains a colon then it is parsed into `System.Xml.XmlNode.Prefix` and `System.Xml.XmlDocument.LocalName` components.</param>
  /// <param name="namespaceURI">The namespace URI of the new node.</param>
  /// <exception cref="T:System.ArgumentException">The name was not provided and the `XmlNodeType` requires a name.</exception>
  /// <returns>The new `XmlNode`.</returns>
  public XmlNode CreateNode(XmlNodeType type, string name, string namespaceURI);

  /// <summary>Creates a `System.Xml.XmlNode` with the specified `System.Xml.XmlNodeType`, `System.Xml.XmlNode.Prefix`, `System.Xml.XmlDocument.Name`, and `System.Xml.XmlNode.NamespaceURI`.</summary>
  /// <param name="type">The `XmlNodeType` of the new node.</param>
  /// <param name="prefix">The prefix of the new node.</param>
  /// <param name="name">The local name of the new node.</param>
  /// <param name="namespaceURI">The namespace URI of the new node.</param>
  /// <exception cref="T:System.ArgumentException">The name was not provided and the `XmlNodeType` requires a name.</exception>
  /// <returns>The new `XmlNode`.</returns>
  public XmlNode CreateNode(XmlNodeType type, string prefix, string name, string namespaceURI);

  /// <summary>Creates an `System.Xml.XmlProcessingInstruction` with the specified name and data.</summary>
  /// <param name="target">The name of the processing instruction.</param>
  /// <param name="data">The data for the processing instruction.</param>
  /// <returns>The new `XmlProcessingInstruction`.</returns>
  public XmlProcessingInstruction CreateProcessingInstruction(string target, string data);

  /// <summary>Creates an `System.Xml.XmlSignificantWhitespace` node.</summary>
  /// <param name="text">The string must contain only the following characters &amp;#20; &amp;#10; &amp;#13; and &amp;#9;.</param>
  /// <returns>A new `XmlSignificantWhitespace` node.</returns>
  public XmlSignificantWhitespace CreateSignificantWhitespace(string text);

  /// <summary>Creates an `System.Xml.XmlText` with the specified text.</summary>
  /// <param name="text">The text for the Text node.</param>
  /// <returns>The new `XmlText` node.</returns>
  public XmlText CreateTextNode(string text);

  /// <summary>Creates an `System.Xml.XmlWhitespace` node.</summary>
  /// <param name="text">The string must contain only the following characters &amp;#20; &amp;#10; &amp;#13; and &amp;#9;.</param>
  /// <returns>A new `XmlWhitespace` node.</returns>
  public XmlWhitespace CreateWhitespace(string text);

  /// <summary>Creates an `System.Xml.XmlDeclaration` node with the specified values.</summary>
  /// <param name="version">The version must be "1.0".</param>
  /// <param name="encoding">The value of the encoding attribute. This is the encoding that is used when you save the `System.Xml.XmlDocument` to a file or a stream; therefore, it must be set to a string supported by the `System.Text.Encoding` class, otherwise `System.Xml.XmlDocument.Save(System.String)` fails. If this is `null` or String.Empty, the `Save` method does not write an encoding attribute on the XML declaration and therefore the default encoding, UTF-8, is used. Note: If the `XmlDocument` is saved to either a `System.IO.TextWriter` or an `System.Xml.XmlTextWriter`, this encoding value is discarded. Instead, the encoding of the `TextWriter` or the `XmlTextWriter` is used. This ensures that the XML written out can be read back using the correct encoding.</param>
  /// <param name="standalone">The value must be either "yes" or "no". If this is `null` or String.Empty, the `Save` method does not write a standalone attribute on the XML declaration.</param>
  /// <exception cref="T:System.ArgumentException">The values of `version` or `standalone` are something other than the ones specified above.</exception>
  /// <returns>The new `XmlDeclaration` node.</returns>
  public XmlDeclaration CreateXmlDeclaration(string version, string encoding, string standalone);

  /// <summary>Gets the `System.Xml.XmlElement` with the specified ID.</summary>
  /// <param name="elementId">The attribute ID to match.</param>
  /// <returns>The `XmlElement` with the matching ID or `null` if no matching element is found.</returns>
  public XmlElement GetElementById(string elementId);

  /// <summary>Returns an `System.Xml.XmlNodeList` containing a list of all descendant elements that match the specified `System.Xml.XmlDocument.Name`.</summary>
  /// <param name="name">The qualified name to match. It is matched against the `Name` property of the matching node. The special value "*" matches all tags.</param>
  /// <returns>An `System.Xml.XmlNodeList` containing a list of all matching nodes. If no nodes match `name`, the returned collection will be empty.</returns>
  public XmlNodeList GetElementsByTagName(string name);

  /// <summary>Returns an `System.Xml.XmlNodeList` containing a list of all descendant elements that match the specified `System.Xml.XmlDocument.LocalName` and `System.Xml.XmlNode.NamespaceURI`.</summary>
  /// <param name="localName">The LocalName to match. The special value "*" matches all tags.</param>
  /// <param name="namespaceURI">NamespaceURI to match.</param>
  /// <returns>An `System.Xml.XmlNodeList` containing a list of all matching nodes. If no nodes match the specified `localName` and `namespaceURI`, the returned collection will be empty.</returns>
  public XmlNodeList GetElementsByTagName(string localName, string namespaceURI);

  /// <summary>Imports a node from another document to the current document.</summary>
  /// <param name="node">The node being imported.</param>
  /// <param name="deep">`true` to perform a deep clone; otherwise, `false`.</param>
  /// <exception cref="T:System.InvalidOperationException">The node type can't be imported.</exception>
  /// <returns>The imported `System.Xml.XmlNode`.</returns>
  public XmlNode ImportNode(XmlNode node, bool deep);

  /// <summary>Loads the XML document from the specified stream.</summary>
  /// <param name="inStream">The stream containing the XML document to load.</param>
  /// <exception cref="T:System.Xml.XmlException">There is a load or parse error in the XML. In this case, a `System.IO.FileNotFoundException` is raised.</exception>
  public void Load(Stream inStream);

  /// <summary>Loads the XML document from the specified `System.IO.TextReader`.</summary>
  /// <param name="txtReader">The `TextReader` used to feed the XML data into the document.</param>
  /// <exception cref="T:System.Xml.XmlException">There is a load or parse error in the XML. In this case, the document remains empty.</exception>
  public void Load(TextReader txtReader);

  /// <summary>Loads the XML document from the specified URL.</summary>
  /// <param name="filename">URL for the file containing the XML document to load. The URL can be either a local file or an HTTP URL (a Web address).</param>
  /// <exception cref="T:System.Xml.XmlException">There is a load or parse error in the XML. In this case, a `System.IO.FileNotFoundException` is raised.</exception>
  /// <exception cref="T:System.ArgumentException">`filename` is a zero-length string, contains only white space, or contains one or more invalid characters as defined by `System.IO.Path.InvalidPathChars`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`filename` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`filename` specified a file that is read-only. -or- This operation is not supported on the current platform. -or- `filename` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified in `filename` was not found.</exception>
  /// <exception cref="T:System.NotSupportedException">`filename` is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public void Load(string filename);

  /// <summary>Loads the XML document from the specified `System.Xml.XmlReader`.</summary>
  /// <param name="reader">The `XmlReader` used to feed the XML data into the document.</param>
  /// <exception cref="T:System.Xml.XmlException">There is a load or parse error in the XML. In this case, the document remains empty.</exception>
  public void Load(XmlReader reader);

  /// <summary>Loads the XML document from the specified string.</summary>
  /// <param name="xml">String containing the XML document to load.</param>
  /// <exception cref="T:System.Xml.XmlException">There is a load or parse error in the XML. In this case, the document remains empty.</exception>
  public void LoadXml(string xml);

  /// <summary>Creates an `System.Xml.XmlNode` object based on the information in the `System.Xml.XmlReader`. The reader must be positioned on a node or attribute.</summary>
  /// <param name="reader">The XML source.</param>
  /// <exception cref="T:System.NullReferenceException">The reader is positioned on a node type that does not translate to a valid DOM node (for example, EndElement or EndEntity).</exception>
  /// <returns>The new `XmlNode` or `null` if no more nodes exist.</returns>
  public XmlNode ReadNode(XmlReader reader);

  /// <summary>Saves the XML document to the specified stream.</summary>
  /// <param name="outStream">The stream to which you want to save.</param>
  /// <exception cref="T:System.Xml.XmlException">The operation would not result in a well formed XML document (for example, no document element or duplicate XML declarations).</exception>
  public void Save(Stream outStream);

  /// <summary>Saves the XML document to the specified `System.IO.TextWriter`.</summary>
  /// <param name="writer">The `TextWriter` to which you want to save.</param>
  /// <exception cref="T:System.Xml.XmlException">The operation would not result in a well formed XML document (for example, no document element or duplicate XML declarations).</exception>
  public void Save(TextWriter writer);

  /// <summary>Saves the XML document to the specified file. If the specified file exists, this method overwrites it.</summary>
  /// <param name="filename">The location of the file where you want to save the document.</param>
  /// <exception cref="T:System.Xml.XmlException">The operation would not result in a well formed XML document (for example, no document element or duplicate XML declarations).</exception>
  public void Save(string filename);

  /// <summary>Saves the XML document to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  /// <exception cref="T:System.Xml.XmlException">The operation would not result in a well formed XML document (for example, no document element or duplicate XML declarations).</exception>
  public void Save(XmlWriter w);

  /// <summary>Validates the `System.Xml.XmlDocument` against the XML Schema Definition Language (XSD) schemas contained in the `System.Xml.XmlDocument.Schemas` property.</summary>
  /// <param name="validationEventHandler">The `System.Xml.Schema.ValidationEventHandler` object that receives information about schema validation warnings and errors.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">A schema validation event occurred and no `System.Xml.Schema.ValidationEventHandler` object was specified.</exception>
  public void Validate(ValidationEventHandler validationEventHandler);

  /// <summary>Validates the `System.Xml.XmlNode` object specified against the XML Schema Definition Language (XSD) schemas in the `System.Xml.XmlDocument.Schemas` property.</summary>
  /// <param name="validationEventHandler">The `System.Xml.Schema.ValidationEventHandler` object that receives information about schema validation warnings and errors.</param>
  /// <param name="nodeToValidate">The `System.Xml.XmlNode` object created from an `System.Xml.XmlDocument` to validate.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Xml.XmlNode` object parameter was not created from an `System.Xml.XmlDocument`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlNode` object parameter is not an element, attribute, document fragment, or the root node.</exception>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">A schema validation event occurred and no `System.Xml.Schema.ValidationEventHandler` object was specified.</exception>
  public void Validate(ValidationEventHandler validationEventHandler, XmlNode nodeToValidate);

  /// <summary>Saves all the children of the `XmlDocument` node to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="xw">The `XmlWriter` to which you want to save.</param>
  public void WriteContentTo(XmlWriter xw);

  /// <summary>Saves the `XmlDocument` node to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteTo(XmlWriter w);
}
