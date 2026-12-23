using System.Xml.Schema;

/// <summary>Defines the post-schema-validation infoset of a validated XML node.</summary>
public interface IXmlSchemaInfo {

  /// <summary>Gets a value indicating if this validated XML node was set as the result of a default being applied during XML Schema Definition Language (XSD) schema validation.</summary>
  /// <returns>`true` if this validated XML node was set as the result of a default being applied during schema validation; otherwise, `false`.</returns>
  public bool IsDefault { get; }

  /// <summary>Gets a value indicating if the value for this validated XML node is nil.</summary>
  /// <returns>`true` if the value for this validated XML node is nil; otherwise, `false`.</returns>
  public bool IsNil { get; }

  /// <summary>Gets the dynamic schema type for this validated XML node.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaSimpleType` object that represents the dynamic schema type for this validated XML node.</returns>
  public XmlSchemaSimpleType MemberType { get; }

  /// <summary>Gets the compiled `System.Xml.Schema.XmlSchemaAttribute` that corresponds to this validated XML node.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaAttribute` that corresponds to this validated XML node.</returns>
  public XmlSchemaAttribute SchemaAttribute { get; }

  /// <summary>Gets the compiled `System.Xml.Schema.XmlSchemaElement` that corresponds to this validated XML node.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaElement` that corresponds to this validated XML node.</returns>
  public XmlSchemaElement SchemaElement { get; }

  /// <summary>Gets the static XML Schema Definition Language (XSD) schema type of this validated XML node.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaType` of this validated XML node.</returns>
  public XmlSchemaType SchemaType { get; }

  /// <summary>Gets the `System.Xml.Schema.XmlSchemaValidity` value of this validated XML node.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaValidity` value of this validated XML node.</returns>
  public XmlSchemaValidity Validity { get; }
}
