using System.Xml;

/// <summary>Represents an entity declaration, such as &lt;!ENTITY... &gt;.</summary>
public class XmlEntity : XmlNode {

  /// <summary>Gets the base Uniform Resource Identifier (URI) of the current node.</summary>
  /// <returns>The location from which the node was loaded.</returns>
  public string BaseURI { get; }

  /// <summary>Gets the concatenated values of the entity node and all its children.</summary>
  /// <exception cref="T:System.InvalidOperationException">Attempting to set the property.</exception>
  /// <returns>The concatenated values of the node and all its children.</returns>
  public string InnerText { get; set; }

  /// <summary>Gets the markup representing the children of this node.</summary>
  /// <exception cref="T:System.InvalidOperationException">Attempting to set the property.</exception>
  /// <returns>For `XmlEntity` nodes, String.Empty is returned.</returns>
  public string InnerXml { get; set; }

  /// <summary>Gets a value indicating whether the node is read-only.</summary>
  /// <returns>`true` if the node is read-only; otherwise, `false`. Because `XmlEntity` nodes are read-only, this property always returns `true`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets the name of the node without the namespace prefix.</summary>
  /// <returns>For `XmlEntity` nodes, this property returns the name of the entity.</returns>
  public string LocalName { get; }

  /// <summary>Gets the name of the node.</summary>
  /// <returns>The name of the entity.</returns>
  public string Name { get; }

  /// <summary>Gets the type of the node.</summary>
  /// <returns>The node type. For `XmlEntity` nodes, the value is XmlNodeType.Entity.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets the name of the optional NDATA attribute on the entity declaration.</summary>
  /// <returns>The name of the NDATA attribute. If there is no NDATA, `null` is returned.</returns>
  public string NotationName { get; }

  /// <summary>Gets the markup representing this node and all its children.</summary>
  /// <returns>For `XmlEntity` nodes, String.Empty is returned.</returns>
  public string OuterXml { get; }

  /// <summary>Gets the value of the public identifier on the entity declaration.</summary>
  /// <returns>The public identifier on the entity. If there is no public identifier, `null` is returned.</returns>
  public string PublicId { get; }

  /// <summary>Gets the value of the system identifier on the entity declaration.</summary>
  /// <returns>The system identifier on the entity. If there is no system identifier, `null` is returned.</returns>
  public string SystemId { get; }

  /// <summary>Creates a duplicate of this node. Entity nodes cannot be cloned. Calling this method on an `System.Xml.XmlEntity` object throws an exception.</summary>
  /// <param name="deep">`true` to recursively clone the subtree under the specified node; `false` to clone only the node itself.</param>
  /// <exception cref="T:System.InvalidOperationException">Entity nodes cannot be cloned. Calling this method on an `System.Xml.XmlEntity` object throws an exception.</exception>
  /// <returns>A copy of the `System.Xml.XmlNode` from which the method is called.</returns>
  public XmlNode CloneNode(bool deep);

  /// <summary>Saves all the children of the node to the specified `System.Xml.XmlWriter`. For `XmlEntity` nodes, this method has no effect.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteContentTo(XmlWriter w);

  /// <summary>Saves the node to the specified `System.Xml.XmlWriter`. For `XmlEntity` nodes, this method has no effect.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteTo(XmlWriter w);
}
