using System.Xml;

/// <summary>Represents the text content of an element or attribute.</summary>
public class XmlText : XmlCharacterData {

  /// <summary>Gets the local name of the node.</summary>
  /// <returns>For text nodes, this property returns `#text`.</returns>
  public string LocalName { get; }

  /// <summary>Gets the qualified name of the node.</summary>
  /// <returns>For text nodes, this property returns `#text`.</returns>
  public string Name { get; }

  /// <summary>Gets the type of the current node.</summary>
  /// <returns>For text nodes, this value is XmlNodeType.Text.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets the parent of this node (for nodes that can have parents).</summary>
  /// <returns>The `XmlNode` that is the parent of the current node. If a node has just been created and not yet added to the tree, or if it has been removed from the tree, the parent is `null`. For all other nodes, the value returned depends on the `System.Xml.XmlNode.NodeType` of the node. The following table describes the possible return values for the `ParentNode` property.</returns>
  public XmlNode ParentNode { get; }

  /// <summary>Gets the text node that immediately precedes this node.</summary>
  /// <returns>Returns `System.Xml.XmlNode`.</returns>
  public XmlNode PreviousText { get; }

  /// <summary>Gets or sets the value of the node.</summary>
  /// <returns>The content of the text node.</returns>
  public string Value { get; set; }

  /// <summary>Creates a duplicate of this node.</summary>
  /// <param name="deep">`true` to recursively clone the subtree under the specified node; `false` to clone only the node itself.</param>
  /// <returns>The cloned node.</returns>
  public XmlNode CloneNode(bool deep);

  /// <summary>Splits the node into two nodes at the specified offset, keeping both in the tree as siblings.</summary>
  /// <param name="offset">The offset at which to split the node.</param>
  /// <returns>The new node.</returns>
  public XmlText SplitText(int offset);

  /// <summary>Saves all the children of the node to the specified `System.Xml.XmlWriter`. `XmlText` nodes do not have children, so this method has no effect.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteContentTo(XmlWriter w);

  /// <summary>Saves the node to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteTo(XmlWriter w);
}
