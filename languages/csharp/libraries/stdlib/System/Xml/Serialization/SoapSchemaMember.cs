using System.Xml.Serialization;

/// <summary>Represents certain attributes of a XSD &lt;`part`&gt; element in a WSDL document for generating classes from the document.</summary>
public class SoapSchemaMember {

  /// <summary>Gets or sets a value that corresponds to the name attribute of the WSDL part element.</summary>
  /// <returns>The element name.</returns>
  public string MemberName { get; set; }

  /// <summary>Gets or sets a value that corresponds to the type attribute of the WSDL part element.</summary>
  /// <returns>An `System.Xml.XmlQualifiedName` that corresponds to the XML type.</returns>
  public XmlQualifiedName MemberType { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.SoapSchemaMember` class.</summary>
  public SoapSchemaMember();
}
