using System.Xml.Schema;

/// <summary>Represents the post-schema-validation infoset of a validated XML node.</summary>
public class XmlSchemaInfo {

  /// <summary>Gets or sets the `System.Xml.Schema.XmlSchemaContentType` object that corresponds to the content type of this validated XML node.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaContentType` object.</returns>
  public XmlSchemaContentType ContentType { get; set; }

  /// <summary>Gets or sets a value indicating if this validated XML node was set as the result of a default being applied during XML Schema Definition Language (XSD) schema validation.</summary>
  /// <returns>A `bool` value.</returns>
  public bool IsDefault { get; set; }

  /// <summary>Gets or sets a value indicating if the value for this validated XML node is nil.</summary>
  /// <returns>A `bool` value.</returns>
  public bool IsNil { get; set; }

  /// <summary>Gets or sets the dynamic schema type for this validated XML node.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaSimpleType` object.</returns>
  public XmlSchemaSimpleType MemberType { get; set; }

  /// <summary>Gets or sets the compiled `System.Xml.Schema.XmlSchemaAttribute` object that corresponds to this validated XML node.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaAttribute` object.</returns>
  public XmlSchemaAttribute SchemaAttribute { get; set; }

  /// <summary>Gets or sets the compiled `System.Xml.Schema.XmlSchemaElement` object that corresponds to this validated XML node.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaElement` object.</returns>
  public XmlSchemaElement SchemaElement { get; set; }

  /// <summary>Gets or sets the static XML Schema Definition Language (XSD) schema type of this validated XML node.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaType` object.</returns>
  public XmlSchemaType SchemaType { get; set; }

  /// <summary>Gets or sets the `System.Xml.Schema.XmlSchemaValidity` value of this validated XML node.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaValidity` value.</returns>
  public XmlSchemaValidity Validity { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaInfo` class.</summary>
  public XmlSchemaInfo();
}
