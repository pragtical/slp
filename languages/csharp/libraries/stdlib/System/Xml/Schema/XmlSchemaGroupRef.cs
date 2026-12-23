using System.Xml.Schema;

/// <summary>Represents the `group` element with `ref` attribute from the XML Schema as specified by the World Wide Web Consortium (W3C). This class is used within complex types that reference a `group` defined at the `schema` level.</summary>
public class XmlSchemaGroupRef : XmlSchemaParticle {

  /// <summary>Gets one of the `System.Xml.Schema.XmlSchemaChoice`, `System.Xml.Schema.XmlSchemaAll`, or `System.Xml.Schema.XmlSchemaSequence` classes, which holds the post-compilation value of the `Particle` property.</summary>
  /// <returns>The post-compilation value of the `Particle` property, which is one of the `System.Xml.Schema.XmlSchemaChoice`, `System.Xml.Schema.XmlSchemaAll`, or `System.Xml.Schema.XmlSchemaSequence` classes.</returns>
  public XmlSchemaGroupBase Particle { get; }

  /// <summary>Gets or sets the name of a group defined in this schema (or another schema indicated by the specified namespace).</summary>
  /// <returns>The name of a group defined in this schema.</returns>
  public XmlQualifiedName RefName { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaGroupRef` class.</summary>
  public XmlSchemaGroupRef();
}
