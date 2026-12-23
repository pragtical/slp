using System.Xml.Schema;

/// <summary>Represents the World Wide Web Consortium (W3C) `any` element.</summary>
public class XmlSchemaAny : XmlSchemaParticle {

  /// <summary>Gets or sets the namespaces containing the elements that can be used.</summary>
  /// <returns>Namespaces for elements that are available for use. The default is `##any`. Optional.</returns>
  public string Namespace { get; set; }

  /// <summary>Gets or sets information about how an application or XML processor should handle the validation of XML documents for the elements specified by the `any` element.</summary>
  /// <returns>One of the `System.Xml.Schema.XmlSchemaContentProcessing` values. If no `processContents` attribute is specified, the default is `Strict`.</returns>
  public XmlSchemaContentProcessing ProcessContents { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaAny` class.</summary>
  public XmlSchemaAny();
}
