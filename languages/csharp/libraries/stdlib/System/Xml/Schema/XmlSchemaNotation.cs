using System.Xml.Schema;

/// <summary>Represents the `notation` element from XML Schema as specified by the World Wide Web Consortium (W3C). An XML Schema `notation` declaration is a reconstruction of `XML 1.0 NOTATION` declarations. The purpose of notations is to describe the format of non-XML data within an XML document.</summary>
public class XmlSchemaNotation : XmlSchemaAnnotated {

  /// <summary>Gets or sets the name of the notation.</summary>
  /// <returns>The name of the notation.</returns>
  public string Name { get; set; }

  /// <summary>Gets or sets the `public` identifier.</summary>
  /// <returns>The `public` identifier. The value must be a valid Uniform Resource Identifier (URI).</returns>
  public string Public { get; set; }

  /// <summary>Gets or sets the `system` identifier.</summary>
  /// <returns>The `system` identifier. The value must be a valid URI.</returns>
  public string System { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaNotation` class.</summary>
  public XmlSchemaNotation();
}
