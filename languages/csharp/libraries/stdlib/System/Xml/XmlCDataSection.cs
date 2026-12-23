using System.Xml;

/// <summary>Represents a CDATA section.</summary>
public class XmlCDataSection : XmlCharacterData {

  /// <summary>Gets the local name of the node.</summary>
  /// <returns>For CDATA nodes, the local name is `#cdata-section`.</returns>
  public string LocalName { get; }

  /// <summary>Gets the qualified name of the node.</summary>
  /// <returns>For CDATA nodes, the name is `#cdata-section`.</returns>
  public string Name { get; }

  /// <summary>Gets the type of the current node.</summary>
  /// <returns>The node type. For CDATA nodes, the value is XmlNodeType.CDATA.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets the parent of this node (for nodes that can have parents).</summary>
  /// <returns>The `XmlNode` that is the parent of the current node. If a node has just been created and not yet added to the tree, or if it has been removed from the tree, the parent is `null`. For all other nodes, the value returned depends on the `System.Xml.XmlNode.NodeType` of the node. The following table describes the possible return values for the `ParentNode` property.</returns>
  public XmlNode ParentNode { get; }

  /// <summary>Gets the text node that immediately precedes this node.</summary>
  /// <returns>Returns `System.Xml.XmlNode`.</returns>
  public XmlNode PreviousText { get; }

  /// <summary>Creates a duplicate of this node.</summary>
  /// <param name="deep">`true` to recursively clone the subtree under the specified node; `false` to clone only the node itself. Because CDATA nodes do not have children, regardless of the parameter setting, the cloned node will always include the data content.</param>
  /// <returns>The cloned node.</returns>
  public XmlNode CloneNode(bool deep);

  /// <summary>Saves the children of the node to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteContentTo(XmlWriter w);

  /// <summary>Saves the node to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteTo(XmlWriter w);
}
