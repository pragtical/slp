using System.Xml;

/// <summary>Represents a lightweight object that is useful for tree insert operations.</summary>
public class XmlDocumentFragment : XmlNode {

  /// <summary>Gets or sets the markup representing the children of this node.</summary>
  /// <exception cref="T:System.Xml.XmlException">The XML specified when setting this property is not well-formed.</exception>
  /// <returns>The markup of the children of this node.</returns>
  public string InnerXml { get; set; }

  /// <summary>Gets the local name of the node.</summary>
  /// <returns>For `XmlDocumentFragment` nodes, the local name is `#document-fragment`.</returns>
  public string LocalName { get; }

  /// <summary>Gets the qualified name of the node.</summary>
  /// <returns>For `XmlDocumentFragment`, the name is `#document-fragment`.</returns>
  public string Name { get; }

  /// <summary>Gets the type of the current node.</summary>
  /// <returns>For `XmlDocumentFragment` nodes, this value is XmlNodeType.DocumentFragment.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets the `System.Xml.XmlDocument` to which this node belongs.</summary>
  /// <returns>The `XmlDocument` to which this node belongs.</returns>
  public XmlDocument OwnerDocument { get; }

  /// <summary>Gets the parent of this node (for nodes that can have parents).</summary>
  /// <returns>The parent of this node. For `XmlDocumentFragment` nodes, this property is always `null`.</returns>
  public XmlNode ParentNode { get; }

  /// <summary>Creates a duplicate of this node.</summary>
  /// <param name="deep">`true` to recursively clone the subtree under the specified node; `false` to clone only the node itself.</param>
  /// <returns>The cloned node.</returns>
  public XmlNode CloneNode(bool deep);

  /// <summary>Saves all the children of the node to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteContentTo(XmlWriter w);

  /// <summary>Saves the node to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteTo(XmlWriter w);
}
