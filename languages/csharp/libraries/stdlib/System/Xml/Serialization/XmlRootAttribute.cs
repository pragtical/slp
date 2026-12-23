using System.Xml.Serialization;

/// <summary>Controls XML serialization of the attribute target as an XML root element.</summary>
public class XmlRootAttribute : Attribute {

  /// <summary>Gets or sets the XSD data type of the XML root element.</summary>
  /// <returns>An XSD (XML Schema Document) data type.</returns>
  public string DataType { get; set; }

  /// <summary>Gets or sets the name of the XML element that is generated and recognized by the `System.Xml.Serialization.XmlSerializer` class's `System.Xml.Serialization.XmlSerializer.Serialize(System.IO.TextWriter,System.Object)` and `System.Xml.Serialization.XmlSerializer.Deserialize(System.IO.Stream)` methods, respectively.</summary>
  /// <returns>The name of the XML root element that is generated and recognized in an XML-document instance. The default is the name of the serialized class.</returns>
  public string ElementName { get; set; }

  /// <summary>Gets or sets a value that indicates whether the `System.Xml.Serialization.XmlSerializer` must serialize a member that is set to `null` into the `xsi:nil` attribute set to `true`.</summary>
  /// <returns>`true` if the `System.Xml.Serialization.XmlSerializer` generates the `xsi:nil` attribute; otherwise, `false`.</returns>
  public bool IsNullable { get; set; }

  /// <summary>Gets or sets the namespace for the XML root element.</summary>
  /// <returns>The namespace for the XML element.</returns>
  public string Namespace { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlRootAttribute` class.</summary>
  public XmlRootAttribute();

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlRootAttribute` class and specifies the name of the XML root element.</summary>
  /// <param name="elementName">The name of the XML root element.</param>
  public XmlRootAttribute(string elementName);
}
