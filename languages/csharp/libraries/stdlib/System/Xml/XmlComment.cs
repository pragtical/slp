using System.Xml;

/// <summary>Represents the content of an XML comment.</summary>
public class XmlComment : XmlCharacterData {

  /// <summary>Gets the local name of the node.</summary>
  /// <returns>For comment nodes, the value is `#comment`.</returns>
  public string LocalName { get; }

  /// <summary>Gets the qualified name of the node.</summary>
  /// <returns>For comment nodes, the value is `#comment`.</returns>
  public string Name { get; }

  /// <summary>Gets the type of the current node.</summary>
  /// <returns>For comment nodes, the value is XmlNodeType.Comment.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Creates a duplicate of this node.</summary>
  /// <param name="deep">`true` to recursively clone the subtree under the specified node; `false` to clone only the node itself. Because comment nodes do not have children, the cloned node always includes the text content, regardless of the parameter setting.</param>
  /// <returns>The cloned node.</returns>
  public XmlNode CloneNode(bool deep);

  /// <summary>Saves all the children of the node to the specified `System.Xml.XmlWriter`. Because comment nodes do not have children, this method has no effect.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteContentTo(XmlWriter w);

  /// <summary>Saves the node to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteTo(XmlWriter w);
}
