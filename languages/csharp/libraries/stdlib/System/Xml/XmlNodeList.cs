using System.Xml;

/// <summary>Represents an ordered collection of nodes.</summary>
public class XmlNodeList {

  /// <summary>Gets the number of nodes in the `XmlNodeList`.</summary>
  /// <returns>The number of nodes in the `XmlNodeList`.</returns>
  public int Count { get; }

  /// <summary>Gets a node at the given index.</summary>
  /// <param name="i">The zero-based index into the list of nodes.</param>
  /// <returns>The `System.Xml.XmlNode` with the specified index in the collection. If index is greater than or equal to the number of nodes in the list, this returns `null`.</returns>
  public XmlNode ItemOf { get; }

  /// <summary>Gets an enumerator that iterates through the collection of nodes.</summary>
  /// <returns>An enumerator used to iterate through the collection of nodes.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Retrieves a node at the given index.</summary>
  /// <param name="index">The zero-based index into the list of nodes.</param>
  /// <returns>The `System.Xml.XmlNode` with the specified index in the collection. If `index` is greater than or equal to the number of nodes in the list, this returns `null`.</returns>
  public XmlNode Item(int index);
}
