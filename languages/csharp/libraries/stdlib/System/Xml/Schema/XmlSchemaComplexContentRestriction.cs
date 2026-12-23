using System.Xml.Schema;

/// <summary>Represents the `restriction` element from XML Schema as specified by the World Wide Web Consortium (W3C). This class is for complex types with a complex content model derived by restriction. It restricts the contents of the complex type to a subset of the inherited complex type.</summary>
public class XmlSchemaComplexContentRestriction : XmlSchemaContent {

  /// <summary>Gets or sets the `System.Xml.Schema.XmlSchemaAnyAttribute` component of the complex content model.</summary>
  /// <returns>The `System.Xml.Schema.XmlSchemaAnyAttribute` component of the complex content model.</returns>
  public XmlSchemaAnyAttribute AnyAttribute { get; set; }

  /// <summary>Gets the collection of attributes for the complex type. Contains the `System.Xml.Schema.XmlSchemaAttribute` and `System.Xml.Schema.XmlSchemaAttributeGroupRef` elements.</summary>
  /// <returns>The collection of attributes for the complex type.</returns>
  public XmlSchemaObjectCollection Attributes { get; }

  /// <summary>Gets or sets the name of a complex type from which this type is derived by restriction.</summary>
  /// <returns>The name of the complex type from which this type is derived by restriction.</returns>
  public XmlQualifiedName BaseTypeName { get; set; }

  /// <summary>Gets or sets one of the `System.Xml.Schema.XmlSchemaGroupRef`, `System.Xml.Schema.XmlSchemaChoice`, `System.Xml.Schema.XmlSchemaAll`, or `System.Xml.Schema.XmlSchemaSequence` classes.</summary>
  /// <returns>One of the `System.Xml.Schema.XmlSchemaGroupRef`, `System.Xml.Schema.XmlSchemaChoice`, `System.Xml.Schema.XmlSchemaAll`, or `System.Xml.Schema.XmlSchemaSequence` classes.</returns>
  public XmlSchemaParticle Particle { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaComplexContentRestriction` class.</summary>
  public XmlSchemaComplexContentRestriction();
}
