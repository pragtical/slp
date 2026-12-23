using System.Xml.Schema;

/// <summary>Represents the `group` element from XML Schema as specified by the World Wide Web Consortium (W3C). This class defines groups at the `schema` level that are referenced from the complex types. It groups a set of element declarations so that they can be incorporated as a group into complex type definitions.</summary>
public class XmlSchemaGroup : XmlSchemaAnnotated {

  /// <summary>Gets or sets the name of the schema group.</summary>
  /// <returns>The name of the schema group.</returns>
  public string Name { get; set; }

  /// <summary>Gets or sets one of the `System.Xml.Schema.XmlSchemaChoice`, `System.Xml.Schema.XmlSchemaAll`, or `System.Xml.Schema.XmlSchemaSequence` classes.</summary>
  /// <returns>One of the `System.Xml.Schema.XmlSchemaChoice`, `System.Xml.Schema.XmlSchemaAll`, or `System.Xml.Schema.XmlSchemaSequence` classes.</returns>
  public XmlSchemaGroupBase Particle { get; set; }

  /// <summary>Gets the qualified name of the schema group.</summary>
  /// <returns>An `System.Xml.XmlQualifiedName` object representing the qualified name of the schema group.</returns>
  public XmlQualifiedName QualifiedName { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaGroup` class.</summary>
  public XmlSchemaGroup();
}
