using System.Xml.Schema;

/// <summary>Represents the `restriction` element for simple types from XML Schema as specified by the World Wide Web Consortium (W3C). This class can be used restricting `simpleType` element.</summary>
public class XmlSchemaSimpleTypeRestriction : XmlSchemaSimpleTypeContent {

  /// <summary>Gets or sets information on the base type.</summary>
  /// <returns>The base type for the `simpleType` element.</returns>
  public XmlSchemaSimpleType BaseType { get; set; }

  /// <summary>Gets or sets the name of the qualified base type.</summary>
  /// <returns>The qualified name of the simple type restriction base type.</returns>
  public XmlQualifiedName BaseTypeName { get; set; }

  /// <summary>Gets or sets an Xml Schema facet.</summary>
  /// <returns>One of the following facet classes: `System.Xml.Schema.XmlSchemaLengthFacet`, `System.Xml.Schema.XmlSchemaMinLengthFacet`, `System.Xml.Schema.XmlSchemaMaxLengthFacet`, `System.Xml.Schema.XmlSchemaPatternFacet`, `System.Xml.Schema.XmlSchemaEnumerationFacet`, `System.Xml.Schema.XmlSchemaMaxInclusiveFacet`, `System.Xml.Schema.XmlSchemaMaxExclusiveFacet`, `System.Xml.Schema.XmlSchemaMinInclusiveFacet`, `System.Xml.Schema.XmlSchemaMinExclusiveFacet`, `System.Xml.Schema.XmlSchemaFractionDigitsFacet`, `System.Xml.Schema.XmlSchemaTotalDigitsFacet`, `System.Xml.Schema.XmlSchemaWhiteSpaceFacet`.</returns>
  public XmlSchemaObjectCollection Facets { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaSimpleTypeRestriction` class.</summary>
  public XmlSchemaSimpleTypeRestriction();
}
