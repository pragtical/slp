using System.Xml;

/// <summary>Represents a single node in the XML document.</summary>
public class XmlNode {

  /// <summary>Gets an `System.Xml.XmlAttributeCollection` containing the attributes of this node.</summary>
  /// <returns>An `XmlAttributeCollection` containing the attributes of the node. If the node is of type XmlNodeType.Element, the attributes of the node are returned. Otherwise, this property returns `null`.</returns>
  public XmlAttributeCollection Attributes { get; }

  /// <summary>Gets the base URI of the current node.</summary>
  /// <returns>The location from which the node was loaded or String.Empty if the node has no base URI.</returns>
  public string BaseURI { get; }

  /// <summary>Gets all the child nodes of the node.</summary>
  /// <returns>An object that contains all the child nodes of the node. If there are no child nodes, this property returns an empty `System.Xml.XmlNodeList`.</returns>
  public XmlNodeList ChildNodes { get; }

  /// <summary>Gets the first child of the node.</summary>
  /// <returns>The first child of the node. If there is no such node, `null` is returned.</returns>
  public XmlNode FirstChild { get; }

  /// <summary>Gets a value indicating whether this node has any child nodes.</summary>
  /// <returns>`true` if the node has child nodes; otherwise, `false`.</returns>
  public bool HasChildNodes { get; }

  /// <summary>Gets or sets the concatenated values of the node and all its child nodes.</summary>
  /// <returns>The concatenated values of the node and all its child nodes.</returns>
  public string InnerText { get; set; }

  /// <summary>Gets or sets the markup representing only the child nodes of this node.</summary>
  /// <exception cref="T:System.InvalidOperationException">Setting this property on a node that cannot have child nodes.</exception>
  /// <exception cref="T:System.Xml.XmlException">The XML specified when setting this property is not well-formed.</exception>
  /// <returns>The markup of the child nodes of this node, not including default attributes.</returns>
  public string InnerXml { get; set; }

  /// <summary>Gets a value indicating whether the node is read-only.</summary>
  /// <returns>`true` if the node is read-only; otherwise, `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets the first child element with the specified `System.Xml.XmlNode.Name`.</summary>
  /// <param name="name">The qualified name of the element to retrieve.</param>
  /// <returns>The first `System.Xml.XmlElement` that matches the specified name. It returns a null reference (`Nothing` in Visual Basic) if there is no match.</returns>
  public XmlElement Item { get; }

  /// <summary>Gets the first child element with the specified `System.Xml.XmlNode.LocalName` and `System.Xml.XmlNode.NamespaceURI`.</summary>
  /// <param name="localname">The local name of the element.</param>
  /// <param name="ns">The namespace URI of the element.</param>
  /// <returns>The first `System.Xml.XmlElement` with the matching `localname` and `ns`. It returns a null reference (`Nothing` in Visual Basic) if there is no match.</returns>
  public XmlElement Item { get; }

  /// <summary>Gets the last child of the node.</summary>
  /// <returns>The last child of the node. If there is no such node, `null` is returned.</returns>
  public XmlNode LastChild { get; }

  /// <summary>Gets the local name of the node, when overridden in a derived class.</summary>
  /// <returns>The name of the node with the prefix removed. For example, `LocalName` is book for the element &lt;bk:book&gt;. The name returned is dependent on the `System.Xml.XmlNode.NodeType` of the node: ``` Type`` Name```` Attribute`` The local name of the attribute.```` CDATA`` #cdata-section```` Comment`` #comment```` Document`` #document```` DocumentFragment`` #document-fragment```` DocumentType`` The document type name.```` Element`` The local name of the element.```` Entity`` The name of the entity.```` EntityReference`` The name of the entity referenced.```` Notation`` The notation name.```` ProcessingInstruction`` The target of the processing instruction.```` Text`` #text```` Whitespace`` #whitespace```` SignificantWhitespace`` #significant-whitespace```` XmlDeclaration`` #xml-declaration```</returns>
  public string LocalName { get; }

  /// <summary>Gets the qualified name of the node, when overridden in a derived class.</summary>
  /// <returns>The qualified name of the node. The name returned is dependent on the `System.Xml.XmlNode.NodeType` of the node: ``` Type`` Name```` Attribute`` The qualified name of the attribute.```` CDATA`` #cdata-section```` Comment`` #comment```` Document`` #document```` DocumentFragment`` #document-fragment```` DocumentType`` The document type name.```` Element`` The qualified name of the element.```` Entity`` The name of the entity.```` EntityReference`` The name of the entity referenced.```` Notation`` The notation name.```` ProcessingInstruction`` The target of the processing instruction.```` Text`` #text```` Whitespace`` #whitespace```` SignificantWhitespace`` #significant-whitespace```` XmlDeclaration`` #xml-declaration```</returns>
  public string Name { get; }

  /// <summary>Gets the namespace URI of this node.</summary>
  /// <returns>The namespace URI of this node. If there is no namespace URI, this property returns String.Empty.</returns>
  public string NamespaceURI { get; }

  /// <summary>Gets the node immediately following this node.</summary>
  /// <returns>The next `XmlNode`. If there is no next node, `null` is returned.</returns>
  public XmlNode NextSibling { get; }

  /// <summary>Gets the type of the current node, when overridden in a derived class.</summary>
  /// <returns>One of the `System.Xml.XmlNodeType` values.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets the markup containing this node and all its child nodes.</summary>
  /// <returns>The markup containing this node and all its child nodes, not including default attributes.</returns>
  public string OuterXml { get; }

  /// <summary>Gets the `System.Xml.XmlDocument` to which this node belongs.</summary>
  /// <returns>The `System.Xml.XmlDocument` to which this node belongs. If the node is an `System.Xml.XmlDocument` (NodeType equals XmlNodeType.Document), this property returns `null`.</returns>
  public XmlDocument OwnerDocument { get; }

  /// <summary>Gets the parent of this node (for nodes that can have parents).</summary>
  /// <returns>The `XmlNode` that is the parent of the current node. If a node has just been created and not yet added to the tree, or if it has been removed from the tree, the parent is `null`. For all other nodes, the value returned depends on the `System.Xml.XmlNode.NodeType` of the node. The following table describes the possible return values for the `ParentNode` property. ``` NodeType`` Return Value of ParentNode```` Attribute, Document, DocumentFragment, Entity, Notation`` Returns `null`; these nodes do not have parents.```` CDATA`` Returns the element or entity reference containing the CDATA section.```` Comment`` Returns the element, entity reference, document type, or document containing the comment.```` DocumentType`` Returns the document node.```` Element`` Returns the parent node of the element. If the element is the root node in the tree, the parent is the document node.```` EntityReference`` Returns the element, attribute, or entity reference containing the entity reference.```` ProcessingInstruction`` Returns the document, element, document type, or entity reference containing the processing instruction.```` Text`` Returns the parent element, attribute, or entity reference containing the text node.```</returns>
  public XmlNode ParentNode { get; }

  /// <summary>Gets or sets the namespace prefix of this node.</summary>
  /// <exception cref="T:System.ArgumentException">This node is read-only.</exception>
  /// <exception cref="T:System.Xml.XmlException">The specified prefix contains an invalid character. The specified prefix is malformed. The specified prefix is "xml" and the namespaceURI of this node is different from "http://www.w3.org/XML/1998/namespace". This node is an attribute and the specified prefix is "xmlns" and the namespaceURI of this node is different from "http://www.w3.org/2000/xmlns/ ". This node is an attribute and the qualifiedName of this node is "xmlns".</exception>
  /// <returns>The namespace prefix of this node. For example, `Prefix` is bk for the element &lt;bk:book&gt;. If there is no prefix, this property returns String.Empty.</returns>
  public string Prefix { get; set; }

  /// <summary>Gets the node immediately preceding this node.</summary>
  /// <returns>The preceding `XmlNode`. If there is no preceding node, `null` is returned.</returns>
  public XmlNode PreviousSibling { get; }

  /// <summary>Gets the text node that immediately precedes this node.</summary>
  /// <returns>Returns `System.Xml.XmlNode`.</returns>
  public XmlNode PreviousText { get; }

  /// <summary>Gets the post schema validation infoset that has been assigned to this node as a result of schema validation.</summary>
  /// <returns>An `System.Xml.Schema.IXmlSchemaInfo` object containing the post schema validation infoset of this node.</returns>
  public IXmlSchemaInfo SchemaInfo { get; }

  /// <summary>Gets or sets the value of the node.</summary>
  /// <exception cref="T:System.ArgumentException">Setting the value of a node that is read-only.</exception>
  /// <exception cref="T:System.InvalidOperationException">Setting the value of a node that is not supposed to have a value (for example, an Element node).</exception>
  /// <returns>The value returned depends on the `System.Xml.XmlNode.NodeType` of the node: ``` Type`` Value```` Attribute`` The value of the attribute.```` CDATASection`` The content of the CDATA Section.```` Comment`` The content of the comment.```` Document```null`.```` DocumentFragment```null`.```` DocumentType```null`.```` Element```null`. You can use the `System.Xml.XmlElement.InnerText` or `System.Xml.XmlElement.InnerXml` properties to access the value of the element node.```` Entity```null`.```` EntityReference```null`.```` Notation```null`.```` ProcessingInstruction`` The entire content excluding the target.```` Text`` The content of the text node.```` SignificantWhitespace`` The white space characters. White space can consist of one or more space characters, carriage returns, line feeds, or tabs.```` Whitespace`` The white space characters. White space can consist of one or more space characters, carriage returns, line feeds, or tabs.```` XmlDeclaration`` The content of the declaration (that is, everything between &lt;?xml and ?&gt;).```</returns>
  public string Value { get; set; }

  /// <summary>Adds the specified node to the end of the list of child nodes, of this node.</summary>
  /// <param name="newChild">The node to add. All the contents of the node to be added are moved into the specified location.</param>
  /// <exception cref="T:System.InvalidOperationException">This node is of a type that does not allow child nodes of the type of the `newChild` node. The `newChild` is an ancestor of this node.</exception>
  /// <exception cref="T:System.ArgumentException">The `newChild` was created from a different document than the one that created this node. This node is read-only.</exception>
  /// <returns>The node added.</returns>
  public XmlNode AppendChild(XmlNode newChild);

  /// <summary>Creates a duplicate of this node.</summary>
  /// <returns>The cloned node.</returns>
  public XmlNode Clone();

  /// <summary>Creates a duplicate of the node, when overridden in a derived class.</summary>
  /// <param name="deep">`true` to recursively clone the subtree under the specified node; `false` to clone only the node itself.</param>
  /// <exception cref="T:System.InvalidOperationException">Calling this method on a node type that cannot be cloned.</exception>
  /// <returns>The cloned node.</returns>
  public XmlNode CloneNode(bool deep);

  /// <summary>Creates an `System.Xml.XPath.XPathNavigator` for navigating this object.</summary>
  /// <returns>An `XPathNavigator` object used to navigate the node. The `XPathNavigator` is positioned on the node from which the method was called. It is not positioned on the root of the document.</returns>
  public XPathNavigator CreateNavigator();

  /// <summary>Gets an enumerator that iterates through the child nodes in the current node.</summary>
  /// <returns>An `System.Collections.IEnumerator` object that can be used to iterate through the child nodes in the current node.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Looks up the closest xmlns declaration for the given prefix that is in scope for the current node and returns the namespace URI in the declaration.</summary>
  /// <param name="prefix">The prefix whose namespace URI you want to find.</param>
  /// <returns>The namespace URI of the specified prefix.</returns>
  public string GetNamespaceOfPrefix(string prefix);

  /// <summary>Looks up the closest xmlns declaration for the given namespace URI that is in scope for the current node and returns the prefix defined in that declaration.</summary>
  /// <param name="namespaceURI">The namespace URI whose prefix you want to find.</param>
  /// <returns>The prefix for the specified namespace URI.</returns>
  public string GetPrefixOfNamespace(string namespaceURI);

  /// <summary>Inserts the specified node immediately after the specified reference node.</summary>
  /// <param name="newChild">The node to insert.</param>
  /// <param name="refChild">The reference node. `newChild` is placed after `refChild`.</param>
  /// <exception cref="T:System.InvalidOperationException">This node is of a type that does not allow child nodes of the type of the `newChild` node. The `newChild` is an ancestor of this node.</exception>
  /// <exception cref="T:System.ArgumentException">The `newChild` was created from a different document than the one that created this node. The `refChild` is not a child of this node. This node is read-only.</exception>
  /// <returns>The node being inserted.</returns>
  public XmlNode InsertAfter(XmlNode newChild, XmlNode refChild);

  /// <summary>Inserts the specified node immediately before the specified reference node.</summary>
  /// <param name="newChild">The node to insert.</param>
  /// <param name="refChild">The reference node. `newChild` is placed before this node.</param>
  /// <exception cref="T:System.InvalidOperationException">The current node is of a type that does not allow child nodes of the type of the `newChild` node. The `newChild` is an ancestor of this node.</exception>
  /// <exception cref="T:System.ArgumentException">The `newChild` was created from a different document than the one that created this node. The `refChild` is not a child of this node. This node is read-only.</exception>
  /// <returns>The node being inserted.</returns>
  public XmlNode InsertBefore(XmlNode newChild, XmlNode refChild);

  /// <summary>Puts all XmlText nodes in the full depth of the sub-tree underneath this XmlNode into a "normal" form where only markup (that is, tags, comments, processing instructions, CDATA sections, and entity references) separates XmlText nodes, that is, there are no adjacent XmlText nodes.</summary>
  public void Normalize();

  /// <summary>Adds the specified node to the beginning of the list of child nodes for this node.</summary>
  /// <param name="newChild">The node to add. All the contents of the node to be added are moved into the specified location.</param>
  /// <exception cref="T:System.InvalidOperationException">This node is of a type that does not allow child nodes of the type of the `newChild` node. The `newChild` is an ancestor of this node.</exception>
  /// <exception cref="T:System.ArgumentException">The `newChild` was created from a different document than the one that created this node. This node is read-only.</exception>
  /// <returns>The node added.</returns>
  public XmlNode PrependChild(XmlNode newChild);

  /// <summary>Removes all the child nodes and/or attributes of the current node.</summary>
  public void RemoveAll();

  /// <summary>Removes specified child node.</summary>
  /// <param name="oldChild">The node being removed.</param>
  /// <exception cref="T:System.ArgumentException">The `oldChild` is not a child of this node. Or this node is read-only.</exception>
  /// <returns>The node removed.</returns>
  public XmlNode RemoveChild(XmlNode oldChild);

  /// <summary>Replaces the child node `oldChild` with `newChild` node.</summary>
  /// <param name="newChild">The new node to put in the child list.</param>
  /// <param name="oldChild">The node being replaced in the list.</param>
  /// <exception cref="T:System.InvalidOperationException">This node is of a type that does not allow child nodes of the type of the `newChild` node. The `newChild` is an ancestor of this node.</exception>
  /// <exception cref="T:System.ArgumentException">The `newChild` was created from a different document than the one that created this node. This node is read-only. The `oldChild` is not a child of this node.</exception>
  /// <returns>The node replaced.</returns>
  public XmlNode ReplaceChild(XmlNode newChild, XmlNode oldChild);

  /// <summary>Selects a list of nodes matching the XPath expression.</summary>
  /// <param name="xpath">The XPath expression.</param>
  /// <exception cref="T:System.Xml.XPath.XPathException">The XPath expression contains a prefix. See XPath Examples.</exception>
  /// <returns>An `System.Xml.XmlNodeList` containing a collection of nodes matching the XPath query.</returns>
  public XmlNodeList SelectNodes(string xpath);

  /// <summary>Selects a list of nodes matching the XPath expression. Any prefixes found in the XPath expression are resolved using the supplied `System.Xml.XmlNamespaceManager`.</summary>
  /// <param name="xpath">The XPath expression. See XPath Examples.</param>
  /// <param name="nsmgr">An `System.Xml.XmlNamespaceManager` to use for resolving namespaces for prefixes in the XPath expression.</param>
  /// <exception cref="T:System.Xml.XPath.XPathException">The XPath expression contains a prefix that's not defined in the `XmlNamespaceManager`.</exception>
  /// <returns>An `System.Xml.XmlNodeList` containing a collection of nodes matching the XPath query.</returns>
  public XmlNodeList SelectNodes(string xpath, XmlNamespaceManager nsmgr);

  /// <summary>Selects the first `XmlNode` that matches the XPath expression.</summary>
  /// <param name="xpath">The XPath expression. See XPath Examples.</param>
  /// <exception cref="T:System.Xml.XPath.XPathException">The XPath expression contains a prefix.</exception>
  /// <returns>The first `XmlNode` that matches the XPath query or `null` if no matching node is found.</returns>
  public XmlNode SelectSingleNode(string xpath);

  /// <summary>Selects the first `XmlNode` that matches the XPath expression. Any prefixes found in the XPath expression are resolved using the supplied `System.Xml.XmlNamespaceManager`.</summary>
  /// <param name="xpath">The XPath expression. See XPath Examples.</param>
  /// <param name="nsmgr">An `System.Xml.XmlNamespaceManager` to use for resolving namespaces for prefixes in the XPath expression.</param>
  /// <exception cref="T:System.Xml.XPath.XPathException">The XPath expression contains a prefix that's not defined in the `XmlNamespaceManager`.</exception>
  /// <returns>The first `XmlNode` that matches the XPath query or `null` if no matching node is found.</returns>
  public XmlNode SelectSingleNode(string xpath, XmlNamespaceManager nsmgr);

  /// <summary>Tests if the DOM implementation implements a specific feature.</summary>
  /// <param name="feature">The package name of the feature to test. This name is not case-sensitive.</param>
  /// <param name="version">The version number of the package name to test. If the version is not specified (null), supporting any version of the feature causes the method to return true.</param>
  /// <returns>`true` if the feature is implemented in the specified version; otherwise, `false`. The following table describes the combinations that return `true`. ``` Feature`` Version```` XML`` 1.0```` XML`` 2.0```</returns>
  public bool Supports(string feature, string version);

  /// <summary>Saves all the child nodes of the node to the specified `System.Xml.XmlWriter`, when overridden in a derived class.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteContentTo(XmlWriter w);

  /// <summary>Saves the current node to the specified `System.Xml.XmlWriter`, when overridden in a derived class.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteTo(XmlWriter w);
}
