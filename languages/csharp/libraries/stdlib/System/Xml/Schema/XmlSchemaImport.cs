using System.Xml.Schema;

/// <summary>Represents the `import` element from XML Schema as specified by the World Wide Web Consortium (W3C). This class is used to import schema components from other schemas.</summary>
public class XmlSchemaImport : XmlSchemaExternal {

  /// <summary>Gets or sets the `annotation` property.</summary>
  /// <returns>The annotation.</returns>
  public XmlSchemaAnnotation Annotation { get; set; }

  /// <summary>Gets or sets the target namespace for the imported schema as a Uniform Resource Identifier (URI) reference.</summary>
  /// <returns>The target namespace for the imported schema as a URI reference. Optional.</returns>
  public string Namespace { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaImport` class.</summary>
  public XmlSchemaImport();
}
