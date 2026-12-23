using System.Xml.Schema;

/// <summary>An abstract class. Provides information about the included schema.</summary>
public class XmlSchemaExternal : XmlSchemaObject {

  /// <summary>Gets or sets the string id.</summary>
  /// <returns>The string id. The default is `String.Empty`. Optional.</returns>
  public string Id { get; set; }

  /// <summary>Gets or sets the `XmlSchema` for the referenced schema.</summary>
  /// <returns>The `XmlSchema` for the referenced schema.</returns>
  public XmlSchema Schema { get; set; }

  /// <summary>Gets or sets the Uniform Resource Identifier (URI) location for the schema, which tells the schema processor where the schema physically resides.</summary>
  /// <returns>The URI location for the schema. Optional for imported schemas.</returns>
  public string SchemaLocation { get; set; }

  /// <summary>Gets or sets the qualified attributes, which do not belong to the schema target namespace.</summary>
  /// <returns>Qualified attributes that belong to another target namespace.</returns>
  public XmlAttribute[] UnhandledAttributes { get; set; }
}
