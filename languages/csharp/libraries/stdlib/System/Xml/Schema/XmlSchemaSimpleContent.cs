using System.Xml.Schema;

/// <summary>Represents the `simpleContent` element from XML Schema as specified by the World Wide Web Consortium (W3C). This class is for simple and complex types with simple content model.</summary>
public class XmlSchemaSimpleContent : XmlSchemaContentModel {

  /// <summary>Gets one of the `System.Xml.Schema.XmlSchemaSimpleContentRestriction` or `System.Xml.Schema.XmlSchemaSimpleContentExtension`.</summary>
  /// <returns>The content contained within the `XmlSchemaSimpleContentRestriction` or `XmlSchemaSimpleContentExtension` class.</returns>
  public XmlSchemaContent Content { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaSimpleContent` class.</summary>
  public XmlSchemaSimpleContent();
}
