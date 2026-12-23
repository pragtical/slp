using System.Xml.Serialization;

/// <summary>Specifies that the public member value be serialized by the `System.Xml.Serialization.XmlSerializer` as an encoded SOAP XML element.</summary>
public class SoapElementAttribute : Attribute {

  /// <summary>Gets or sets the XML Schema definition language (XSD) data type of the generated XML element.</summary>
  /// <returns>One of the XML Schema data types.</returns>
  public string DataType { get; set; }

  /// <summary>Gets or sets the name of the generated XML element.</summary>
  /// <returns>The name of the generated XML element. The default is the member identifier.</returns>
  public string ElementName { get; set; }

  /// <summary>Gets or sets a value that indicates whether the `System.Xml.Serialization.XmlSerializer` must serialize a member that has the `xsi:null` attribute set to "1".</summary>
  /// <returns>`true` if the `System.Xml.Serialization.XmlSerializer` generates the `xsi:null` attribute; otherwise, `false`.</returns>
  public bool IsNullable { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.SoapElementAttribute` class.</summary>
  public SoapElementAttribute();

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.SoapElementAttribute` class and specifies the name of the XML element.</summary>
  /// <param name="elementName">The XML element name of the serialized member.</param>
  public SoapElementAttribute(string elementName);
}
