using System.Xml;

/// <summary>Represents an element.</summary>
public class XmlElement : XmlLinkedNode {

  /// <summary>Gets an `System.Xml.XmlAttributeCollection` containing the list of attributes for this node.</summary>
  /// <returns>`System.Xml.XmlAttributeCollection` containing the list of attributes for this node.</returns>
  public XmlAttributeCollection Attributes { get; }

  /// <summary>Gets a `boolean` value indicating whether the current node has any attributes.</summary>
  /// <returns>`true` if the current node has attributes; otherwise, `false`.</returns>
  public bool HasAttributes { get; }

  /// <summary>Gets or sets the concatenated values of the node and all its children.</summary>
  /// <returns>The concatenated values of the node and all its children.</returns>
  public string InnerText { get; set; }

  /// <summary>Gets or sets the markup representing just the children of this node.</summary>
  /// <exception cref="T:System.Xml.XmlException">The XML specified when setting this property is not well-formed.</exception>
  /// <returns>The markup of the children of this node.</returns>
  public string InnerXml { get; set; }

  /// <summary>Gets or sets the tag format of the element.</summary>
  /// <returns>`true` if the element is to be serialized in the short tag format "&lt;item/&gt;"; `false` for the long format "&lt;item&gt;&lt;/item&gt;". When setting this property, if set to `true`, the children of the element are removed and the element is serialized in the short tag format. If set to `false`, the value of the property is changed (regardless of whether or not the element has content); if the element is empty, it is serialized in the long format. This property is a Microsoft extension to the Document Object Model (DOM).</returns>
  public bool IsEmpty { get; set; }

  /// <summary>Gets the local name of the current node.</summary>
  /// <returns>The name of the current node with the prefix removed. For example, `LocalName` is book for the element &lt;bk:book&gt;.</returns>
  public string LocalName { get; }

  /// <summary>Gets the qualified name of the node.</summary>
  /// <returns>The qualified name of the node. For `XmlElement` nodes, this is the tag name of the element.</returns>
  public string Name { get; }

  /// <summary>Gets the namespace URI of this node.</summary>
  /// <returns>The namespace URI of this node. If there is no namespace URI, this property returns String.Empty.</returns>
  public string NamespaceURI { get; }

  /// <summary>Gets the `System.Xml.XmlNode` immediately following this element.</summary>
  /// <returns>The `XmlNode` immediately following this element.</returns>
  public XmlNode NextSibling { get; }

  /// <summary>Gets the type of the current node.</summary>
  /// <returns>The node type. For `XmlElement` nodes, this value is XmlNodeType.Element.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets the `System.Xml.XmlDocument` to which this node belongs.</summary>
  /// <returns>The `XmlDocument` to which this element belongs.</returns>
  public XmlDocument OwnerDocument { get; }

  /// <summary>Gets the parent of this node (for nodes that can have parents).</summary>
  /// <returns>The `XmlNode` that is the parent of the current node. If a node has just been created and not yet added to the tree, or if it has been removed from the tree, the parent is `null`. For all other nodes, the value returned depends on the `System.Xml.XmlNode.NodeType` of the node. The following table describes the possible return values for the `ParentNode` property.</returns>
  public XmlNode ParentNode { get; }

  /// <summary>Gets or sets the namespace prefix of this node.</summary>
  /// <exception cref="T:System.ArgumentException">This node is read-only.</exception>
  /// <exception cref="T:System.Xml.XmlException">The specified prefix contains an invalid character. The specified prefix is malformed. The namespaceURI of this node is `null`. The specified prefix is "xml" and the namespaceURI of this node is different from http://www.w3.org/XML/1998/namespace.</exception>
  /// <returns>The namespace prefix of this node. If there is no prefix, this property returns String.Empty.</returns>
  public string Prefix { get; set; }

  /// <summary>Gets the post schema validation infoset that has been assigned to this node as a result of schema validation.</summary>
  /// <returns>An `System.Xml.Schema.IXmlSchemaInfo` object containing the post schema validation infoset of this node.</returns>
  public IXmlSchemaInfo SchemaInfo { get; }

  /// <summary>Creates a duplicate of this node.</summary>
  /// <param name="deep">`true` to recursively clone the subtree under the specified node; `false` to clone only the node itself (and its attributes if the node is an `XmlElement`).</param>
  /// <returns>The cloned node.</returns>
  public XmlNode CloneNode(bool deep);

  /// <summary>Returns the value for the attribute with the specified name.</summary>
  /// <param name="name">The name of the attribute to retrieve. This is a qualified name. It is matched against the `Name` property of the matching node.</param>
  /// <returns>The value of the specified attribute. An empty string is returned if a matching attribute is not found or if the attribute does not have a specified or default value.</returns>
  public string GetAttribute(string name);

  /// <summary>Returns the value for the attribute with the specified local name and namespace URI.</summary>
  /// <param name="localName">The local name of the attribute to retrieve.</param>
  /// <param name="namespaceURI">The namespace URI of the attribute to retrieve.</param>
  /// <returns>The value of the specified attribute. An empty string is returned if a matching attribute is not found or if the attribute does not have a specified or default value.</returns>
  public string GetAttribute(string localName, string namespaceURI);

  /// <summary>Returns the `XmlAttribute` with the specified name.</summary>
  /// <param name="name">The name of the attribute to retrieve. This is a qualified name. It is matched against the `Name` property of the matching node.</param>
  /// <returns>The specified `XmlAttribute` or `null` if a matching attribute was not found.</returns>
  public XmlAttribute GetAttributeNode(string name);

  /// <summary>Returns the `System.Xml.XmlAttribute` with the specified local name and namespace URI.</summary>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="namespaceURI">The namespace URI of the attribute.</param>
  /// <returns>The specified `XmlAttribute` or `null` if a matching attribute was not found.</returns>
  public XmlAttribute GetAttributeNode(string localName, string namespaceURI);

  /// <summary>Returns an `System.Xml.XmlNodeList` containing a list of all descendant elements that match the specified `System.Xml.XmlElement.Name`.</summary>
  /// <param name="name">The name tag to match. This is a qualified name. It is matched against the `Name` property of the matching node. The asterisk (*) is a special value that matches all tags.</param>
  /// <returns>An `System.Xml.XmlNodeList` containing a list of all matching nodes. The list is empty if there are no matching nodes.</returns>
  public XmlNodeList GetElementsByTagName(string name);

  /// <summary>Returns an `System.Xml.XmlNodeList` containing a list of all descendant elements that match the specified `System.Xml.XmlElement.LocalName` and `System.Xml.XmlElement.NamespaceURI`.</summary>
  /// <param name="localName">The local name to match. The asterisk (*) is a special value that matches all tags.</param>
  /// <param name="namespaceURI">The namespace URI to match.</param>
  /// <returns>An `System.Xml.XmlNodeList` containing a list of all matching nodes. The list is empty if there are no matching nodes.</returns>
  public XmlNodeList GetElementsByTagName(string localName, string namespaceURI);

  /// <summary>Determines whether the current node has an attribute with the specified name.</summary>
  /// <param name="name">The name of the attribute to find. This is a qualified name. It is matched against the `Name` property of the matching node.</param>
  /// <returns>`true` if the current node has the specified attribute; otherwise, `false`.</returns>
  public bool HasAttribute(string name);

  /// <summary>Determines whether the current node has an attribute with the specified local name and namespace URI.</summary>
  /// <param name="localName">The local name of the attribute to find.</param>
  /// <param name="namespaceURI">The namespace URI of the attribute to find.</param>
  /// <returns>`true` if the current node has the specified attribute; otherwise, `false`.</returns>
  public bool HasAttribute(string localName, string namespaceURI);

  /// <summary>Removes all specified attributes and children of the current node. Default attributes are not removed.</summary>
  public void RemoveAll();

  /// <summary>Removes all specified attributes from the element. Default attributes are not removed.</summary>
  public void RemoveAllAttributes();

  /// <summary>Removes an attribute by name.</summary>
  /// <param name="name">The name of the attribute to remove. This is a qualified name. It is matched against the `Name` property of the matching node.</param>
  /// <exception cref="T:System.ArgumentException">The node is read-only.</exception>
  public void RemoveAttribute(string name);

  /// <summary>Removes an attribute with the specified local name and namespace URI. (If the removed attribute has a default value, it is immediately replaced).</summary>
  /// <param name="localName">The local name of the attribute to remove.</param>
  /// <param name="namespaceURI">The namespace URI of the attribute to remove.</param>
  /// <exception cref="T:System.ArgumentException">The node is read-only.</exception>
  public void RemoveAttribute(string localName, string namespaceURI);

  /// <summary>Removes the attribute node with the specified index from the element. (If the removed attribute has a default value, it is immediately replaced).</summary>
  /// <param name="i">The index of the node to remove. The first node has index 0.</param>
  /// <returns>The attribute node removed or `null` if there is no node at the given index.</returns>
  public XmlNode RemoveAttributeAt(int i);

  /// <summary>Removes the `System.Xml.XmlAttribute` specified by the local name and namespace URI. (If the removed attribute has a default value, it is immediately replaced).</summary>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="namespaceURI">The namespace URI of the attribute.</param>
  /// <exception cref="T:System.ArgumentException">This node is read-only.</exception>
  /// <returns>The removed `XmlAttribute` or `null` if the `XmlElement` does not have a matching attribute node.</returns>
  public XmlAttribute RemoveAttributeNode(string localName, string namespaceURI);

  /// <summary>Removes the specified `System.Xml.XmlAttribute`.</summary>
  /// <param name="oldAttr">The `XmlAttribute` node to remove. If the removed attribute has a default value, it is immediately replaced.</param>
  /// <exception cref="T:System.ArgumentException">This node is read-only.</exception>
  /// <returns>The removed `XmlAttribute` or `null` if `oldAttr` is not an attribute node of the `XmlElement`.</returns>
  public XmlAttribute RemoveAttributeNode(XmlAttribute oldAttr);

  /// <summary>Sets the value of the attribute with the specified name.</summary>
  /// <param name="name">The name of the attribute to create or alter. This is a qualified name. If the name contains a colon it is parsed into prefix and local name components.</param>
  /// <param name="value">The value to set for the attribute.</param>
  /// <exception cref="T:System.Xml.XmlException">The specified name contains an invalid character.</exception>
  /// <exception cref="T:System.ArgumentException">The node is read-only.</exception>
  public void SetAttribute(string name, string value);

  /// <summary>Sets the value of the attribute with the specified local name and namespace URI.</summary>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="namespaceURI">The namespace URI of the attribute.</param>
  /// <param name="value">The value to set for the attribute.</param>
  /// <returns>The attribute value.</returns>
  public string SetAttribute(string localName, string namespaceURI, string value);

  /// <summary>Adds the specified `System.Xml.XmlAttribute`.</summary>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="namespaceURI">The namespace URI of the attribute.</param>
  /// <returns>The `XmlAttribute` to add.</returns>
  public XmlAttribute SetAttributeNode(string localName, string namespaceURI);

  /// <summary>Adds the specified `System.Xml.XmlAttribute`.</summary>
  /// <param name="newAttr">The `XmlAttribute` node to add to the attribute collection for this element.</param>
  /// <exception cref="T:System.ArgumentException">The `newAttr` was created from a different document than the one that created this node. Or this node is read-only.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `newAttr` is already an attribute of another `XmlElement` object. You must explicitly clone `XmlAttribute` nodes to re-use them in other `XmlElement` objects.</exception>
  /// <returns>If the attribute replaces an existing attribute with the same name, the old `XmlAttribute` is returned; otherwise, `null` is returned.</returns>
  public XmlAttribute SetAttributeNode(XmlAttribute newAttr);

  /// <summary>Saves all the children of the node to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteContentTo(XmlWriter w);

  /// <summary>Saves the current node to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteTo(XmlWriter w);
}
