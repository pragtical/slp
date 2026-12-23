using System.Xml.Schema;

/// <summary>Represents the `extension` element from XML Schema as specified by the World Wide Web Consortium (W3C). This class is for complex types with complex content model derived by extension. It extends the complex type by adding attributes or elements.</summary>
public class XmlSchemaComplexContentExtension : XmlSchemaContent {

  /// <summary>Gets or sets the `System.Xml.Schema.XmlSchemaAnyAttribute` component of the complex content model.</summary>
  /// <returns>The `System.Xml.Schema.XmlSchemaAnyAttribute` component of the complex content model.</returns>
  public XmlSchemaAnyAttribute AnyAttribute { get; set; }

  /// <summary>Gets the collection of attributes for the complex content. Contains `System.Xml.Schema.XmlSchemaAttribute` and `System.Xml.Schema.XmlSchemaAttributeGroupRef` elements.</summary>
  /// <returns>The collection of attributes for the complex content.</returns>
  public XmlSchemaObjectCollection Attributes { get; }

  /// <summary>Gets or sets the name of the complex type from which this type is derived by extension.</summary>
  /// <returns>The name of the complex type from which this type is derived by extension.</returns>
  public XmlQualifiedName BaseTypeName { get; set; }

  /// <summary>Gets or sets one of the `System.Xml.Schema.XmlSchemaGroupRef`, `System.Xml.Schema.XmlSchemaChoice`, `System.Xml.Schema.XmlSchemaAll`, or `System.Xml.Schema.XmlSchemaSequence` classes.</summary>
  /// <returns>One of the `System.Xml.Schema.XmlSchemaGroupRef`, `System.Xml.Schema.XmlSchemaChoice`, `System.Xml.Schema.XmlSchemaAll`, or `System.Xml.Schema.XmlSchemaSequence` classes.</returns>
  public XmlSchemaParticle Particle { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaComplexContentExtension` class.</summary>
  public XmlSchemaComplexContentExtension();
}
