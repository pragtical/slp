using System.Xml.Schema;

/// <summary>Represents the World Wide Web Consortium (W3C) `annotation` element.</summary>
public class XmlSchemaAnnotation : XmlSchemaObject {

  /// <summary>Gets or sets the string id.</summary>
  /// <returns>The string id. The default is `String.Empty`. Optional.</returns>
  public string Id { get; set; }

  /// <summary>Gets the `Items` collection that is used to store the `appinfo` and `documentation` child elements.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaObjectCollection` of `appinfo` and `documentation` child elements.</returns>
  public XmlSchemaObjectCollection Items { get; }

  /// <summary>Gets or sets the qualified attributes that do not belong to the schema's target namespace.</summary>
  /// <returns>An array of `System.Xml.XmlAttribute` objects that do not belong to the schema's target namespace.</returns>
  public XmlAttribute[] UnhandledAttributes { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaAnnotation` class.</summary>
  public XmlSchemaAnnotation();
}
