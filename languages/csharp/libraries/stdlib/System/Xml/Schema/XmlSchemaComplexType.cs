using System.Xml.Schema;

/// <summary>Represents the `complexType` element from XML Schema as specified by the World Wide Web Consortium (W3C). This class defines a complex type that determines the set of attributes and content of an element.</summary>
public class XmlSchemaComplexType : XmlSchemaType {

  /// <summary>Gets or sets the value for the `System.Xml.Schema.XmlSchemaAnyAttribute` component of the complex type.</summary>
  /// <returns>The `System.Xml.Schema.XmlSchemaAnyAttribute` component of the complex type.</returns>
  public XmlSchemaAnyAttribute AnyAttribute { get; set; }

  /// <summary>Gets the collection of attributes for the complex type.</summary>
  /// <returns>Contains `System.Xml.Schema.XmlSchemaAttribute` and `System.Xml.Schema.XmlSchemaAttributeGroupRef` classes.</returns>
  public XmlSchemaObjectCollection Attributes { get; }

  /// <summary>Gets the collection of all the complied attributes of this complex type and its base types.</summary>
  /// <returns>The collection of all the attributes from this complex type and its base types. The post-compilation value of the `AttributeUses` property.</returns>
  public XmlSchemaObjectTable AttributeUses { get; }

  /// <summary>Gets the post-compilation value for `anyAttribute` for this complex type and its base type(s).</summary>
  /// <returns>The post-compilation value of the `anyAttribute` element.</returns>
  public XmlSchemaAnyAttribute AttributeWildcard { get; }

  /// <summary>Gets or sets the `block` attribute.</summary>
  /// <returns>The `block` attribute prevents a complex type from being used in the specified type of derivation. The default is `XmlSchemaDerivationMethod.None`. Optional.</returns>
  public XmlSchemaDerivationMethod Block { get; set; }

  /// <summary>Gets the value after the type has been compiled to the post-schema-validation information set (infoset). This value indicates how the type is enforced when `xsi:type` is used in the instance document.</summary>
  /// <returns>The post-schema-validated infoset value. The default is `BlockDefault` value on the `schema` element.</returns>
  public XmlSchemaDerivationMethod BlockResolved { get; }

  /// <summary>Gets or sets the post-compilation `System.Xml.Schema.XmlSchemaContentModel` of this complex type.</summary>
  /// <returns>The content model type that is one of the `System.Xml.Schema.XmlSchemaSimpleContent` or `System.Xml.Schema.XmlSchemaComplexContent` classes.</returns>
  public XmlSchemaContentModel ContentModel { get; set; }

  /// <summary>Gets the content model of the complex type that holds the post-compilation value.</summary>
  /// <returns>The post-compilation value of the content model for the complex type.</returns>
  public XmlSchemaContentType ContentType { get; }

  /// <summary>Gets the particle that holds the post-compilation value of the `System.Xml.Schema.XmlSchemaComplexType.ContentType` particle.</summary>
  /// <returns>The particle for the content type. The post-compilation value of the `System.Xml.Schema.XmlSchemaComplexType.ContentType` particle.</returns>
  public XmlSchemaParticle ContentTypeParticle { get; }

  /// <summary>Gets or sets the information that determines if the `complexType` element can be used in the instance document.</summary>
  /// <returns>If `true`, an element cannot use this `complexType` element directly and must use a complex type that is derived from this `complexType` element. The default is `false`. Optional.</returns>
  public bool IsAbstract { get; set; }

  /// <summary>Gets or sets information that determines if the complex type has a mixed content model (markup within the content).</summary>
  /// <returns>`true`, if character data can appear between child elements of this complex type; otherwise, `false`. The default is `false`. Optional.</returns>
  public bool IsMixed { get; set; }

  /// <summary>Gets or sets the compositor type as one of the `System.Xml.Schema.XmlSchemaGroupRef`, `System.Xml.Schema.XmlSchemaChoice`, `System.Xml.Schema.XmlSchemaAll`, or `System.Xml.Schema.XmlSchemaSequence` classes.</summary>
  /// <returns>The compositor type.</returns>
  public XmlSchemaParticle Particle { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaComplexType` class.</summary>
  public XmlSchemaComplexType();
}
