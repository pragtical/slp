using System.Xml.Schema;

/// <summary>Represents the `simpleType` element for simple content from XML Schema as specified by the World Wide Web Consortium (W3C). This class defines a simple type. Simple types can specify information and constraints for the value of attributes or elements with text-only content.</summary>
public class XmlSchemaSimpleType : XmlSchemaType {

  /// <summary>Gets or sets one of `System.Xml.Schema.XmlSchemaSimpleTypeUnion`, `System.Xml.Schema.XmlSchemaSimpleTypeList`, or `System.Xml.Schema.XmlSchemaSimpleTypeRestriction`.</summary>
  /// <returns>One of `XmlSchemaSimpleTypeUnion`, `XmlSchemaSimpleTypeList`, or `XmlSchemaSimpleTypeRestriction`.</returns>
  public XmlSchemaSimpleTypeContent Content { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaSimpleType` class.</summary>
  public XmlSchemaSimpleType();
}
