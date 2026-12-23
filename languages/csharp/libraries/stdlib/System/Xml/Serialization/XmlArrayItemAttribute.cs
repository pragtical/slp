using System.Xml.Serialization;

/// <summary>Represents an attribute that specifies the derived types that the `System.Xml.Serialization.XmlSerializer` can place in a serialized array.</summary>
public class XmlArrayItemAttribute : Attribute {

  /// <summary>Gets or sets the XML data type of the generated XML element.</summary>
  /// <returns>An XML schema definition (XSD) data type.</returns>
  public string DataType { get; set; }

  /// <summary>Gets or sets the name of the generated XML element.</summary>
  /// <returns>The name of the generated XML element. The default is the member identifier.</returns>
  public string ElementName { get; set; }

  /// <summary>Gets or sets a value that indicates whether the name of the generated XML element is qualified.</summary>
  /// <exception cref="T:System.Exception">The `System.Xml.Serialization.XmlArrayItemAttribute.Form` property is set to `XmlSchemaForm.Unqualified` and a `System.Xml.Serialization.XmlArrayItemAttribute.Namespace` value is specified.</exception>
  /// <returns>One of the `System.Xml.Schema.XmlSchemaForm` values. The default is `XmlSchemaForm.None`.</returns>
  public XmlSchemaForm Form { get; set; }

  /// <summary>Gets or sets a value that indicates whether the `System.Xml.Serialization.XmlSerializer` must serialize a member as an empty XML tag with the `xsi:nil` attribute set to `true`.</summary>
  /// <returns>`true` if the `System.Xml.Serialization.XmlSerializer` generates the `xsi:nil` attribute; otherwise, `false`, and no instance is generated. The default is `true`.</returns>
  public bool IsNullable { get; set; }

  /// <summary>Gets or sets the namespace of the generated XML element.</summary>
  /// <returns>The namespace of the generated XML element.</returns>
  public string Namespace { get; set; }

  /// <summary>Gets or sets the level in a hierarchy of XML elements that the `System.Xml.Serialization.XmlArrayItemAttribute` affects.</summary>
  /// <returns>The zero-based index of a set of indexes in an array of arrays.</returns>
  public int NestingLevel { get; set; }

  /// <summary>Gets or sets the type allowed in an array.</summary>
  /// <returns>A `System.Type` that is allowed in the array.</returns>
  public Type Type { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlArrayItemAttribute` class.</summary>
  public XmlArrayItemAttribute();

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlArrayItemAttribute` class and specifies the name of the XML element generated in the XML document.</summary>
  /// <param name="elementName">The name of the XML element.</param>
  public XmlArrayItemAttribute(string elementName);

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlArrayItemAttribute` class and specifies the name of the XML element generated in the XML document and the `System.Type` that can be inserted into the generated XML document.</summary>
  /// <param name="elementName">The name of the XML element.</param>
  /// <param name="type">The `System.Type` of the object to serialize.</param>
  public XmlArrayItemAttribute(string elementName, Type type);

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlArrayItemAttribute` class and specifies the `System.Type` that can be inserted into the serialized array.</summary>
  /// <param name="type">The `System.Type` of the object to serialize.</param>
  public XmlArrayItemAttribute(Type type);
}
