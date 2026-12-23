using System.Xml.Schema;

/// <summary>Represents the `include` element from XML Schema as specified by the World Wide Web Consortium (W3C). This class is used to include declarations and definitions from an external schema. The included declarations and definitions are then available for processing in the containing schema.</summary>
public class XmlSchemaInclude : XmlSchemaExternal {

  /// <summary>Gets or sets the `annotation` property.</summary>
  /// <returns>The annotation.</returns>
  public XmlSchemaAnnotation Annotation { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaInclude` class.</summary>
  public XmlSchemaInclude();
}
