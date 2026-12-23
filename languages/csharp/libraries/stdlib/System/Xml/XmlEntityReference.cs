using System.Xml;

/// <summary>Represents an entity reference node.</summary>
public class XmlEntityReference : XmlLinkedNode {

  /// <summary>Gets the base Uniform Resource Identifier (URI) of the current node.</summary>
  /// <returns>The location from which the node was loaded.</returns>
  public string BaseURI { get; }

  /// <summary>Gets a value indicating whether the node is read-only.</summary>
  /// <returns>`true` if the node is read-only; otherwise `false`. Because `XmlEntityReference` nodes are read-only, this property always returns `true`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets the local name of the node.</summary>
  /// <returns>For `XmlEntityReference` nodes, this property returns the name of the entity referenced.</returns>
  public string LocalName { get; }

  /// <summary>Gets the name of the node.</summary>
  /// <returns>The name of the entity referenced.</returns>
  public string Name { get; }

  /// <summary>Gets the type of the node.</summary>
  /// <returns>The node type. For `XmlEntityReference` nodes, the value is XmlNodeType.EntityReference.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets or sets the value of the node.</summary>
  /// <exception cref="T:System.ArgumentException">Node is read-only.</exception>
  /// <exception cref="T:System.InvalidOperationException">Setting the property.</exception>
  /// <returns>The value of the node. For `XmlEntityReference` nodes, this property returns `null`.</returns>
  public string Value { get; set; }

  /// <summary>Creates a duplicate of this node.</summary>
  /// <param name="deep">`true` to recursively clone the subtree under the specified node; `false` to clone only the node itself. For `XmlEntityReference` nodes, this method always returns an entity reference node with no children. The replacement text is set when the node is inserted into a parent.</param>
  /// <returns>The cloned node.</returns>
  public XmlNode CloneNode(bool deep);

  /// <summary>Saves all the children of the node to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteContentTo(XmlWriter w);

  /// <summary>Saves the node to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteTo(XmlWriter w);
}
