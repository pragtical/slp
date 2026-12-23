using System.Xml.Schema;

/// <summary>Represents the `attributeGroup` element with the `ref` attribute from the XML Schema as specified by the World Wide Web Consortium (W3C). AttributesGroupRef is the reference for an attributeGroup, name property contains the attribute group being referenced.</summary>
public class XmlSchemaAttributeGroupRef : XmlSchemaAnnotated {

  /// <summary>Gets or sets the name of the referenced `attributeGroup` element.</summary>
  /// <returns>The name of the referenced attribute group. The value must be a QName.</returns>
  public XmlQualifiedName RefName { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaAttributeGroupRef` class.</summary>
  public XmlSchemaAttributeGroupRef();
}
