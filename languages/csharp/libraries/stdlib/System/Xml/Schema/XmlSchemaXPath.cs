using System.Xml.Schema;

/// <summary>Represents the World Wide Web Consortium (W3C) `selector` element.</summary>
public class XmlSchemaXPath : XmlSchemaAnnotated {

  /// <summary>Gets or sets the attribute for the XPath expression.</summary>
  /// <returns>The string attribute value for the XPath expression.</returns>
  public string XPath { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaXPath` class.</summary>
  public XmlSchemaXPath();
}
