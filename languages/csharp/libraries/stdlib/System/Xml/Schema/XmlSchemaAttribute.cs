using System.Xml.Schema;

/// <summary>Represents the `attribute` element from the XML Schema as specified by the World Wide Web Consortium (W3C). Attributes provide additional information for other document elements. The attribute tag is nested between the tags of a document's element for the schema. The XML document displays attributes as named items in the opening tag of an element.</summary>
public class XmlSchemaAttribute : XmlSchemaAnnotated {

  /// <summary>Gets an `System.Xml.Schema.XmlSchemaSimpleType` object representing the type of the attribute based on the `System.Xml.Schema.XmlSchemaAttribute.SchemaType` or `System.Xml.Schema.XmlSchemaAttribute.SchemaTypeName` of the attribute.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaSimpleType` object.</returns>
  public XmlSchemaSimpleType AttributeSchemaType { get; }

  /// <summary>Gets the common language runtime (CLR) object based on the `System.Xml.Schema.XmlSchemaAttribute.SchemaType` or `System.Xml.Schema.XmlSchemaAttribute.SchemaTypeName` of the attribute that holds the post-compilation value of the `AttributeType` property.</summary>
  /// <returns>The common runtime library (CLR) object that holds the post-compilation value of the `AttributeType` property.</returns>
  public object AttributeType { get; }

  /// <summary>Gets or sets the default value for the attribute.</summary>
  /// <returns>The default value for the attribute. The default is a null reference. Optional.</returns>
  public string DefaultValue { get; set; }

  /// <summary>Gets or sets the fixed value for the attribute.</summary>
  /// <returns>The fixed value for the attribute. The default is null. Optional.</returns>
  public string FixedValue { get; set; }

  /// <summary>Gets or sets the form for the attribute.</summary>
  /// <returns>One of the `System.Xml.Schema.XmlSchemaForm` values. The default is the value of the `System.Xml.Schema.XmlSchema.AttributeFormDefault` of the schema element containing the attribute. Optional.</returns>
  public XmlSchemaForm Form { get; set; }

  /// <summary>Gets or sets the name of the attribute.</summary>
  /// <returns>The name of the attribute.</returns>
  public string Name { get; set; }

  /// <summary>Gets the qualified name for the attribute.</summary>
  /// <returns>The post-compilation value of the `QualifiedName` property.</returns>
  public XmlQualifiedName QualifiedName { get; }

  /// <summary>Gets or sets the name of an attribute declared in this schema (or another schema indicated by the specified namespace).</summary>
  /// <returns>The name of the attribute declared.</returns>
  public XmlQualifiedName RefName { get; set; }

  /// <summary>Gets or sets the attribute type to a simple type.</summary>
  /// <returns>The simple type defined in this schema.</returns>
  public XmlSchemaSimpleType SchemaType { get; set; }

  /// <summary>Gets or sets the name of the simple type defined in this schema (or another schema indicated by the specified namespace).</summary>
  /// <returns>The name of the simple type.</returns>
  public XmlQualifiedName SchemaTypeName { get; set; }

  /// <summary>Gets or sets information about how the attribute is used.</summary>
  /// <returns>One of the following values: None, Prohibited, Optional, or Required. The default is Optional. Optional.</returns>
  public XmlSchemaUse Use { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaAttribute` class.</summary>
  public XmlSchemaAttribute();
}
