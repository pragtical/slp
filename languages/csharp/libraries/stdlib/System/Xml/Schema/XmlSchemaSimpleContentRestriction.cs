using System.Xml.Schema;

/// <summary>Represents the `restriction` element for simple content from XML Schema as specified by the World Wide Web Consortium (W3C). This class can be used to derive simple types by restriction. Such derivations can be used to restrict the range of values for the element to a subset of the values specified in the inherited simple type.</summary>
public class XmlSchemaSimpleContentRestriction : XmlSchemaContent {

  /// <summary>Gets or sets an `System.Xml.Schema.XmlSchemaAnyAttribute` to be used for the attribute value.</summary>
  /// <returns>The `System.Xml.Schema.XmlSchemaAnyAttribute` for the attribute value. Optional.</returns>
  public XmlSchemaAnyAttribute AnyAttribute { get; set; }

  /// <summary>Gets the `System.Xml.Schema.XmlSchemaAttribute` and `System.Xml.Schema.XmlSchemaAttributeGroupRef` collection of attributes for the simple type.</summary>
  /// <returns>The collection of attributes for a simple type.</returns>
  public XmlSchemaObjectCollection Attributes { get; }

  /// <summary>Gets or sets the simple type base value.</summary>
  /// <returns>The simple type base value.</returns>
  public XmlSchemaSimpleType BaseType { get; set; }

  /// <summary>Gets or sets the name of the built-in data type or simple type from which this type is derived.</summary>
  /// <returns>The name of the base type.</returns>
  public XmlQualifiedName BaseTypeName { get; set; }

  /// <summary>Gets or sets an Xml Schema facet.</summary>
  /// <returns>One of the following facet classes: `System.Xml.Schema.XmlSchemaLengthFacet`, `System.Xml.Schema.XmlSchemaMinLengthFacet`, `System.Xml.Schema.XmlSchemaMaxLengthFacet`, `System.Xml.Schema.XmlSchemaPatternFacet`, `System.Xml.Schema.XmlSchemaEnumerationFacet`, `System.Xml.Schema.XmlSchemaMaxInclusiveFacet`, `System.Xml.Schema.XmlSchemaMaxExclusiveFacet`, `System.Xml.Schema.XmlSchemaMinInclusiveFacet`, `System.Xml.Schema.XmlSchemaMinExclusiveFacet`, `System.Xml.Schema.XmlSchemaFractionDigitsFacet`, `System.Xml.Schema.XmlSchemaTotalDigitsFacet`, `System.Xml.Schema.XmlSchemaWhiteSpaceFacet`.</returns>
  public XmlSchemaObjectCollection Facets { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaSimpleContentRestriction` class.</summary>
  public XmlSchemaSimpleContentRestriction();
}
