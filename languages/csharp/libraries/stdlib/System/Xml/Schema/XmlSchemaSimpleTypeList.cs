using System.Xml.Schema;

/// <summary>Represents the `list` element from XML Schema as specified by the World Wide Web Consortium (W3C). This class can be used to define a `simpleType` element as a list of values of a specified data type.</summary>
public class XmlSchemaSimpleTypeList : XmlSchemaSimpleTypeContent {

  /// <summary>Gets or sets the `System.Xml.Schema.XmlSchemaSimpleType` representing the type of the `simpleType` element based on the `System.Xml.Schema.XmlSchemaSimpleTypeList.ItemType` and `System.Xml.Schema.XmlSchemaSimpleTypeList.ItemTypeName` values of the simple type.</summary>
  /// <returns>The `System.Xml.Schema.XmlSchemaSimpleType` representing the type of the `simpleType` element.</returns>
  public XmlSchemaSimpleType BaseItemType { get; set; }

  /// <summary>Gets or sets the `simpleType` element that is derived from the type specified by the base value.</summary>
  /// <returns>The item type for the simple type element.</returns>
  public XmlSchemaSimpleType ItemType { get; set; }

  /// <summary>Gets or sets the name of a built-in data type or `simpleType` element defined in this schema (or another schema indicated by the specified namespace).</summary>
  /// <returns>The type name of the simple type list.</returns>
  public XmlQualifiedName ItemTypeName { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaSimpleTypeList` class.</summary>
  public XmlSchemaSimpleTypeList();
}
