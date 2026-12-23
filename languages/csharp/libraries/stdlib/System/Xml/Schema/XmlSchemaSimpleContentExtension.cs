using System.Xml.Schema;

/// <summary>Represents the `extension` element for simple content from XML Schema as specified by the World Wide Web Consortium (W3C). This class can be used to derive simple types by extension. Such derivations are used to extend the simple type content of the element by adding attributes.</summary>
public class XmlSchemaSimpleContentExtension : XmlSchemaContent {

  /// <summary>Gets or sets the `XmlSchemaAnyAttribute` to be used for the attribute value.</summary>
  /// <returns>The `XmlSchemaAnyAttribute`. Optional.</returns>
  public XmlSchemaAnyAttribute AnyAttribute { get; set; }

  /// <summary>Gets the collection of `System.Xml.Schema.XmlSchemaAttribute` and `System.Xml.Schema.XmlSchemaAttributeGroupRef`.</summary>
  /// <returns>The collection of attributes for the `simpleType` element.</returns>
  public XmlSchemaObjectCollection Attributes { get; }

  /// <summary>Gets or sets the name of a built-in data type or simple type from which this type is extended.</summary>
  /// <returns>The base type name.</returns>
  public XmlQualifiedName BaseTypeName { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaSimpleContentExtension` class.</summary>
  public XmlSchemaSimpleContentExtension();
}
