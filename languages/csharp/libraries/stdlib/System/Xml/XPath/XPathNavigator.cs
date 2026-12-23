using System.Xml.XPath;

/// <summary>Provides a cursor model for navigating and editing XML data.</summary>
public class XPathNavigator : XPathItem {

  /// <summary>When overridden in a derived class, gets the base URI for the current node.</summary>
  /// <returns>The location from which the node was loaded, or `System.String.Empty` if there is no value.</returns>
  public string BaseURI { get; }

  /// <summary>Gets a value that indicates whether the `System.Xml.XPath.XPathNavigator` can edit the underlying XML data.</summary>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` can edit the underlying XML data; otherwise, `false`.</returns>
  public bool CanEdit { get; }

  /// <summary>Gets a value that indicates whether the current node has any attributes.</summary>
  /// <returns>`true` if the current node has attributes; returns `false` if the current node has no attributes, or if the `System.Xml.XPath.XPathNavigator` is not positioned on an element node.</returns>
  public bool HasAttributes { get; }

  /// <summary>Gets a value that indicates whether the current node has any child nodes.</summary>
  /// <returns>`true` if the current node has any child nodes; otherwise, `false`.</returns>
  public bool HasChildren { get; }

  /// <summary>Gets or sets the markup representing the child nodes of the current node.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XPath.XPathNavigator.InnerXml` property cannot be set.</exception>
  /// <returns>A `System.String` that contains the markup of the child nodes of the current node.</returns>
  public string InnerXml { get; set; }

  /// <summary>When overridden in a derived class, gets a value that indicates whether the current node is an empty element without an end element tag.</summary>
  /// <returns>`true` if the current node is an empty element; otherwise, `false`.</returns>
  public bool IsEmptyElement { get; }

  /// <summary>Gets a value that indicates if the current node represents an XPath node.</summary>
  /// <returns>Always returns `true`.</returns>
  public bool IsNode { get; }

  /// <summary>When overridden in a derived class, gets the `System.Xml.XPath.XPathNavigator.Name` of the current node without any namespace prefix.</summary>
  /// <returns>A `System.String` that contains the local name of the current node, or `System.String.Empty` if the current node does not have a name (for example, text or comment nodes).</returns>
  public string LocalName { get; }

  /// <summary>When overridden in a derived class, gets the qualified name of the current node.</summary>
  /// <returns>A `System.String` that contains the qualified `System.Xml.XPath.XPathNavigator.Name` of the current node, or `System.String.Empty` if the current node does not have a name (for example, text or comment nodes).</returns>
  public string Name { get; }

  /// <summary>When overridden in a derived class, gets the namespace URI of the current node.</summary>
  /// <returns>A `System.String` that contains the namespace URI of the current node, or `System.String.Empty` if the current node has no namespace URI.</returns>
  public string NamespaceURI { get; }

  /// <summary>When overridden in a derived class, gets the `System.Xml.XmlNameTable` of the `System.Xml.XPath.XPathNavigator`.</summary>
  /// <returns>An `System.Xml.XmlNameTable` object enabling you to get the atomized version of a `System.String` within the XML document.</returns>
  public XmlNameTable NameTable { get; }

  /// <summary>Gets an `System.Collections.IEqualityComparer` used for equality comparison of `System.Xml.XPath.XPathNavigator` objects.</summary>
  /// <returns>An `System.Collections.IEqualityComparer` used for equality comparison of `System.Xml.XPath.XPathNavigator` objects.</returns>
  public static IEqualityComparer NavigatorComparer { get; }

  /// <summary>When overridden in a derived class, gets the `System.Xml.XPath.XPathNodeType` of the current node.</summary>
  /// <returns>One of the `System.Xml.XPath.XPathNodeType` values representing the current node.</returns>
  public XPathNodeType NodeType { get; }

  /// <summary>Gets or sets the markup representing the opening and closing tags of the current node and its child nodes.</summary>
  /// <returns>A `System.String` that contains the markup representing the opening and closing tags of the current node and its child nodes.</returns>
  public string OuterXml { get; set; }

  /// <summary>When overridden in a derived class, gets the namespace prefix associated with the current node.</summary>
  /// <returns>A `System.String` that contains the namespace prefix associated with the current node.</returns>
  public string Prefix { get; }

  /// <summary>Gets the schema information that has been assigned to the current node as a result of schema validation.</summary>
  /// <returns>An `System.Xml.Schema.IXmlSchemaInfo` object that contains the schema information for the current node.</returns>
  public IXmlSchemaInfo SchemaInfo { get; }

  /// <summary>Gets the current node as a boxed object of the most appropriate .NET type.</summary>
  /// <returns>The current node as a boxed object of the most appropriate .NET type.</returns>
  public object TypedValue { get; }

  /// <summary>Used by `System.Xml.XPath.XPathNavigator` implementations which provide a "virtualized" XML view over a store, to provide access to underlying objects.</summary>
  /// <returns>The default is `null`.</returns>
  public object UnderlyingObject { get; }

  /// <summary>Gets the current node's value as a `System.Boolean`.</summary>
  /// <exception cref="T:System.FormatException">The current node's string value cannot be converted to a `System.Boolean`.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast to `System.Boolean` is not valid.</exception>
  /// <returns>The current node's value as a `System.Boolean`.</returns>
  public bool ValueAsBoolean { get; }

  /// <summary>Gets the current node's value as a `System.DateTime`.</summary>
  /// <exception cref="T:System.FormatException">The current node's string value cannot be converted to a `System.DateTime`.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast to `System.DateTime` is not valid.</exception>
  /// <returns>The current node's value as a `System.DateTime`.</returns>
  public DateTime ValueAsDateTime { get; }

  /// <summary>Gets the current node's value as a `System.Double`.</summary>
  /// <exception cref="T:System.FormatException">The current node's string value cannot be converted to a `System.Double`.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast to `System.Double` is not valid.</exception>
  /// <returns>The current node's value as a `System.Double`.</returns>
  public double ValueAsDouble { get; }

  /// <summary>Gets the current node's value as an `System.Int32`.</summary>
  /// <exception cref="T:System.FormatException">The current node's string value cannot be converted to a `System.Int32`.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast to `System.Int32` is not valid.</exception>
  /// <returns>The current node's value as an `System.Int32`.</returns>
  public int ValueAsInt { get; }

  /// <summary>Gets the current node's value as an `System.Int64`.</summary>
  /// <exception cref="T:System.FormatException">The current node's string value cannot be converted to a `System.Int64`.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast to `System.Int64` is not valid.</exception>
  /// <returns>The current node's value as an `System.Int64`.</returns>
  public long ValueAsLong { get; }

  /// <summary>Gets the .NET `System.Type` of the current node.</summary>
  /// <returns>The .NET `System.Type` of the current node. The default value is `System.String`.</returns>
  public Type ValueType { get; }

  /// <summary>Gets the `xml:lang` scope for the current node.</summary>
  /// <returns>A `System.String` that contains the value of the `xml:lang` scope, or `System.String.Empty` if the current node has no `xml:lang` scope value to return.</returns>
  public string XmlLang { get; }

  /// <summary>Gets the `System.Xml.Schema.XmlSchemaType` information for the current node.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaType` object; default is `null`.</returns>
  public XmlSchemaType XmlType { get; }

  /// <summary>Returns an `System.Xml.XmlWriter` object used to create one or more new child nodes at the end of the list of child nodes of the current node.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current node the `System.Xml.XPath.XPathNavigator` is positioned on is not the root node or an element node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  /// <returns>An `System.Xml.XmlWriter` object used to create new child nodes at the end of the list of child nodes of the current node.</returns>
  public XmlWriter AppendChild();

  /// <summary>Creates a new child node at the end of the list of child nodes of the current node using the XML data string specified.</summary>
  /// <param name="newChild">The XML data string for the new child node.</param>
  /// <exception cref="T:System.ArgumentNullException">The XML data string parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current node the `System.Xml.XPath.XPathNavigator` is positioned on is not the root node or an element node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  /// <exception cref="T:System.Xml.XmlException">The XML data string parameter is not well-formed.</exception>
  public void AppendChild(string newChild);

  /// <summary>Creates a new child node at the end of the list of child nodes of the current node using the XML contents of the `System.Xml.XmlReader` object specified.</summary>
  /// <param name="newChild">An `System.Xml.XmlReader` object positioned on the XML data for the new child node.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Xml.XmlReader` object is in an error state or closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.XmlReader` object parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current node the `System.Xml.XPath.XPathNavigator` is positioned on is not the root node or an element node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  /// <exception cref="T:System.Xml.XmlException">The XML contents of the `System.Xml.XmlReader` object parameter is not well-formed.</exception>
  public void AppendChild(XmlReader newChild);

  /// <summary>Creates a new child node at the end of the list of child nodes of the current node using the nodes in the `System.Xml.XPath.XPathNavigator` specified.</summary>
  /// <param name="newChild">An `System.Xml.XPath.XPathNavigator` object positioned on the node to add as the new child node.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.XPath.XPathNavigator` object parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current node the `System.Xml.XPath.XPathNavigator` is positioned on is not the root node or an element node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  public void AppendChild(XPathNavigator newChild);

  /// <summary>Creates a new child element node at the end of the list of child nodes of the current node using the namespace prefix, local name and namespace URI specified with the value specified.</summary>
  /// <param name="prefix">The namespace prefix of the new child element node (if any).</param>
  /// <param name="localName">The local name of the new child element node (if any).</param>
  /// <param name="namespaceURI">The namespace URI of the new child element node (if any). `System.String.Empty` and `null` are equivalent.</param>
  /// <param name="value">The value of the new child element node. If `System.String.Empty` or `null` are passed, an empty element is created.</param>
  /// <exception cref="T:System.InvalidOperationException">The current node the `System.Xml.XPath.XPathNavigator` is positioned on is not the root node or an element node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  public void AppendChildElement(string prefix, string localName, string namespaceURI, string value);

  /// <summary>Verifies that the XML data in the `System.Xml.XPath.XPathNavigator` conforms to the XML Schema definition language (XSD) schema provided.</summary>
  /// <param name="schemas">The `System.Xml.Schema.XmlSchemaSet` containing the schemas used to validate the XML data contained in the `System.Xml.XPath.XPathNavigator`.</param>
  /// <param name="validationEventHandler">The `System.Xml.Schema.ValidationEventHandler` that receives information about schema validation warnings and errors.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaValidationException">A schema validation error occurred, and no `System.Xml.Schema.ValidationEventHandler` was specified to handle validation errors.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XPath.XPathNavigator` is positioned on a node that is not an element, attribute, or the root node or there is not type information to perform validation.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Xml.XPath.XPathNavigator.CheckValidity(System.Xml.Schema.XmlSchemaSet,System.Xml.Schema.ValidationEventHandler)` method was called with an `System.Xml.Schema.XmlSchemaSet` parameter when the `System.Xml.XPath.XPathNavigator` was not positioned on the root node of the XML data.</exception>
  /// <returns>`true` if no schema validation errors occurred; otherwise, `false`.</returns>
  public bool CheckValidity(XmlSchemaSet schemas, ValidationEventHandler validationEventHandler);

  /// <summary>When overridden in a derived class, creates a new `System.Xml.XPath.XPathNavigator` positioned at the same node as this `System.Xml.XPath.XPathNavigator`.</summary>
  /// <returns>A new `System.Xml.XPath.XPathNavigator` positioned at the same node as this `System.Xml.XPath.XPathNavigator`.</returns>
  public XPathNavigator Clone();

  /// <summary>Compares the position of the current `System.Xml.XPath.XPathNavigator` with the position of the `System.Xml.XPath.XPathNavigator` specified.</summary>
  /// <param name="nav">The `System.Xml.XPath.XPathNavigator` to compare against.</param>
  /// <returns>An `System.Xml.XmlNodeOrder` value representing the comparative position of the two `System.Xml.XPath.XPathNavigator` objects.</returns>
  public XmlNodeOrder ComparePosition(XPathNavigator nav);

  /// <summary>Compiles a string representing an XPath expression and returns an `System.Xml.XPath.XPathExpression` object.</summary>
  /// <param name="xpath">A string representing an XPath expression.</param>
  /// <exception cref="T:System.ArgumentException">The `xpath` parameter contains an XPath expression that is not valid.</exception>
  /// <exception cref="T:System.Xml.XPath.XPathException">The XPath expression is not valid.</exception>
  /// <returns>An `System.Xml.XPath.XPathExpression` object representing the XPath expression.</returns>
  public XPathExpression Compile(string xpath);

  /// <summary>Creates an attribute node on the current element node using the namespace prefix, local name and namespace URI specified with the value specified.</summary>
  /// <param name="prefix">The namespace prefix of the new attribute node (if any).</param>
  /// <param name="localName">The local name of the new attribute node, which can't be `System.String.Empty` or `null`.</param>
  /// <param name="namespaceURI">The namespace URI for the new attribute node (if any).</param>
  /// <param name="value">The value of the new attribute node. If `System.String.Empty` or `null` are passed, an empty attribute node is created.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XPath.XPathNavigator` is not positioned on an element node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  public void CreateAttribute(string prefix, string localName, string namespaceURI, string value);

  /// <summary>Returns an `System.Xml.XmlWriter` object used to create new attributes on the current element.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XPath.XPathNavigator` is not positioned on an element node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  /// <returns>An `System.Xml.XmlWriter` object used to create new attributes on the current element.</returns>
  public XmlWriter CreateAttributes();

  /// <summary>Returns a copy of the `System.Xml.XPath.XPathNavigator`.</summary>
  /// <returns>An `System.Xml.XPath.XPathNavigator` copy of this `System.Xml.XPath.XPathNavigator`.</returns>
  public XPathNavigator CreateNavigator();

  /// <summary>Deletes a range of sibling nodes from the current node to the node specified.</summary>
  /// <param name="lastSiblingToDelete">An `System.Xml.XPath.XPathNavigator` positioned on the last sibling node in the range to delete.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.XPath.XPathNavigator` specified is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  /// <exception cref="T:System.InvalidOperationException">The last node to delete specified is not a valid sibling node of the current node.</exception>
  public void DeleteRange(XPathNavigator lastSiblingToDelete);

  /// <summary>Deletes the current node and its child nodes.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XPath.XPathNavigator` is positioned on a node that cannot be deleted such as the root node or a namespace node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  public void DeleteSelf();

  /// <summary>Evaluates the specified XPath expression and returns the typed result.</summary>
  /// <param name="xpath">A string representing an XPath expression that can be evaluated.</param>
  /// <exception cref="T:System.ArgumentException">The return type of the XPath expression is a node set.</exception>
  /// <exception cref="T:System.Xml.XPath.XPathException">The XPath expression is not valid.</exception>
  /// <returns>The result of the expression (Boolean, number, string, or node set). This maps to `System.Boolean`, `System.Double`, `System.String`, or `System.Xml.XPath.XPathNodeIterator` objects respectively.</returns>
  public object Evaluate(string xpath);

  /// <summary>Evaluates the specified XPath expression and returns the typed result, using the `System.Xml.IXmlNamespaceResolver` object specified to resolve namespace prefixes in the XPath expression.</summary>
  /// <param name="xpath">A string representing an XPath expression that can be evaluated.</param>
  /// <param name="resolver">The `System.Xml.IXmlNamespaceResolver` object used to resolve namespace prefixes in the XPath expression.</param>
  /// <exception cref="T:System.ArgumentException">The return type of the XPath expression is a node set.</exception>
  /// <exception cref="T:System.Xml.XPath.XPathException">The XPath expression is not valid.</exception>
  /// <returns>The result of the expression (Boolean, number, string, or node set). This maps to `System.Boolean`, `System.Double`, `System.String`, or `System.Xml.XPath.XPathNodeIterator` objects respectively.</returns>
  public object Evaluate(string xpath, IXmlNamespaceResolver resolver);

  /// <summary>Evaluates the `System.Xml.XPath.XPathExpression` and returns the typed result.</summary>
  /// <param name="expr">An `System.Xml.XPath.XPathExpression` that can be evaluated.</param>
  /// <exception cref="T:System.ArgumentException">The return type of the XPath expression is a node set.</exception>
  /// <exception cref="T:System.Xml.XPath.XPathException">The XPath expression is not valid.</exception>
  /// <returns>The result of the expression (Boolean, number, string, or node set). This maps to `System.Boolean`, `System.Double`, `System.String`, or `System.Xml.XPath.XPathNodeIterator` objects respectively.</returns>
  public object Evaluate(XPathExpression expr);

  /// <summary>Uses the supplied context to evaluate the `System.Xml.XPath.XPathExpression`, and returns the typed result.</summary>
  /// <param name="expr">An `System.Xml.XPath.XPathExpression` that can be evaluated.</param>
  /// <param name="context">An `System.Xml.XPath.XPathNodeIterator` that points to the selected node set that the evaluation is to be performed on.</param>
  /// <exception cref="T:System.ArgumentException">The return type of the XPath expression is a node set.</exception>
  /// <exception cref="T:System.Xml.XPath.XPathException">The XPath expression is not valid.</exception>
  /// <returns>The result of the expression (Boolean, number, string, or node set). This maps to `System.Boolean`, `System.Double`, `System.String`, or `System.Xml.XPath.XPathNodeIterator` objects respectively.</returns>
  public object Evaluate(XPathExpression expr, XPathNodeIterator context);

  /// <summary>Gets the value of the attribute with the specified local name and namespace URI.</summary>
  /// <param name="localName">The local name of the attribute. `localName` is case-sensitive.</param>
  /// <param name="namespaceURI">The namespace URI of the attribute.</param>
  /// <returns>A `System.String` that contains the value of the specified attribute; `System.String.Empty` if a matching attribute is not found, or if the `System.Xml.XPath.XPathNavigator` is not positioned on an element node.</returns>
  public string GetAttribute(string localName, string namespaceURI);

  /// <summary>Returns the value of the namespace node corresponding to the specified local name.</summary>
  /// <param name="name">The local name of the namespace node.</param>
  /// <returns>A `System.String` that contains the value of the namespace node; `System.String.Empty` if a matching namespace node is not found, or if the `System.Xml.XPath.XPathNavigator` is not positioned on an element node.</returns>
  public string GetNamespace(string name);

  /// <summary>Returns the in-scope namespaces of the current node.</summary>
  /// <param name="scope">An `System.Xml.XmlNamespaceScope` value specifying the namespaces to return.</param>
  /// <returns>An `System.Collections.Generic.IDictionary` collection of namespace names keyed by prefix.</returns>
  public IDictionary<string,string> GetNamespacesInScope(XmlNamespaceScope scope);

  /// <summary>Returns an `System.Xml.XmlWriter` object used to create a new sibling node after the currently selected node.</summary>
  /// <exception cref="T:System.InvalidOperationException">The position of the `System.Xml.XPath.XPathNavigator` does not allow a new sibling node to be inserted after the current node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  /// <returns>An `System.Xml.XmlWriter` object used to create a new sibling node after the currently selected node.</returns>
  public XmlWriter InsertAfter();

  /// <summary>Creates a new sibling node after the currently selected node using the XML string specified.</summary>
  /// <param name="newSibling">The XML data string for the new sibling node.</param>
  /// <exception cref="T:System.ArgumentNullException">The XML string parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The position of the `System.Xml.XPath.XPathNavigator` does not allow a new sibling node to be inserted after the current node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  /// <exception cref="T:System.Xml.XmlException">The XML string parameter is not well-formed.</exception>
  public void InsertAfter(string newSibling);

  /// <summary>Creates a new sibling node after the currently selected node using the XML contents of the `System.Xml.XmlReader` object specified.</summary>
  /// <param name="newSibling">An `System.Xml.XmlReader` object positioned on the XML data for the new sibling node.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Xml.XmlReader` object is in an error state or closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.XmlReader` object parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The position of the `System.Xml.XPath.XPathNavigator` does not allow a new sibling node to be inserted after the current node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  /// <exception cref="T:System.Xml.XmlException">The XML contents of the `System.Xml.XmlReader` object parameter is not well-formed.</exception>
  public void InsertAfter(XmlReader newSibling);

  /// <summary>Creates a new sibling node after the currently selected node using the nodes in the `System.Xml.XPath.XPathNavigator` object specified.</summary>
  /// <param name="newSibling">An `System.Xml.XPath.XPathNavigator` object positioned on the node to add as the new sibling node.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.XPath.XPathNavigator` object parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The position of the `System.Xml.XPath.XPathNavigator` does not allow a new sibling node to be inserted after the current node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  public void InsertAfter(XPathNavigator newSibling);

  /// <summary>Returns an `System.Xml.XmlWriter` object used to create a new sibling node before the currently selected node.</summary>
  /// <exception cref="T:System.InvalidOperationException">The position of the `System.Xml.XPath.XPathNavigator` does not allow a new sibling node to be inserted before the current node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  /// <returns>An `System.Xml.XmlWriter` object used to create a new sibling node before the currently selected node.</returns>
  public XmlWriter InsertBefore();

  /// <summary>Creates a new sibling node before the currently selected node using the XML string specified.</summary>
  /// <param name="newSibling">The XML data string for the new sibling node.</param>
  /// <exception cref="T:System.ArgumentNullException">The XML string parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The position of the `System.Xml.XPath.XPathNavigator` does not allow a new sibling node to be inserted before the current node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  /// <exception cref="T:System.Xml.XmlException">The XML string parameter is not well-formed.</exception>
  public void InsertBefore(string newSibling);

  /// <summary>Creates a new sibling node before the currently selected node using the XML contents of the `System.Xml.XmlReader` object specified.</summary>
  /// <param name="newSibling">An `System.Xml.XmlReader` object positioned on the XML data for the new sibling node.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Xml.XmlReader` object is in an error state or closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.XmlReader` object parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The position of the `System.Xml.XPath.XPathNavigator` does not allow a new sibling node to be inserted before the current node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  /// <exception cref="T:System.Xml.XmlException">The XML contents of the `System.Xml.XmlReader` object parameter is not well-formed.</exception>
  public void InsertBefore(XmlReader newSibling);

  /// <summary>Creates a new sibling node before the currently selected node using the nodes in the `System.Xml.XPath.XPathNavigator` specified.</summary>
  /// <param name="newSibling">An `System.Xml.XPath.XPathNavigator` object positioned on the node to add as the new sibling node.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.XPath.XPathNavigator` object parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The position of the `System.Xml.XPath.XPathNavigator` does not allow a new sibling node to be inserted before the current node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  public void InsertBefore(XPathNavigator newSibling);

  /// <summary>Creates a new sibling element after the current node using the namespace prefix, local name and namespace URI specified, with the value specified.</summary>
  /// <param name="prefix">The namespace prefix of the new child element (if any).</param>
  /// <param name="localName">The local name of the new child element (if any).</param>
  /// <param name="namespaceURI">The namespace URI of the new child element (if any). `System.String.Empty` and `null` are equivalent.</param>
  /// <param name="value">The value of the new child element. If `System.String.Empty` or `null` are passed, an empty element is created.</param>
  /// <exception cref="T:System.InvalidOperationException">The position of the `System.Xml.XPath.XPathNavigator` does not allow a new sibling node to be inserted after the current node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  public void InsertElementAfter(string prefix, string localName, string namespaceURI, string value);

  /// <summary>Creates a new sibling element before the current node using the namespace prefix, local name, and namespace URI specified, with the value specified.</summary>
  /// <param name="prefix">The namespace prefix of the new child element (if any).</param>
  /// <param name="localName">The local name of the new child element (if any).</param>
  /// <param name="namespaceURI">The namespace URI of the new child element (if any). `System.String.Empty` and `null` are equivalent.</param>
  /// <param name="value">The value of the new child element. If `System.String.Empty` or `null` are passed, an empty element is created.</param>
  /// <exception cref="T:System.InvalidOperationException">The position of the `System.Xml.XPath.XPathNavigator` does not allow a new sibling node to be inserted before the current node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  public void InsertElementBefore(string prefix, string localName, string namespaceURI, string value);

  /// <summary>Determines whether the specified `System.Xml.XPath.XPathNavigator` is a descendant of the current `System.Xml.XPath.XPathNavigator`.</summary>
  /// <param name="nav">The `System.Xml.XPath.XPathNavigator` to compare to this `System.Xml.XPath.XPathNavigator`.</param>
  /// <returns>`true` if the specified `System.Xml.XPath.XPathNavigator` is a descendant of the current `System.Xml.XPath.XPathNavigator`; otherwise, `false`.</returns>
  public bool IsDescendant(XPathNavigator nav);

  /// <summary>When overridden in a derived class, determines whether the current `System.Xml.XPath.XPathNavigator` is at the same position as the specified `System.Xml.XPath.XPathNavigator`.</summary>
  /// <param name="other">The `System.Xml.XPath.XPathNavigator` to compare to this `System.Xml.XPath.XPathNavigator`.</param>
  /// <returns>`true` if the two `System.Xml.XPath.XPathNavigator` objects have the same position; otherwise, `false`.</returns>
  public bool IsSamePosition(XPathNavigator other);

  /// <summary>Gets the namespace URI for the specified prefix.</summary>
  /// <param name="prefix">The prefix whose namespace URI you want to resolve. To match the default namespace, pass `System.String.Empty`.</param>
  /// <returns>A `System.String` that contains the namespace URI assigned to the namespace prefix specified; `null` if no namespace URI is assigned to the prefix specified. The `System.String` returned is atomized.</returns>
  public string LookupNamespace(string prefix);

  /// <summary>Gets the prefix declared for the specified namespace URI.</summary>
  /// <param name="namespaceURI">The namespace URI to resolve for the prefix.</param>
  /// <returns>A `System.String` that contains the namespace prefix assigned to the namespace URI specified; otherwise, `System.String.Empty` if no prefix is assigned to the namespace URI specified. The `System.String` returned is atomized.</returns>
  public string LookupPrefix(string namespaceURI);

  /// <summary>Determines whether the current node matches the specified XPath expression.</summary>
  /// <param name="xpath">The XPath expression.</param>
  /// <exception cref="T:System.ArgumentException">The XPath expression cannot be evaluated.</exception>
  /// <exception cref="T:System.Xml.XPath.XPathException">The XPath expression is not valid.</exception>
  /// <returns>`true` if the current node matches the specified XPath expression; otherwise, `false`.</returns>
  public bool Matches(string xpath);

  /// <summary>Determines whether the current node matches the specified `System.Xml.XPath.XPathExpression`.</summary>
  /// <param name="expr">An `System.Xml.XPath.XPathExpression` object containing the compiled XPath expression.</param>
  /// <exception cref="T:System.ArgumentException">The XPath expression cannot be evaluated.</exception>
  /// <exception cref="T:System.Xml.XPath.XPathException">The XPath expression is not valid.</exception>
  /// <returns>`true` if the current node matches the `System.Xml.XPath.XPathExpression`; otherwise, `false`.</returns>
  public bool Matches(XPathExpression expr);

  /// <summary>When overridden in a derived class, moves the `System.Xml.XPath.XPathNavigator` to the same position as the specified `System.Xml.XPath.XPathNavigator`.</summary>
  /// <param name="other">The `System.Xml.XPath.XPathNavigator` positioned on the node that you want to move to.</param>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` is successful moving to the same position as the specified `System.Xml.XPath.XPathNavigator`; otherwise, `false`. If `false`, the position of the `System.Xml.XPath.XPathNavigator` is unchanged.</returns>
  public bool MoveTo(XPathNavigator other);

  /// <summary>Moves the `System.Xml.XPath.XPathNavigator` to the attribute with the matching local name and namespace URI.</summary>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="namespaceURI">The namespace URI of the attribute; `null` for an empty namespace.</param>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` is successful moving to the attribute; otherwise, `false`. If `false`, the position of the `System.Xml.XPath.XPathNavigator` is unchanged.</returns>
  public bool MoveToAttribute(string localName, string namespaceURI);

  /// <summary>Moves the `System.Xml.XPath.XPathNavigator` to the child node with the local name and namespace URI specified.</summary>
  /// <param name="localName">The local name of the child node to move to.</param>
  /// <param name="namespaceURI">The namespace URI of the child node to move to.</param>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` is successful moving to the child node; otherwise, `false`. If `false`, the position of the `System.Xml.XPath.XPathNavigator` is unchanged.</returns>
  public bool MoveToChild(string localName, string namespaceURI);

  /// <summary>Moves the `System.Xml.XPath.XPathNavigator` to the child node of the `System.Xml.XPath.XPathNodeType` specified.</summary>
  /// <param name="type">The `System.Xml.XPath.XPathNodeType` of the child node to move to.</param>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` is successful moving to the child node; otherwise, `false`. If `false`, the position of the `System.Xml.XPath.XPathNavigator` is unchanged.</returns>
  public bool MoveToChild(XPathNodeType type);

  /// <summary>Moves the `System.Xml.XPath.XPathNavigator` to the first sibling node of the current node.</summary>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` is successful moving to the first sibling node of the current node; `false` if there is no first sibling, or if the `System.Xml.XPath.XPathNavigator` is currently positioned on an attribute node. If the `System.Xml.XPath.XPathNavigator` is already positioned on the first sibling, `System.Xml.XPath.XPathNavigator` will return `true` and will not move its position. If `System.Xml.XPath.XPathNavigator.MoveToFirst` returns `false` because there is no first sibling, or if `System.Xml.XPath.XPathNavigator` is currently positioned on an attribute, the position of the `System.Xml.XPath.XPathNavigator` is unchanged.</returns>
  public bool MoveToFirst();

  /// <summary>When overridden in a derived class, moves the `System.Xml.XPath.XPathNavigator` to the first attribute of the current node.</summary>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` is successful moving to the first attribute of the current node; otherwise, `false`. If `false`, the position of the `System.Xml.XPath.XPathNavigator` is unchanged.</returns>
  public bool MoveToFirstAttribute();

  /// <summary>When overridden in a derived class, moves the `System.Xml.XPath.XPathNavigator` to the first child node of the current node.</summary>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` is successful moving to the first child node of the current node; otherwise, `false`. If `false`, the position of the `System.Xml.XPath.XPathNavigator` is unchanged.</returns>
  public bool MoveToFirstChild();

  /// <summary>Moves the `System.Xml.XPath.XPathNavigator` to first namespace node of the current node.</summary>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` is successful moving to the first namespace node; otherwise, `false`. If `false`, the position of the `System.Xml.XPath.XPathNavigator` is unchanged.</returns>
  public bool MoveToFirstNamespace();

  /// <summary>When overridden in a derived class, moves the `System.Xml.XPath.XPathNavigator` to the first namespace node that matches the `System.Xml.XPath.XPathNamespaceScope` specified.</summary>
  /// <param name="namespaceScope">An `System.Xml.XPath.XPathNamespaceScope` value describing the namespace scope.</param>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` is successful moving to the first namespace node; otherwise, `false`. If `false`, the position of the `System.Xml.XPath.XPathNavigator` is unchanged.</returns>
  public bool MoveToFirstNamespace(XPathNamespaceScope namespaceScope);

  /// <summary>Moves the `System.Xml.XPath.XPathNavigator` to the element with the local name and namespace URI specified in document order.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceURI">The namespace URI of the element.</param>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` moved successfully; otherwise, `false`.</returns>
  public bool MoveToFollowing(string localName, string namespaceURI);

  /// <summary>Moves the `System.Xml.XPath.XPathNavigator` to the element with the local name and namespace URI specified, to the boundary specified, in document order.</summary>
  /// <param name="localName">The local name of the element.</param>
  /// <param name="namespaceURI">The namespace URI of the element.</param>
  /// <param name="end">The `System.Xml.XPath.XPathNavigator` object positioned on the element boundary which the current `System.Xml.XPath.XPathNavigator` will not move past while searching for the following element.</param>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` moved successfully; otherwise, `false`.</returns>
  public bool MoveToFollowing(string localName, string namespaceURI, XPathNavigator end);

  /// <summary>Moves the `System.Xml.XPath.XPathNavigator` to the following element of the `System.Xml.XPath.XPathNodeType` specified in document order.</summary>
  /// <param name="type">The `System.Xml.XPath.XPathNodeType` of the element. The `System.Xml.XPath.XPathNodeType` cannot be `System.Xml.XPath.XPathNodeType.Attribute` or `System.Xml.XPath.XPathNodeType.Namespace`.</param>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` moved successfully; otherwise, `false`.</returns>
  public bool MoveToFollowing(XPathNodeType type);

  /// <summary>Moves the `System.Xml.XPath.XPathNavigator` to the following element of the `System.Xml.XPath.XPathNodeType` specified, to the boundary specified, in document order.</summary>
  /// <param name="type">The `System.Xml.XPath.XPathNodeType` of the element. The `System.Xml.XPath.XPathNodeType` cannot be `System.Xml.XPath.XPathNodeType.Attribute` or `System.Xml.XPath.XPathNodeType.Namespace`.</param>
  /// <param name="end">The `System.Xml.XPath.XPathNavigator` object positioned on the element boundary which the current `System.Xml.XPath.XPathNavigator` will not move past while searching for the following element.</param>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` moved successfully; otherwise, `false`.</returns>
  public bool MoveToFollowing(XPathNodeType type, XPathNavigator end);

  /// <summary>When overridden in a derived class, moves to the node that has an attribute of type `ID` whose value matches the specified `System.String`.</summary>
  /// <param name="id">A `System.String` representing the `ID` value of the node to which you want to move.</param>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` is successful moving; otherwise, `false`. If `false`, the position of the navigator is unchanged.</returns>
  public bool MoveToId(string id);

  /// <summary>Moves the `System.Xml.XPath.XPathNavigator` to the namespace node with the specified namespace prefix.</summary>
  /// <param name="name">The namespace prefix of the namespace node.</param>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` is successful moving to the specified namespace; `false` if a matching namespace node was not found, or if the `System.Xml.XPath.XPathNavigator` is not positioned on an element node. If `false`, the position of the `System.Xml.XPath.XPathNavigator` is unchanged.</returns>
  public bool MoveToNamespace(string name);

  /// <summary>When overridden in a derived class, moves the `System.Xml.XPath.XPathNavigator` to the next sibling node of the current node.</summary>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` is successful moving to the next sibling node; otherwise, `false` if there are no more siblings or if the `System.Xml.XPath.XPathNavigator` is currently positioned on an attribute node. If `false`, the position of the `System.Xml.XPath.XPathNavigator` is unchanged.</returns>
  public bool MoveToNext();

  /// <summary>Moves the `System.Xml.XPath.XPathNavigator` to the next sibling node with the local name and namespace URI specified.</summary>
  /// <param name="localName">The local name of the next sibling node to move to.</param>
  /// <param name="namespaceURI">The namespace URI of the next sibling node to move to.</param>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` is successful moving to the next sibling node; `false` if there are no more siblings, or if the `System.Xml.XPath.XPathNavigator` is currently positioned on an attribute node. If `false`, the position of the `System.Xml.XPath.XPathNavigator` is unchanged.</returns>
  public bool MoveToNext(string localName, string namespaceURI);

  /// <summary>Moves the `System.Xml.XPath.XPathNavigator` to the next sibling node of the current node that matches the `System.Xml.XPath.XPathNodeType` specified.</summary>
  /// <param name="type">The `System.Xml.XPath.XPathNodeType` of the sibling node to move to.</param>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` is successful moving to the next sibling node; otherwise, `false` if there are no more siblings or if the `System.Xml.XPath.XPathNavigator` is currently positioned on an attribute node. If `false`, the position of the `System.Xml.XPath.XPathNavigator` is unchanged.</returns>
  public bool MoveToNext(XPathNodeType type);

  /// <summary>When overridden in a derived class, moves the `System.Xml.XPath.XPathNavigator` to the next attribute.</summary>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` is successful moving to the next attribute; `false` if there are no more attributes. If `false`, the position of the `System.Xml.XPath.XPathNavigator` is unchanged.</returns>
  public bool MoveToNextAttribute();

  /// <summary>Moves the `System.Xml.XPath.XPathNavigator` to the next namespace node.</summary>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` is successful moving to the next namespace node; otherwise, `false`. If `false`, the position of the `System.Xml.XPath.XPathNavigator` is unchanged.</returns>
  public bool MoveToNextNamespace();

  /// <summary>When overridden in a derived class, moves the `System.Xml.XPath.XPathNavigator` to the next namespace node matching the `System.Xml.XPath.XPathNamespaceScope` specified.</summary>
  /// <param name="namespaceScope">An `System.Xml.XPath.XPathNamespaceScope` value describing the namespace scope.</param>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` is successful moving to the next namespace node; otherwise, `false`. If `false`, the position of the `System.Xml.XPath.XPathNavigator` is unchanged.</returns>
  public bool MoveToNextNamespace(XPathNamespaceScope namespaceScope);

  /// <summary>When overridden in a derived class, moves the `System.Xml.XPath.XPathNavigator` to the parent node of the current node.</summary>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` is successful moving to the parent node of the current node; otherwise, `false`. If `false`, the position of the `System.Xml.XPath.XPathNavigator` is unchanged.</returns>
  public bool MoveToParent();

  /// <summary>When overridden in a derived class, moves the `System.Xml.XPath.XPathNavigator` to the previous sibling node of the current node.</summary>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` is successful moving to the previous sibling node; otherwise, `false` if there is no previous sibling node or if the `System.Xml.XPath.XPathNavigator` is currently positioned on an attribute node. If `false`, the position of the `System.Xml.XPath.XPathNavigator` is unchanged.</returns>
  public bool MoveToPrevious();

  /// <summary>Moves the `System.Xml.XPath.XPathNavigator` to the root node that the current node belongs to.</summary>
  public void MoveToRoot();

  /// <summary>Returns an `System.Xml.XmlWriter` object used to create a new child node at the beginning of the list of child nodes of the current node.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current node the `System.Xml.XPath.XPathNavigator` is positioned on does not allow a new child node to be prepended.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  /// <returns>An `System.Xml.XmlWriter` object used to create a new child node at the beginning of the list of child nodes of the current node.</returns>
  public XmlWriter PrependChild();

  /// <summary>Creates a new child node at the beginning of the list of child nodes of the current node using the XML string specified.</summary>
  /// <param name="newChild">The XML data string for the new child node.</param>
  /// <exception cref="T:System.ArgumentNullException">The XML string parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current node the `System.Xml.XPath.XPathNavigator` is positioned on does not allow a new child node to be prepended.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  /// <exception cref="T:System.Xml.XmlException">The XML string parameter is not well-formed.</exception>
  public void PrependChild(string newChild);

  /// <summary>Creates a new child node at the beginning of the list of child nodes of the current node using the XML contents of the `System.Xml.XmlReader` object specified.</summary>
  /// <param name="newChild">An `System.Xml.XmlReader` object positioned on the XML data for the new child node.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Xml.XmlReader` object is in an error state or closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.XmlReader` object parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current node the `System.Xml.XPath.XPathNavigator` is positioned on does not allow a new child node to be prepended.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  /// <exception cref="T:System.Xml.XmlException">The XML contents of the `System.Xml.XmlReader` object parameter is not well-formed.</exception>
  public void PrependChild(XmlReader newChild);

  /// <summary>Creates a new child node at the beginning of the list of child nodes of the current node using the nodes in the `System.Xml.XPath.XPathNavigator` object specified.</summary>
  /// <param name="newChild">An `System.Xml.XPath.XPathNavigator` object positioned on the node to add as the new child node.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.XPath.XPathNavigator` object parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current node the `System.Xml.XPath.XPathNavigator` is positioned on does not allow a new child node to be prepended.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  public void PrependChild(XPathNavigator newChild);

  /// <summary>Creates a new child element at the beginning of the list of child nodes of the current node using the namespace prefix, local name, and namespace URI specified with the value specified.</summary>
  /// <param name="prefix">The namespace prefix of the new child element (if any).</param>
  /// <param name="localName">The local name of the new child element (if any).</param>
  /// <param name="namespaceURI">The namespace URI of the new child element (if any). `System.String.Empty` and `null` are equivalent.</param>
  /// <param name="value">The value of the new child element. If `System.String.Empty` or `null` are passed, an empty element is created.</param>
  /// <exception cref="T:System.InvalidOperationException">The current node the `System.Xml.XPath.XPathNavigator` is positioned on does not allow a new child node to be prepended.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  public void PrependChildElement(string prefix, string localName, string namespaceURI, string value);

  /// <summary>Returns an `System.Xml.XmlReader` object that contains the current node and its child nodes.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XPath.XPathNavigator` is not positioned on an element node or the root node.</exception>
  /// <returns>An `System.Xml.XmlReader` object that contains the current node and its child nodes.</returns>
  public XmlReader ReadSubtree();

  /// <summary>Replaces a range of sibling nodes from the current node to the node specified.</summary>
  /// <param name="lastSiblingToReplace">An `System.Xml.XPath.XPathNavigator` positioned on the last sibling node in the range to replace.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.XPath.XPathNavigator` specified is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  /// <exception cref="T:System.InvalidOperationException">The last node to replace specified is not a valid sibling node of the current node.</exception>
  /// <returns>An `System.Xml.XmlWriter` object used to specify the replacement range.</returns>
  public XmlWriter ReplaceRange(XPathNavigator lastSiblingToReplace);

  /// <summary>Replaces the current node with the content of the string specified.</summary>
  /// <param name="newNode">The XML data string for the new node.</param>
  /// <exception cref="T:System.ArgumentNullException">The XML string parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XPath.XPathNavigator` is not positioned on an element, text, processing instruction, or comment node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  /// <exception cref="T:System.Xml.XmlException">The XML string parameter is not well-formed.</exception>
  public void ReplaceSelf(string newNode);

  /// <summary>Replaces the current node with the contents of the `System.Xml.XmlReader` object specified.</summary>
  /// <param name="newNode">An `System.Xml.XmlReader` object positioned on the XML data for the new node.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Xml.XmlReader` object is in an error state or closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.XmlReader` object parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XPath.XPathNavigator` is not positioned on an element, text, processing instruction, or comment node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  /// <exception cref="T:System.Xml.XmlException">The XML contents of the `System.Xml.XmlReader` object parameter is not well-formed.</exception>
  public void ReplaceSelf(XmlReader newNode);

  /// <summary>Replaces the current node with the contents of the `System.Xml.XPath.XPathNavigator` object specified.</summary>
  /// <param name="newNode">An `System.Xml.XPath.XPathNavigator` object positioned on the new node.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.XPath.XPathNavigator` object parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XPath.XPathNavigator` is not positioned on an element, text, processing instruction, or comment node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  /// <exception cref="T:System.Xml.XmlException">The XML contents of the `System.Xml.XPath.XPathNavigator` object parameter is not well-formed.</exception>
  public void ReplaceSelf(XPathNavigator newNode);

  /// <summary>Selects a node set, using the specified XPath expression.</summary>
  /// <param name="xpath">A `System.String` representing an XPath expression.</param>
  /// <exception cref="T:System.ArgumentException">The XPath expression contains an error or its return type is not a node set.</exception>
  /// <exception cref="T:System.Xml.XPath.XPathException">The XPath expression is not valid.</exception>
  /// <returns>An `System.Xml.XPath.XPathNodeIterator` pointing to the selected node set.</returns>
  public XPathNodeIterator Select(string xpath);

  /// <summary>Selects a node set using the specified XPath expression with the `System.Xml.IXmlNamespaceResolver` object specified to resolve namespace prefixes.</summary>
  /// <param name="xpath">A `System.String` representing an XPath expression.</param>
  /// <param name="resolver">The `System.Xml.IXmlNamespaceResolver` object used to resolve namespace prefixes.</param>
  /// <exception cref="T:System.ArgumentException">The XPath expression contains an error or its return type is not a node set.</exception>
  /// <exception cref="T:System.Xml.XPath.XPathException">The XPath expression is not valid.</exception>
  /// <returns>An `System.Xml.XPath.XPathNodeIterator` that points to the selected node set.</returns>
  public XPathNodeIterator Select(string xpath, IXmlNamespaceResolver resolver);

  /// <summary>Selects a node set using the specified `System.Xml.XPath.XPathExpression`.</summary>
  /// <param name="expr">An `System.Xml.XPath.XPathExpression` object containing the compiled XPath query.</param>
  /// <exception cref="T:System.ArgumentException">The XPath expression contains an error or its return type is not a node set.</exception>
  /// <exception cref="T:System.Xml.XPath.XPathException">The XPath expression is not valid.</exception>
  /// <returns>An `System.Xml.XPath.XPathNodeIterator` that points to the selected node set.</returns>
  public XPathNodeIterator Select(XPathExpression expr);

  /// <summary>Selects all the ancestor nodes of the current node that have the specified local name and namespace URI.</summary>
  /// <param name="name">The local name of the ancestor nodes.</param>
  /// <param name="namespaceURI">The namespace URI of the ancestor nodes.</param>
  /// <param name="matchSelf">To include the context node in the selection, `true`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`null` cannot be passed as a parameter.</exception>
  /// <returns>An `System.Xml.XPath.XPathNodeIterator` that contains the selected nodes. The returned nodes are in reverse document order.</returns>
  public XPathNodeIterator SelectAncestors(string name, string namespaceURI, bool matchSelf);

  /// <summary>Selects all the ancestor nodes of the current node that have a matching `System.Xml.XPath.XPathNodeType`.</summary>
  /// <param name="type">The `System.Xml.XPath.XPathNodeType` of the ancestor nodes.</param>
  /// <param name="matchSelf">To include the context node in the selection, `true`; otherwise, `false`.</param>
  /// <returns>An `System.Xml.XPath.XPathNodeIterator` that contains the selected nodes. The returned nodes are in reverse document order.</returns>
  public XPathNodeIterator SelectAncestors(XPathNodeType type, bool matchSelf);

  /// <summary>Selects all the child nodes of the current node that have the local name and namespace URI specified.</summary>
  /// <param name="name">The local name of the child nodes.</param>
  /// <param name="namespaceURI">The namespace URI of the child nodes.</param>
  /// <exception cref="T:System.ArgumentNullException">`null` cannot be passed as a parameter.</exception>
  /// <returns>An `System.Xml.XPath.XPathNodeIterator` that contains the selected nodes.</returns>
  public XPathNodeIterator SelectChildren(string name, string namespaceURI);

  /// <summary>Selects all the child nodes of the current node that have the matching `System.Xml.XPath.XPathNodeType`.</summary>
  /// <param name="type">The `System.Xml.XPath.XPathNodeType` of the child nodes.</param>
  /// <returns>An `System.Xml.XPath.XPathNodeIterator` that contains the selected nodes.</returns>
  public XPathNodeIterator SelectChildren(XPathNodeType type);

  /// <summary>Selects all the descendant nodes of the current node with the local name and namespace URI specified.</summary>
  /// <param name="name">The local name of the descendant nodes.</param>
  /// <param name="namespaceURI">The namespace URI of the descendant nodes.</param>
  /// <param name="matchSelf">`true` to include the context node in the selection; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`null` cannot be passed as a parameter.</exception>
  /// <returns>An `System.Xml.XPath.XPathNodeIterator` that contains the selected nodes.</returns>
  public XPathNodeIterator SelectDescendants(string name, string namespaceURI, bool matchSelf);

  /// <summary>Selects all the descendant nodes of the current node that have a matching `System.Xml.XPath.XPathNodeType`.</summary>
  /// <param name="type">The `System.Xml.XPath.XPathNodeType` of the descendant nodes.</param>
  /// <param name="matchSelf">`true` to include the context node in the selection; otherwise, `false`.</param>
  /// <returns>An `System.Xml.XPath.XPathNodeIterator` that contains the selected nodes.</returns>
  public XPathNodeIterator SelectDescendants(XPathNodeType type, bool matchSelf);

  /// <summary>Selects a single node in the `System.Xml.XPath.XPathNavigator` using the specified XPath query.</summary>
  /// <param name="xpath">A `System.String` representing an XPath expression.</param>
  /// <exception cref="T:System.ArgumentException">An error was encountered in the XPath query or the return type of the XPath expression is not a node.</exception>
  /// <exception cref="T:System.Xml.XPath.XPathException">The XPath query is not valid.</exception>
  /// <returns>An `System.Xml.XPath.XPathNavigator` object that contains the first matching node for the XPath query specified; otherwise, `null` if there are no query results.</returns>
  public XPathNavigator SelectSingleNode(string xpath);

  /// <summary>Selects a single node in the `System.Xml.XPath.XPathNavigator` object using the specified XPath query with the `System.Xml.IXmlNamespaceResolver` object specified to resolve namespace prefixes.</summary>
  /// <param name="xpath">A `System.String` representing an XPath expression.</param>
  /// <param name="resolver">The `System.Xml.IXmlNamespaceResolver` object used to resolve namespace prefixes in the XPath query.</param>
  /// <exception cref="T:System.ArgumentException">An error was encountered in the XPath query or the return type of the XPath expression is not a node.</exception>
  /// <exception cref="T:System.Xml.XPath.XPathException">The XPath query is not valid.</exception>
  /// <returns>An `System.Xml.XPath.XPathNavigator` object that contains the first matching node for the XPath query specified; otherwise `null` if there are no query results.</returns>
  public XPathNavigator SelectSingleNode(string xpath, IXmlNamespaceResolver resolver);

  /// <summary>Selects a single node in the `System.Xml.XPath.XPathNavigator` using the specified `System.Xml.XPath.XPathExpression` object.</summary>
  /// <param name="expression">An `System.Xml.XPath.XPathExpression` object containing the compiled XPath query.</param>
  /// <exception cref="T:System.ArgumentException">An error was encountered in the XPath query or the return type of the XPath expression is not a node.</exception>
  /// <exception cref="T:System.Xml.XPath.XPathException">The XPath query is not valid.</exception>
  /// <returns>An `System.Xml.XPath.XPathNavigator` object that contains the first matching node for the XPath query specified; otherwise `null` if there are no query results.</returns>
  public XPathNavigator SelectSingleNode(XPathExpression expression);

  /// <summary>Sets the typed value of the current node.</summary>
  /// <param name="typedValue">The new typed value of the node.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Xml.XPath.XPathNavigator` does not support the type of the object specified.</exception>
  /// <exception cref="T:System.ArgumentNullException">The value specified cannot be `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XPath.XPathNavigator` is not positioned on an element or attribute node.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  public void SetTypedValue(object typedValue);

  /// <summary>Sets the value of the current node.</summary>
  /// <param name="value">The new value of the node.</param>
  /// <exception cref="T:System.ArgumentNullException">The value parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XPath.XPathNavigator` is positioned on the root node, a namespace node, or the specified value is invalid.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Xml.XPath.XPathNavigator` does not support editing.</exception>
  public void SetValue(string value);

  /// <summary>Gets the text value of the current node.</summary>
  /// <returns>A `string` that contains the text value of the current node.</returns>
  public string ToString();

  /// <summary>Gets the current node's value as the `System.Type` specified, using the `System.Xml.IXmlNamespaceResolver` object specified to resolve namespace prefixes.</summary>
  /// <param name="returnType">The `System.Type` to return the current node's value as.</param>
  /// <param name="nsResolver">The `System.Xml.IXmlNamespaceResolver` object used to resolve namespace prefixes.</param>
  /// <exception cref="T:System.FormatException">The current node's value is not in the correct format for the target type.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast is not valid.</exception>
  /// <returns>The value of the current node as the `System.Type` requested.</returns>
  public object ValueAs(Type returnType, IXmlNamespaceResolver nsResolver);

  /// <summary>Streams the current node and its child nodes to the `System.Xml.XmlWriter` object specified.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` object to stream to.</param>
  public void WriteSubtree(XmlWriter writer);
}
