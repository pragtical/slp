using System.Xml.Schema;

/// <summary>Represents the `complexContent` element from XML Schema as specified by the World Wide Web Consortium (W3C). This class represents the complex content model for complex types. It contains extensions or restrictions on a complex type that has either only elements or mixed content.</summary>
public class XmlSchemaComplexContent : XmlSchemaContentModel {

  /// <summary>Gets or sets the content.</summary>
  /// <returns>One of either the `System.Xml.Schema.XmlSchemaComplexContentRestriction` or `System.Xml.Schema.XmlSchemaComplexContentExtension` classes.</returns>
  public XmlSchemaContent Content { get; set; }

  /// <summary>Gets or sets information that determines if the type has a mixed content model.</summary>
  /// <returns>If this property is `true`, character data is allowed to appear between the child elements of the complex type (mixed content model). The default is `false`. Optional.</returns>
  public bool IsMixed { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaComplexContent` class.</summary>
  public XmlSchemaComplexContent();
}
