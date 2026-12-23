using System.Xml.Schema;

/// <summary>Represents the `element` element from XML Schema as specified by the World Wide Web Consortium (W3C). This class is the base class for all particle types and is used to describe an element in an XML document.</summary>
public class XmlSchemaElement : XmlSchemaParticle {

  /// <summary>Gets or sets a `Block` derivation.</summary>
  /// <returns>The attribute used to block a type derivation. Default value is `XmlSchemaDerivationMethod.None`. Optional.</returns>
  public XmlSchemaDerivationMethod Block { get; set; }

  /// <summary>Gets the post-compilation value of the `Block` property.</summary>
  /// <returns>The post-compilation value of the `Block` property. The default is the `BlockDefault` value on the `schema` element.</returns>
  public XmlSchemaDerivationMethod BlockResolved { get; }

  /// <summary>Gets the collection of constraints on the element.</summary>
  /// <returns>The collection of constraints.</returns>
  public XmlSchemaObjectCollection Constraints { get; }

  /// <summary>Gets or sets the default value of the element if its content is a simple type or content of the element is `textOnly`.</summary>
  /// <returns>The default value for the element. The default is a null reference. Optional.</returns>
  public string DefaultValue { get; set; }

  /// <summary>Gets an `System.Xml.Schema.XmlSchemaType` object representing the type of the element based on the `System.Xml.Schema.XmlSchemaElement.SchemaType` or `System.Xml.Schema.XmlSchemaElement.SchemaTypeName` values of the element.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaType` object.</returns>
  public XmlSchemaType ElementSchemaType { get; }

  /// <summary>Gets a common language runtime (CLR) object based on the `System.Xml.Schema.XmlSchemaElement` or `System.Xml.Schema.XmlSchemaElement` of the element, which holds the post-compilation value of the `ElementType` property.</summary>
  /// <returns>The common language runtime object. The post-compilation value of the `ElementType` property.</returns>
  public object ElementType { get; }

  /// <summary>Gets or sets the `Final` property to indicate that no further derivations are allowed.</summary>
  /// <returns>The `Final` property. The default is `XmlSchemaDerivationMethod.None`. Optional.</returns>
  public XmlSchemaDerivationMethod Final { get; set; }

  /// <summary>Gets the post-compilation value of the `Final` property.</summary>
  /// <returns>The post-compilation value of the `Final` property. Default value is the `FinalDefault` value on the `schema` element.</returns>
  public XmlSchemaDerivationMethod FinalResolved { get; }

  /// <summary>Gets or sets the fixed value.</summary>
  /// <returns>The fixed value that is predetermined and unchangeable. The default is a null reference. Optional.</returns>
  public string FixedValue { get; set; }

  /// <summary>Gets or sets the form for the element.</summary>
  /// <returns>The form for the element. The default is the `System.Xml.Schema.XmlSchema.ElementFormDefault` value. Optional.</returns>
  public XmlSchemaForm Form { get; set; }

  /// <summary>Gets or sets information to indicate if the element can be used in an instance document.</summary>
  /// <returns>If `true`, the element cannot appear in the instance document. The default is `false`. Optional.</returns>
  public bool IsAbstract { get; set; }

  /// <summary>Gets or sets information that indicates if `xsi:nil` can occur in the instance data. Indicates if an explicit nil value can be assigned to the element.</summary>
  /// <returns>If nillable is `true`, this enables an instance of the element to have the `nil` attribute set to `true`. The `nil` attribute is defined as part of the XML Schema namespace for instances. The default is `false`. Optional.</returns>
  public bool IsNillable { get; set; }

  /// <summary>Gets or sets the name of the element.</summary>
  /// <returns>The name of the element. The default is `String.Empty`.</returns>
  public string Name { get; set; }

  /// <summary>Gets the actual qualified name for the given element.</summary>
  /// <returns>The qualified name of the element. The post-compilation value of the `QualifiedName` property.</returns>
  public XmlQualifiedName QualifiedName { get; }

  /// <summary>Gets or sets the reference name of an element declared in this schema (or another schema indicated by the specified namespace).</summary>
  /// <returns>The reference name of the element.</returns>
  public XmlQualifiedName RefName { get; set; }

  /// <summary>Gets or sets the type of the element. This can either be a complex type or a simple type.</summary>
  /// <returns>The type of the element.</returns>
  public XmlSchemaType SchemaType { get; set; }

  /// <summary>Gets or sets the name of a built-in data type defined in this schema or another schema indicated by the specified namespace.</summary>
  /// <returns>The name of the built-in data type.</returns>
  public XmlQualifiedName SchemaTypeName { get; set; }

  /// <summary>Gets or sets the name of an element that is being substituted by this element.</summary>
  /// <returns>The qualified name of an element that is being substituted by this element. Optional.</returns>
  public XmlQualifiedName SubstitutionGroup { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaElement` class.</summary>
  public XmlSchemaElement();
}
