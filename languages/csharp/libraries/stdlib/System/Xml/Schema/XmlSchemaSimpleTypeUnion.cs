using System.Xml.Schema;

/// <summary>Represents the `union` element for simple types from XML Schema as specified by the World Wide Web Consortium (W3C). A `union` datatype can be used to specify the content of a `simpleType`. The value of the `simpleType` element must be any one of a set of alternative datatypes specified in the union. Union types are always derived types and must comprise at least two alternative datatypes.</summary>
public class XmlSchemaSimpleTypeUnion : XmlSchemaSimpleTypeContent {

  /// <summary>Gets an array of `System.Xml.Schema.XmlSchemaSimpleType` objects representing the type of the `simpleType` element based on the `System.Xml.Schema.XmlSchemaSimpleTypeUnion.BaseTypes` and `System.Xml.Schema.XmlSchemaSimpleTypeUnion.MemberTypes` values of the simple type.</summary>
  /// <returns>An array of `System.Xml.Schema.XmlSchemaSimpleType` objects representing the type of the `simpleType` element.</returns>
  public XmlSchemaSimpleType[] BaseMemberTypes { get; }

  /// <summary>Gets the collection of base types.</summary>
  /// <returns>The collection of simple type base values.</returns>
  public XmlSchemaObjectCollection BaseTypes { get; }

  /// <summary>Gets or sets the array of qualified member names of built-in data types or `simpleType` elements defined in this schema (or another schema indicated by the specified namespace).</summary>
  /// <returns>An array that consists of a list of members of built-in data types or simple types.</returns>
  public XmlQualifiedName[] MemberTypes { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaSimpleTypeUnion` class.</summary>
  public XmlSchemaSimpleTypeUnion();
}
