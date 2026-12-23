using System.Xml.Schema;

/// <summary>Represents the World Wide Web Consortium (W3C) `anyAttribute` element.</summary>
public class XmlSchemaAnyAttribute : XmlSchemaAnnotated {

  /// <summary>Gets or sets the namespaces containing the attributes that can be used.</summary>
  /// <returns>Namespaces for attributes that are available for use. The default is `##any`. Optional.</returns>
  public string Namespace { get; set; }

  /// <summary>Gets or sets information about how an application or XML processor should handle the validation of XML documents for the attributes specified by the `anyAttribute` element.</summary>
  /// <returns>One of the `System.Xml.Schema.XmlSchemaContentProcessing` values. If no `processContents` attribute is specified, the default is `Strict`.</returns>
  public XmlSchemaContentProcessing ProcessContents { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaAnyAttribute` class.</summary>
  public XmlSchemaAnyAttribute();
}
