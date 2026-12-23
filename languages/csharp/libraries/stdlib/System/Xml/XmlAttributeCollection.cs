using System.Xml;

/// <summary>Represents a collection of attributes that can be accessed by name or index.</summary>
public class XmlAttributeCollection : XmlNamedNodeMap {

  /// <summary>Gets the attribute with the specified index.</summary>
  /// <param name="i">The index of the attribute.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index being passed in is out of range.</exception>
  /// <returns>The attribute at the specified index.</returns>
  public XmlAttribute ItemOf { get; }

  /// <summary>Gets the attribute with the specified name.</summary>
  /// <param name="name">The qualified name of the attribute.</param>
  /// <returns>The attribute with the specified name. If the attribute does not exist, this property returns `null`.</returns>
  public XmlAttribute ItemOf { get; }

  /// <summary>Gets the attribute with the specified local name and namespace Uniform Resource Identifier (URI).</summary>
  /// <param name="localName">The local name of the attribute.</param>
  /// <param name="namespaceURI">The namespace URI of the attribute.</param>
  /// <returns>The attribute with the specified local name and namespace URI. If the attribute does not exist, this property returns `null`.</returns>
  public XmlAttribute ItemOf { get; }

  /// <summary>Inserts the specified attribute as the last node in the collection.</summary>
  /// <param name="node">The attribute to insert.</param>
  /// <exception cref="T:System.ArgumentException">`node` was created from a document different from the one that created this collection.</exception>
  /// <returns>The `XmlAttribute` to append to the collection.</returns>
  public XmlAttribute Append(XmlAttribute node);

  /// <summary>Copies all the `System.Xml.XmlAttribute` objects from this collection into the given array.</summary>
  /// <param name="array">The array that is the destination of the objects copied from this collection.</param>
  /// <param name="index">The index in the array where copying begins.</param>
  public void CopyTo(XmlAttribute[] array, int index);

  /// <summary>Inserts the specified attribute immediately after the specified reference attribute.</summary>
  /// <param name="newNode">The attribute to insert.</param>
  /// <param name="refNode">The reference attribute. `newNode` is placed after the `refNode`.</param>
  /// <exception cref="T:System.ArgumentException">The `newNode` was created from a document different from the one that created this collection. Or the `refNode` is not a member of this collection.</exception>
  /// <returns>The `XmlAttribute` to insert into the collection.</returns>
  public XmlAttribute InsertAfter(XmlAttribute newNode, XmlAttribute refNode);

  /// <summary>Inserts the specified attribute immediately before the specified reference attribute.</summary>
  /// <param name="newNode">The attribute to insert.</param>
  /// <param name="refNode">The reference attribute. `newNode` is placed before the `refNode`.</param>
  /// <exception cref="T:System.ArgumentException">The `newNode` was created from a document different from the one that created this collection. Or the `refNode` is not a member of this collection.</exception>
  /// <returns>The `XmlAttribute` to insert into the collection.</returns>
  public XmlAttribute InsertBefore(XmlAttribute newNode, XmlAttribute refNode);

  /// <summary>Inserts the specified attribute as the first node in the collection.</summary>
  /// <param name="node">The attribute to insert.</param>
  /// <returns>The `XmlAttribute` added to the collection.</returns>
  public XmlAttribute Prepend(XmlAttribute node);

  /// <summary>Removes the specified attribute from the collection.</summary>
  /// <param name="node">The attribute to remove.</param>
  /// <returns>The node removed or `null` if it is not found in the collection.</returns>
  public XmlAttribute Remove(XmlAttribute node);

  /// <summary>Removes all attributes from the collection.</summary>
  public void RemoveAll();

  /// <summary>Removes the attribute corresponding to the specified index from the collection.</summary>
  /// <param name="i">The index of the node to remove. The first node has index 0.</param>
  /// <returns>Returns `null` if there is no attribute at the specified index.</returns>
  public XmlAttribute RemoveAt(int i);

  /// <summary>Adds a `System.Xml.XmlNode` using its `System.Xml.XmlNode.Name` property.</summary>
  /// <param name="node">An attribute node to store in this collection. The node will later be accessible using the name of the node. If a node with that name is already present in the collection, it is replaced by the new one; otherwise, the node is appended to the end of the collection.</param>
  /// <exception cref="T:System.ArgumentException">`node` was created from a different `System.Xml.XmlDocument` than the one that created this collection. This `XmlAttributeCollection` is read-only.</exception>
  /// <exception cref="T:System.InvalidOperationException">`node` is an `System.Xml.XmlAttribute` that is already an attribute of another `System.Xml.XmlElement` object. To re-use attributes in other elements, you must clone the `XmlAttribute` objects you want to re-use.</exception>
  /// <returns>If the `node` replaces an existing node with the same name, the old node is returned; otherwise, the added node is returned.</returns>
  public XmlNode SetNamedItem(XmlNode node);
}
