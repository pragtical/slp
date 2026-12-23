using System.Xml.Schema;

/// <summary>Represents the `documentation` element from XML Schema as specified by the World Wide Web Consortium (W3C). This class specifies information to be read or used by humans within an `annotation`.</summary>
public class XmlSchemaDocumentation : XmlSchemaObject {

  /// <summary>Gets or sets the `xml:lang` attribute. This serves as an indicator of the language used in the contents.</summary>
  /// <returns>The `xml:lang` attribute. Optional.</returns>
  public string Language { get; set; }

  /// <summary>Gets or sets an array of `XmlNodes` that represents the documentation child nodes.</summary>
  /// <returns>The array that represents the documentation child nodes.</returns>
  public XmlNode[] Markup { get; set; }

  /// <summary>Gets or sets the Uniform Resource Identifier (URI) source of the information.</summary>
  /// <returns>A URI reference. The default is `String.Empty`. Optional.</returns>
  public string Source { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaDocumentation` class.</summary>
  public XmlSchemaDocumentation();
}
