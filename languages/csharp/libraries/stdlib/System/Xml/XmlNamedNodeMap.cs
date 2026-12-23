using System.Xml;

/// <summary>Represents a collection of nodes that can be accessed by name or index.</summary>
public class XmlNamedNodeMap {

  /// <summary>Gets the number of nodes in the `XmlNamedNodeMap`.</summary>
  /// <returns>The number of nodes.</returns>
  public int Count { get; }

  /// <summary>Provides support for the "foreach" style iteration over the collection of nodes in the `XmlNamedNodeMap`.</summary>
  /// <returns>An enumerator object.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Retrieves an `System.Xml.XmlNode` specified by name.</summary>
  /// <param name="name">The qualified name of the node to retrieve. It is matched against the `System.Xml.XmlNode.Name` property of the matching node.</param>
  /// <returns>An `XmlNode` with the specified name or `null` if a matching node is not found.</returns>
  public XmlNode GetNamedItem(string name);

  /// <summary>Retrieves a node with the matching `System.Xml.XmlNode.LocalName` and `System.Xml.XmlNode.NamespaceURI`.</summary>
  /// <param name="localName">The local name of the node to retrieve.</param>
  /// <param name="namespaceURI">The namespace Uniform Resource Identifier (URI) of the node to retrieve.</param>
  /// <returns>An `System.Xml.XmlNode` with the matching local name and namespace URI or `null` if a matching node was not found.</returns>
  public XmlNode GetNamedItem(string localName, string namespaceURI);

  /// <summary>Retrieves the node at the specified index in the `XmlNamedNodeMap`.</summary>
  /// <param name="index">The index position of the node to retrieve from the `XmlNamedNodeMap`. The index is zero-based; therefore, the index of the first node is 0 and the index of the last node is `System.Xml.XmlNamedNodeMap.Count` -1.</param>
  /// <returns>The `System.Xml.XmlNode` at the specified index. If `index` is less than 0 or greater than or equal to the `System.Xml.XmlNamedNodeMap.Count` property, `null` is returned.</returns>
  public XmlNode Item(int index);

  /// <summary>Removes the node from the `XmlNamedNodeMap`.</summary>
  /// <param name="name">The qualified name of the node to remove. The name is matched against the `System.Xml.XmlNode.Name` property of the matching node.</param>
  /// <returns>The `XmlNode` removed from this `XmlNamedNodeMap` or `null` if a matching node was not found.</returns>
  public XmlNode RemoveNamedItem(string name);

  /// <summary>Removes a node with the matching `System.Xml.XmlNode.LocalName` and `System.Xml.XmlNode.NamespaceURI`.</summary>
  /// <param name="localName">The local name of the node to remove.</param>
  /// <param name="namespaceURI">The namespace URI of the node to remove.</param>
  /// <returns>The `System.Xml.XmlNode` removed or `null` if a matching node was not found.</returns>
  public XmlNode RemoveNamedItem(string localName, string namespaceURI);

  /// <summary>Adds an `System.Xml.XmlNode` using its `System.Xml.XmlNode.Name` property.</summary>
  /// <param name="node">An `XmlNode` to store in the `XmlNamedNodeMap`. If a node with that name is already present in the map, it is replaced by the new one.</param>
  /// <exception cref="T:System.ArgumentException">The `node` was created from a different `System.Xml.XmlDocument` than the one that created the `XmlNamedNodeMap`; or the `XmlNamedNodeMap` is read-only.</exception>
  /// <returns>If the `node` replaces an existing node with the same name, the old node is returned; otherwise, `null` is returned.</returns>
  public XmlNode SetNamedItem(XmlNode node);
}
