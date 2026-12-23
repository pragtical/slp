using System.Xml;

/// <summary>Represents a notation declaration, such as &lt;!NOTATION... &gt;.</summary>
public class XmlNotation : XmlNode {

  /// <summary>Gets the markup representing the children of this node.</summary>
  /// <exception cref="T:System.InvalidOperationException">Attempting to set the property.</exception>
  /// <returns>For `XmlNotation` nodes, String.Empty is returned.</returns>
  public string InnerXml { get; set; }

  /// <summary>Gets a value indicating whether the node is read-only.</summary>
  /// <returns>`true` if the node is read-only; otherwise, `false`. Because `XmlNotation` nodes are read-only, this property always returns `true`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets the name of the current node without the namespace prefix.</summary>
  /// <returns>For `XmlNotation` nodes, this property returns the name of the notation.</returns>
  public string LocalName { get; }

  /// <summary>Gets the name of the current node.</summary>
  /// <returns>The name of the notation.</returns>
  public string Name { get; }

  /// <summary>Gets the type of the current node.</summary>
  /// <returns>The node type. For `XmlNotation` nodes, the value is XmlNodeType.Notation.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets the markup representing this node and all its children.</summary>
  /// <returns>For `XmlNotation` nodes, String.Empty is returned.</returns>
  public string OuterXml { get; }

  /// <summary>Gets the value of the public identifier on the notation declaration.</summary>
  /// <returns>The public identifier on the notation. If there is no public identifier, `null` is returned.</returns>
  public string PublicId { get; }

  /// <summary>Gets the value of the system identifier on the notation declaration.</summary>
  /// <returns>The system identifier on the notation. If there is no system identifier, `null` is returned.</returns>
  public string SystemId { get; }

  /// <summary>Creates a duplicate of this node. Notation nodes cannot be cloned. Calling this method on an `System.Xml.XmlNotation` object throws an exception.</summary>
  /// <param name="deep">`true` to recursively clone the subtree under the specified node; `false` to clone only the node itself.</param>
  /// <exception cref="T:System.InvalidOperationException">Notation nodes cannot be cloned. Calling this method on an `System.Xml.XmlNotation` object throws an exception.</exception>
  /// <returns>A `System.Xml.XmlNode` copy of the node from which the method is called.</returns>
  public XmlNode CloneNode(bool deep);

  /// <summary>Saves the children of the node to the specified `System.Xml.XmlWriter`. This method has no effect on `XmlNotation` nodes.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteContentTo(XmlWriter w);

  /// <summary>Saves the node to the specified `System.Xml.XmlWriter`. This method has no effect on `XmlNotation` nodes.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteTo(XmlWriter w);
}
