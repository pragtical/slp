using System.Xml;

/// <summary>Represents the XML declaration node &lt;?xml version='1.0'...?&gt;.</summary>
public class XmlDeclaration : XmlLinkedNode {

  /// <summary>Gets or sets the encoding level of the XML document.</summary>
  /// <returns>The valid character encoding name. The most commonly supported character encoding names for XML are the following: ``` Category`` Encoding Names```` Unicode`` UTF-8, UTF-16```` ISO 10646`` ISO-10646-UCS-2, ISO-10646-UCS-4```` ISO 8859`` ISO-8859-n (where "n" is a digit from 1 to 9)```` JIS X-0208-1997`` ISO-2022-JP, Shift_JIS, EUC-JP``` This value is optional. If a value is not set, this property returns String.Empty. If an encoding attribute is not included, UTF-8 encoding is assumed when the document is written or saved out.</returns>
  public string Encoding { get; set; }

  /// <summary>Gets or sets the concatenated values of the `XmlDeclaration`.</summary>
  /// <returns>The concatenated values of the `XmlDeclaration` (that is, everything between `&lt;?xml` and `?&gt;`).</returns>
  public string InnerText { get; set; }

  /// <summary>Gets the local name of the node.</summary>
  /// <returns>For `XmlDeclaration` nodes, the local name is `xml`.</returns>
  public string LocalName { get; }

  /// <summary>Gets the qualified name of the node.</summary>
  /// <returns>For `XmlDeclaration` nodes, the name is `xml`.</returns>
  public string Name { get; }

  /// <summary>Gets the type of the current node.</summary>
  /// <returns>For `XmlDeclaration` nodes, this value is XmlNodeType.XmlDeclaration.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets or sets the value of the standalone attribute.</summary>
  /// <returns>Valid values are `yes` if all entity declarations required by the XML document are contained within the document or `no` if an external document type definition (DTD) is required. If a standalone attribute is not present in the XML declaration, this property returns String.Empty.</returns>
  public string Standalone { get; set; }

  /// <summary>Gets or sets the value of the `XmlDeclaration`.</summary>
  /// <returns>The contents of the `XmlDeclaration` (that is, everything between `&lt;?xml` and `?&gt;`).</returns>
  public string Value { get; set; }

  /// <summary>Gets the XML version of the document.</summary>
  /// <returns>The value is always `1.0`.</returns>
  public string Version { get; }

  /// <summary>Creates a duplicate of this node.</summary>
  /// <param name="deep">`true` to recursively clone the subtree under the specified node; `false` to clone only the node itself. Because `XmlDeclaration` nodes do not have children, the cloned node always includes the data value, regardless of the parameter setting.</param>
  /// <returns>The cloned node.</returns>
  public XmlNode CloneNode(bool deep);

  /// <summary>Saves the children of the node to the specified `System.Xml.XmlWriter`. Because `XmlDeclaration` nodes do not have children, this method has no effect.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteContentTo(XmlWriter w);

  /// <summary>Saves the node to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteTo(XmlWriter w);
}
