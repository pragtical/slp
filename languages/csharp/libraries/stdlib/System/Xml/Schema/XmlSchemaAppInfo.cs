using System.Xml.Schema;

/// <summary>Represents the World Wide Web Consortium (W3C) `appinfo` element.</summary>
public class XmlSchemaAppInfo : XmlSchemaObject {

  /// <summary>Gets or sets an array of `System.Xml.XmlNode` objects that represents the `appinfo` child nodes.</summary>
  /// <returns>An array of `System.Xml.XmlNode` objects that represents the `appinfo` child nodes.</returns>
  public XmlNode[] Markup { get; set; }

  /// <summary>Gets or sets the source of the application information.</summary>
  /// <returns>A Uniform Resource Identifier (URI) reference. The default is `String.Empty`. Optional.</returns>
  public string Source { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaAppInfo` class.</summary>
  public XmlSchemaAppInfo();
}
