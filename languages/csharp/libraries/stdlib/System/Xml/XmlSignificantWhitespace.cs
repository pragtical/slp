using System.Xml;

/// <summary>Represents white space between markup in a mixed content node or white space within an xml:space= 'preserve' scope. This is also referred to as significant white space.</summary>
public class XmlSignificantWhitespace : XmlCharacterData {

  /// <summary>Gets the local name of the node.</summary>
  /// <returns>For `XmlSignificantWhitespace` nodes, this property returns `#significant-whitespace`.</returns>
  public string LocalName { get; }

  /// <summary>Gets the qualified name of the node.</summary>
  /// <returns>For `XmlSignificantWhitespace` nodes, this property returns `#significant-whitespace`.</returns>
  public string Name { get; }

  /// <summary>Gets the type of the current node.</summary>
  /// <returns>For `XmlSignificantWhitespace` nodes, this value is XmlNodeType.SignificantWhitespace.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets the parent of the current node.</summary>
  /// <returns>The `System.Xml.XmlNode` parent node of the current node.</returns>
  public XmlNode ParentNode { get; }

  /// <summary>Gets the text node that immediately precedes this node.</summary>
  /// <returns>Returns `System.Xml.XmlNode`.</returns>
  public XmlNode PreviousText { get; }

  /// <summary>Gets or sets the value of the node.</summary>
  /// <exception cref="T:System.ArgumentException">Setting `Value` to invalid white space characters.</exception>
  /// <returns>The white space characters found in the node.</returns>
  public string Value { get; set; }

  /// <summary>Creates a duplicate of this node.</summary>
  /// <param name="deep">`true` to recursively clone the subtree under the specified node; `false` to clone only the node itself. For significant white space nodes, the cloned node always includes the data value, regardless of the parameter setting.</param>
  /// <returns>The cloned node.</returns>
  public XmlNode CloneNode(bool deep);

  /// <summary>Saves all the children of the node to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteContentTo(XmlWriter w);

  /// <summary>Saves the node to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteTo(XmlWriter w);
}
