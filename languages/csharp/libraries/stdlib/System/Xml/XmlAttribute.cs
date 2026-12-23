using System.Xml;

/// <summary>Represents an attribute. Valid and default values for the attribute are defined in a document type definition (DTD) or schema.</summary>
public class XmlAttribute : XmlNode {

  /// <summary>Gets the base Uniform Resource Identifier (URI) of the node.</summary>
  /// <returns>The location from which the node was loaded or String.Empty if the node has no base URI. Attribute nodes have the same base URI as their owner element. If an attribute node does not have an owner element, `BaseURI` returns String.Empty.</returns>
  public string BaseURI { get; }

  /// <summary>Sets the concatenated values of the node and all its children.</summary>
  /// <returns>The concatenated values of the node and all its children. For attribute nodes, this property has the same functionality as the `System.Xml.XmlAttribute.Value` property.</returns>
  public string InnerText { set; }

  /// <summary>Sets the value of the attribute.</summary>
  /// <exception cref="T:System.Xml.XmlException">The XML specified when setting this property is not well-formed.</exception>
  /// <returns>The attribute value.</returns>
  public string InnerXml { set; }

  /// <summary>Gets the local name of the node.</summary>
  /// <returns>The name of the attribute node with the prefix removed. In the following example &lt;book bk:genre= 'novel'&gt;, the `LocalName` of the attribute is `genre`.</returns>
  public string LocalName { get; }

  /// <summary>Gets the qualified name of the node.</summary>
  /// <returns>The qualified name of the attribute node.</returns>
  public string Name { get; }

  /// <summary>Gets the namespace URI of this node.</summary>
  /// <returns>The namespace URI of this node. If the attribute is not explicitly given a namespace, this property returns String.Empty.</returns>
  public string NamespaceURI { get; }

  /// <summary>Gets the type of the current node.</summary>
  /// <returns>The node type for `XmlAttribute` nodes is XmlNodeType.Attribute.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets the `System.Xml.XmlDocument` to which this node belongs.</summary>
  /// <returns>An XML document to which this node belongs.</returns>
  public XmlDocument OwnerDocument { get; }

  /// <summary>Gets the `System.Xml.XmlElement` to which the attribute belongs.</summary>
  /// <returns>The `XmlElement` that the attribute belongs to or `null` if this attribute is not part of an `XmlElement`.</returns>
  public XmlElement OwnerElement { get; }

  /// <summary>Gets the parent of this node. For `XmlAttribute` nodes, this property always returns `null`.</summary>
  /// <returns>For `XmlAttribute` nodes, this property always returns `null`.</returns>
  public XmlNode ParentNode { get; }

  /// <summary>Gets or sets the namespace prefix of this node.</summary>
  /// <exception cref="T:System.ArgumentException">This node is read-only.</exception>
  /// <exception cref="T:System.Xml.XmlException">The specified prefix contains an invalid character. The specified prefix is malformed. The namespaceURI of this node is `null`. The specified prefix is "xml", and the namespaceURI of this node is different from "http://www.w3.org/XML/1998/namespace". This node is an attribute, the specified prefix is "xmlns", and the namespaceURI of this node is different from "http://www.w3.org/2000/xmlns/". This node is an attribute, and the qualifiedName of this node is "xmlns" [Namespaces].</exception>
  /// <returns>The namespace prefix of this node. If there is no prefix, this property returns String.Empty.</returns>
  public string Prefix { get; set; }

  /// <summary>Gets the post-schema-validation-infoset that has been assigned to this node as a result of schema validation.</summary>
  /// <returns>An `System.Xml.Schema.IXmlSchemaInfo` containing the post-schema-validation-infoset of this node.</returns>
  public IXmlSchemaInfo SchemaInfo { get; }

  /// <summary>Gets a value indicating whether the attribute value was explicitly set.</summary>
  /// <returns>`true` if this attribute was explicitly given a value in the original instance document; otherwise, `false`. A value of `false` indicates that the value of the attribute came from the DTD.</returns>
  public bool Specified { get; }

  /// <summary>Gets or sets the value of the node.</summary>
  /// <exception cref="T:System.ArgumentException">The node is read-only and a set operation is called.</exception>
  /// <returns>The value returned depends on the `System.Xml.XmlNode.NodeType` of the node. For `XmlAttribute` nodes, this property is the value of attribute.</returns>
  public string Value { get; set; }

  /// <summary>Adds the specified node to the end of the list of child nodes, of this node.</summary>
  /// <param name="newChild">The `System.Xml.XmlNode` to add.</param>
  /// <exception cref="T:System.InvalidOperationException">This node is of a type that does not allow child nodes of the type of the `newChild` node. The `newChild` is an ancestor of this node.</exception>
  /// <exception cref="T:System.ArgumentException">The `newChild` was created from a different document than the one that created this node. This node is read-only.</exception>
  /// <returns>The `System.Xml.XmlNode` added.</returns>
  public XmlNode AppendChild(XmlNode newChild);

  /// <summary>Creates a duplicate of this node.</summary>
  /// <param name="deep">`true` to recursively clone the subtree under the specified node; `false` to clone only the node itself.</param>
  /// <returns>The duplicate node.</returns>
  public XmlNode CloneNode(bool deep);

  /// <summary>Inserts the specified node immediately after the specified reference node.</summary>
  /// <param name="newChild">The `System.Xml.XmlNode` to insert.</param>
  /// <param name="refChild">The `System.Xml.XmlNode` that is the reference node. The `newChild` is placed after the `refChild`.</param>
  /// <exception cref="T:System.InvalidOperationException">This node is of a type that does not allow child nodes of the type of the `newChild` node. The `newChild` is an ancestor of this node.</exception>
  /// <exception cref="T:System.ArgumentException">The `newChild` was created from a different document than the one that created this node. The `refChild` is not a child of this node. This node is read-only.</exception>
  /// <returns>The `System.Xml.XmlNode` inserted.</returns>
  public XmlNode InsertAfter(XmlNode newChild, XmlNode refChild);

  /// <summary>Inserts the specified node immediately before the specified reference node.</summary>
  /// <param name="newChild">The `System.Xml.XmlNode` to insert.</param>
  /// <param name="refChild">The `System.Xml.XmlNode` that is the reference node. The `newChild` is placed before this node.</param>
  /// <exception cref="T:System.InvalidOperationException">The current node is of a type that does not allow child nodes of the type of the `newChild` node. The `newChild` is an ancestor of this node.</exception>
  /// <exception cref="T:System.ArgumentException">The `newChild` was created from a different document than the one that created this node. The `refChild` is not a child of this node. This node is read-only.</exception>
  /// <returns>The `System.Xml.XmlNode` inserted.</returns>
  public XmlNode InsertBefore(XmlNode newChild, XmlNode refChild);

  /// <summary>Adds the specified node to the beginning of the list of child nodes for this node.</summary>
  /// <param name="newChild">The `System.Xml.XmlNode` to add. If it is an `System.Xml.XmlDocumentFragment`, the entire contents of the document fragment are moved into the child list of this node.</param>
  /// <exception cref="T:System.InvalidOperationException">This node is of a type that does not allow child nodes of the type of the `newChild` node. The `newChild` is an ancestor of this node.</exception>
  /// <exception cref="T:System.ArgumentException">The `newChild` was created from a different document than the one that created this node. This node is read-only.</exception>
  /// <returns>The `System.Xml.XmlNode` added.</returns>
  public XmlNode PrependChild(XmlNode newChild);

  /// <summary>Removes the specified child node.</summary>
  /// <param name="oldChild">The `System.Xml.XmlNode` to remove.</param>
  /// <exception cref="T:System.ArgumentException">The `oldChild` is not a child of this node. Or this node is read-only.</exception>
  /// <returns>The `System.Xml.XmlNode` removed.</returns>
  public XmlNode RemoveChild(XmlNode oldChild);

  /// <summary>Replaces the child node specified with the new child node specified.</summary>
  /// <param name="newChild">The new child `System.Xml.XmlNode`.</param>
  /// <param name="oldChild">The `System.Xml.XmlNode` to replace.</param>
  /// <exception cref="T:System.InvalidOperationException">This node is of a type that does not allow child nodes of the type of the `newChild` node. The `newChild` is an ancestor of this node.</exception>
  /// <exception cref="T:System.ArgumentException">The `newChild` was created from a different document than the one that created this node. This node is read-only. The `oldChild` is not a child of this node.</exception>
  /// <returns>The `System.Xml.XmlNode` replaced.</returns>
  public XmlNode ReplaceChild(XmlNode newChild, XmlNode oldChild);

  /// <summary>Saves all the children of the node to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteContentTo(XmlWriter w);

  /// <summary>Saves the node to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteTo(XmlWriter w);
}
