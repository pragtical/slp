using System.Xml;

/// <summary>Specifies the type of validation to perform.</summary>
public enum ValidationType {

  /// <summary>No validation is performed, and no validation errors are thrown. This setting creates an XML 1.0 compliant non-validating parser. Calls to `System.Xml.XmlReader.ResolveEntity` report default attributes and resolve general entities. The DOCTYPE is not used for validation purposes.</summary>
  None,

  /// <summary>Validates if DTD or schema information is found. Starting with .NET Framework 2.0, this field is obsolete. It applies only to the obsolete `System.Xml.XmlValidatingReader` class.</summary>
  Auto,

  /// <summary>Validates according to the DTD.</summary>
  DTD,

  /// <summary>Validate according to XML-Data Reduced (XDR) schemas, including inline XDR schemas. XDR schemas are recognized using the `x-schema` namespace prefix or the `System.Xml.XmlValidatingReader.Schemas` property. Starting with .NET Framework 2.0, this field is obsolete. It applies only to the obsolete `System.Xml.XmlValidatingReader` class.</summary>
  XDR,

  /// <summary>Validate according to XML Schema definition language (XSD) schemas, including inline XML Schemas. XML Schemas are associated with namespace URIs either by using the `schemaLocation` attribute or the provided `Schemas` property.</summary>
  Schema,
}
