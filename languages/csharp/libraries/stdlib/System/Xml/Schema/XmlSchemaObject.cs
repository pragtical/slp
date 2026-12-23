using System.Xml.Schema;

/// <summary>Represents the root class for the Xml schema object model hierarchy and serves as a base class for classes such as the `System.Xml.Schema.XmlSchema` class.</summary>
public class XmlSchemaObject {

  /// <summary>Gets or sets the line number in the file to which the `schema` element refers.</summary>
  /// <returns>The line number.</returns>
  public int LineNumber { get; set; }

  /// <summary>Gets or sets the line position in the file to which the `schema` element refers.</summary>
  /// <returns>The line position.</returns>
  public int LinePosition { get; set; }

  /// <summary>Gets or sets the `System.Xml.Serialization.XmlSerializerNamespaces` to use with this schema object.</summary>
  /// <returns>The `System.Xml.Serialization.XmlSerializerNamespaces` property for the schema object.</returns>
  public XmlSerializerNamespaces Namespaces { get; set; }

  /// <summary>Gets or sets the parent of this `System.Xml.Schema.XmlSchemaObject`.</summary>
  /// <returns>The parent `System.Xml.Schema.XmlSchemaObject` of this `System.Xml.Schema.XmlSchemaObject`.</returns>
  public XmlSchemaObject Parent { get; set; }

  /// <summary>Gets or sets the source location for the file that loaded the schema.</summary>
  /// <returns>The source location (URI) for the file.</returns>
  public string SourceUri { get; set; }
}
