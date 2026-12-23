using System.Xml.Serialization;

/// <summary>Specifies that the member (a field that returns an array of `System.Xml.XmlElement` or `System.Xml.XmlNode` objects) contains objects that represent any XML element that has no corresponding member in the object being serialized or deserialized.</summary>
public class XmlAnyElementAttribute : Attribute {

  /// <summary>Gets or sets the XML element name.</summary>
  /// <exception cref="T:System.InvalidOperationException">The element name of an array member does not match the element name specified by the `System.Xml.Serialization.XmlAnyElementAttribute.Name` property.</exception>
  /// <returns>The name of the XML element.</returns>
  public string Name { get; set; }

  /// <summary>Gets or sets the XML namespace generated in the XML document.</summary>
  /// <returns>An XML namespace.</returns>
  public string Namespace { get; set; }

  /// <summary>Gets or sets the explicit order in which the elements are serialized or deserialized.</summary>
  /// <returns>The order of the code generation.</returns>
  public int Order { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlAnyElementAttribute` class.</summary>
  public XmlAnyElementAttribute();

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlAnyElementAttribute` class and specifies the XML element name generated in the XML document.</summary>
  /// <param name="name">The name of the XML element that the `System.Xml.Serialization.XmlSerializer` generates.</param>
  public XmlAnyElementAttribute(string name);

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlAnyElementAttribute` class and specifies the XML element name generated in the XML document and its XML namespace.</summary>
  /// <param name="name">The name of the XML element that the `System.Xml.Serialization.XmlSerializer` generates.</param>
  /// <param name="ns">The XML namespace of the XML element.</param>
  public XmlAnyElementAttribute(string name, string ns);
}
