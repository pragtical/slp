using System.Xml.Schema;

/// <summary>Represents the `attributeGroup` element from the XML Schema as specified by the World Wide Web Consortium (W3C). AttributesGroups provides a mechanism to group a set of attribute declarations so that they can be incorporated as a group into complex type definitions.</summary>
public class XmlSchemaAttributeGroup : XmlSchemaAnnotated {

  /// <summary>Gets or sets the `System.Xml.Schema.XmlSchemaAnyAttribute` component of the attribute group.</summary>
  /// <returns>The World Wide Web Consortium (W3C) `anyAttribute` element.</returns>
  public XmlSchemaAnyAttribute AnyAttribute { get; set; }

  /// <summary>Gets the collection of attributes for the attribute group. Contains `XmlSchemaAttribute` and `XmlSchemaAttributeGroupRef` elements.</summary>
  /// <returns>The collection of attributes for the attribute group.</returns>
  public XmlSchemaObjectCollection Attributes { get; }

  /// <summary>Gets or sets the name of the attribute group.</summary>
  /// <returns>The name of the attribute group.</returns>
  public string Name { get; set; }

  /// <summary>Gets the qualified name of the attribute group.</summary>
  /// <returns>The qualified name of the attribute group.</returns>
  public XmlQualifiedName QualifiedName { get; }

  /// <summary>Gets the redefined attribute group property from the XML Schema.</summary>
  /// <returns>The redefined attribute group property.</returns>
  public XmlSchemaAttributeGroup RedefinedAttributeGroup { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaAttributeGroup` class.</summary>
  public XmlSchemaAttributeGroup();
}
