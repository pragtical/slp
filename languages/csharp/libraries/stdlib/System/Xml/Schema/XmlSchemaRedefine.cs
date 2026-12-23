using System.Xml.Schema;

/// <summary>Represents the `redefine` element from XML Schema as specified by the World Wide Web Consortium (W3C). This class can be used to allow simple and complex types, groups and attribute groups from external schema files to be redefined in the current schema. This class can also be used to provide versioning for the schema elements.</summary>
public class XmlSchemaRedefine : XmlSchemaExternal {

  /// <summary>Gets the `System.Xml.Schema.XmlSchemaObjectTable` , for all attributes in the schema, which holds the post-compilation value of the `AttributeGroups` property.</summary>
  /// <returns>The `System.Xml.Schema.XmlSchemaObjectTable` for all attributes in the schema. The post-compilation value of the `AttributeGroups` property.</returns>
  public XmlSchemaObjectTable AttributeGroups { get; }

  /// <summary>Gets the `System.Xml.Schema.XmlSchemaObjectTable`, for all groups in the schema, which holds the post-compilation value of the `Groups` property.</summary>
  /// <returns>The `System.Xml.Schema.XmlSchemaObjectTable` for all groups in the schema. The post-compilation value of the `Groups` property.</returns>
  public XmlSchemaObjectTable Groups { get; }

  /// <summary>Gets the collection of the following classes: `System.Xml.Schema.XmlSchemaAnnotation`, `System.Xml.Schema.XmlSchemaAttributeGroup`, `System.Xml.Schema.XmlSchemaComplexType`, `System.Xml.Schema.XmlSchemaSimpleType`, and `System.Xml.Schema.XmlSchemaGroup`.</summary>
  /// <returns>The elements contained within the redefine element.</returns>
  public XmlSchemaObjectCollection Items { get; }

  /// <summary>Gets the `System.Xml.Schema.XmlSchemaObjectTable`, for all simple and complex types in the schema, which holds the post-compilation value of the `SchemaTypes` property.</summary>
  /// <returns>The `System.Xml.Schema.XmlSchemaObjectTable` for all schema types in the schema. The post-compilation value of the `SchemaTypes` property.</returns>
  public XmlSchemaObjectTable SchemaTypes { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaRedefine` class.</summary>
  public XmlSchemaRedefine();
}
