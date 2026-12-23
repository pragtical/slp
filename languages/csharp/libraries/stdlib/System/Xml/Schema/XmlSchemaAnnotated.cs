using System.Xml.Schema;

/// <summary>The base class for any element that can contain annotation elements.</summary>
public class XmlSchemaAnnotated : XmlSchemaObject {

  /// <summary>Gets or sets the `annotation` property.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaAnnotation` representing the `annotation` property.</returns>
  public XmlSchemaAnnotation Annotation { get; set; }

  /// <summary>Gets or sets the string id.</summary>
  /// <returns>The string id. The default is `String.Empty`. Optional.</returns>
  public string Id { get; set; }

  /// <summary>Gets or sets the qualified attributes that do not belong to the current schema's target namespace.</summary>
  /// <returns>An array of qualified `System.Xml.XmlAttribute` objects that do not belong to the schema's target namespace.</returns>
  public XmlAttribute[] UnhandledAttributes { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaAnnotated` class.</summary>
  public XmlSchemaAnnotated();
}
