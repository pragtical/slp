using System.Xml.Schema;

/// <summary>The base class for all simple types and complex types.</summary>
public class XmlSchemaType : XmlSchemaAnnotated {

  /// <summary>Gets the post-compilation object type or the built-in XML Schema Definition Language (XSD) data type, simpleType element, or complexType element. This is a post-schema-compilation infoset property.</summary>
  /// <returns>The built-in XSD data type, simpleType element, or complexType element.</returns>
  public object BaseSchemaType { get; }

  /// <summary>Gets the post-compilation value for the base type of this schema type.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaType` object representing the base type of this schema type.</returns>
  public XmlSchemaType BaseXmlSchemaType { get; }

  /// <summary>Gets the post-compilation value for the data type of the complex type.</summary>
  /// <returns>The `System.Xml.Schema.XmlSchemaDatatype` post-schema-compilation value.</returns>
  public XmlSchemaDatatype Datatype { get; }

  /// <summary>Gets the post-compilation information on how this element was derived from its base type.</summary>
  /// <returns>One of the valid `System.Xml.Schema.XmlSchemaDerivationMethod` values.</returns>
  public XmlSchemaDerivationMethod DerivedBy { get; }

  /// <summary>Gets or sets the final attribute of the type derivation that indicates if further derivations are allowed.</summary>
  /// <returns>One of the valid `System.Xml.Schema.XmlSchemaDerivationMethod` values. The default is `System.Xml.Schema.XmlSchemaDerivationMethod.None`.</returns>
  public XmlSchemaDerivationMethod Final { get; set; }

  /// <summary>Gets the post-compilation value of the `System.Xml.Schema.XmlSchemaType.Final` property.</summary>
  /// <returns>The post-compilation value of the `System.Xml.Schema.XmlSchemaType.Final` property. The default is the `finalDefault` attribute value of the `schema` element.</returns>
  public XmlSchemaDerivationMethod FinalResolved { get; }

  /// <summary>Gets or sets a value indicating if this type has a mixed content model. This property is only valid in a complex type.</summary>
  /// <returns>`true` if the type has a mixed content model; otherwise, `false`. The default is `false`.</returns>
  public bool IsMixed { get; set; }

  /// <summary>Gets or sets the name of the type.</summary>
  /// <returns>The name of the type.</returns>
  public string Name { get; set; }

  /// <summary>Gets the qualified name for the type built from the `Name` attribute of this type. This is a post-schema-compilation property.</summary>
  /// <returns>The `System.Xml.XmlQualifiedName` for the type built from the `Name` attribute of this type.</returns>
  public XmlQualifiedName QualifiedName { get; }

  /// <summary>Gets the `System.Xml.Schema.XmlTypeCode` of the type.</summary>
  /// <returns>One of the `System.Xml.Schema.XmlTypeCode` values.</returns>
  public XmlTypeCode TypeCode { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaType` class.</summary>
  public XmlSchemaType();

  /// <summary>Returns an `System.Xml.Schema.XmlSchemaComplexType` that represents the built-in complex type of the complex type specified.</summary>
  /// <param name="typeCode">One of the `System.Xml.Schema.XmlTypeCode` values representing the complex type.</param>
  /// <returns>The `System.Xml.Schema.XmlSchemaComplexType` that represents the built-in complex type.</returns>
  public static XmlSchemaComplexType GetBuiltInComplexType(XmlTypeCode typeCode);

  /// <summary>Returns an `System.Xml.Schema.XmlSchemaComplexType` that represents the built-in complex type of the complex type specified by qualified name.</summary>
  /// <param name="qualifiedName">The `System.Xml.XmlQualifiedName` of the complex type.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.XmlQualifiedName` parameter is `null`.</exception>
  /// <returns>The `System.Xml.Schema.XmlSchemaComplexType` that represents the built-in complex type.</returns>
  public static XmlSchemaComplexType GetBuiltInComplexType(XmlQualifiedName qualifiedName);

  /// <summary>Returns an `System.Xml.Schema.XmlSchemaSimpleType` that represents the built-in simple type of the specified simple type.</summary>
  /// <param name="typeCode">One of the `System.Xml.Schema.XmlTypeCode` values representing the simple type.</param>
  /// <returns>The `System.Xml.Schema.XmlSchemaSimpleType` that represents the built-in simple type.</returns>
  public static XmlSchemaSimpleType GetBuiltInSimpleType(XmlTypeCode typeCode);

  /// <summary>Returns an `System.Xml.Schema.XmlSchemaSimpleType` that represents the built-in simple type of the simple type that is specified by the qualified name.</summary>
  /// <param name="qualifiedName">The `System.Xml.XmlQualifiedName` of the simple type.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.XmlQualifiedName` parameter is `null`.</exception>
  /// <returns>The `System.Xml.Schema.XmlSchemaSimpleType` that represents the built-in simple type.</returns>
  public static XmlSchemaSimpleType GetBuiltInSimpleType(XmlQualifiedName qualifiedName);

  /// <summary>Returns a value indicating if the derived schema type specified is derived from the base schema type specified.</summary>
  /// <param name="derivedType">The derived `System.Xml.Schema.XmlSchemaType` to test.</param>
  /// <param name="baseType">The base `System.Xml.Schema.XmlSchemaType` to test the derived `System.Xml.Schema.XmlSchemaType` against.</param>
  /// <param name="except">One of the `System.Xml.Schema.XmlSchemaDerivationMethod` values representing a type derivation method to exclude from testing.</param>
  /// <returns>`true` if the derived type is derived from the base type; otherwise, `false`.</returns>
  public static bool IsDerivedFrom(XmlSchemaType derivedType, XmlSchemaType baseType, XmlSchemaDerivationMethod except);
}
