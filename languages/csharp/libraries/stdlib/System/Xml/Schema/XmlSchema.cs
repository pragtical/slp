using System.Xml.Schema;

/// <summary>An in-memory representation of an XML Schema, as specified in the World Wide Web Consortium (W3C) XML Schema Part 1: Structures and XML Schema Part 2: Datatypes].</summary>
public class XmlSchema : XmlSchemaObject {

  /// <summary>The XML schema instance namespace. This field is constant.</summary>
  public const string InstanceNamespace;

  /// <summary>The XML schema namespace. This field is constant.</summary>
  public const string Namespace;

  /// <summary>Gets or sets the form for attributes declared in the target namespace of the schema.</summary>
  /// <returns>The `System.Xml.Schema.XmlSchemaForm` value that indicates if attributes from the target namespace are required to be qualified with the namespace prefix. The default is `System.Xml.Schema.XmlSchemaForm.None`.</returns>
  public XmlSchemaForm AttributeFormDefault { get; set; }

  /// <summary>Gets the post-schema-compilation value of all the global attribute groups in the schema.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaObjectTable` collection of all the global attribute groups in the schema.</returns>
  public XmlSchemaObjectTable AttributeGroups { get; }

  /// <summary>Gets the post-schema-compilation value for all the attributes in the schema.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaObjectTable` collection of all the attributes in the schema.</returns>
  public XmlSchemaObjectTable Attributes { get; }

  /// <summary>Gets or sets the `blockDefault` attribute, which sets the default value of the `block` attribute on element and complex types in the `targetNamespace` of the schema.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaDerivationMethod` value representing the different methods for preventing derivation. The default value is `XmlSchemaDerivationMethod.None`.</returns>
  public XmlSchemaDerivationMethod BlockDefault { get; set; }

  /// <summary>Gets or sets the form for elements declared in the target namespace of the schema.</summary>
  /// <returns>The `System.Xml.Schema.XmlSchemaForm` value that indicates if elements from the target namespace are required to be qualified with the namespace prefix. The default is `System.Xml.Schema.XmlSchemaForm.None`.</returns>
  public XmlSchemaForm ElementFormDefault { get; set; }

  /// <summary>Gets the post-schema-compilation value for all the elements in the schema.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaObjectTable` collection of all the elements in the schema.</returns>
  public XmlSchemaObjectTable Elements { get; }

  /// <summary>Gets or sets the `finalDefault` attribute, which sets the default value of the `final` attribute on elements and complex types in the target namespace of the schema.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaDerivationMethod` value representing the different methods for preventing derivation. The default value is `XmlSchemaDerivationMethod.None`.</returns>
  public XmlSchemaDerivationMethod FinalDefault { get; set; }

  /// <summary>Gets the post-schema-compilation value of all the groups in the schema.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaObjectTable` collection of all the groups in the schema.</returns>
  public XmlSchemaObjectTable Groups { get; }

  /// <summary>Gets or sets the string ID.</summary>
  /// <returns>The ID of the string. The default value is `String.Empty`.</returns>
  public string Id { get; set; }

  /// <summary>Gets the collection of included and imported schemas.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaObjectCollection` of the included and imported schemas.</returns>
  public XmlSchemaObjectCollection Includes { get; }

  /// <summary>Indicates if the schema has been compiled.</summary>
  /// <returns>`true` if schema has been compiled, otherwise, `false`. The default value is `false`.</returns>
  public bool IsCompiled { get; }

  /// <summary>Gets the collection of schema elements in the schema and is used to add new element types at the `schema` element level.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaObjectCollection` of schema elements in the schema.</returns>
  public XmlSchemaObjectCollection Items { get; }

  /// <summary>Gets the post-schema-compilation value for all notations in the schema.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaObjectTable` collection of all notations in the schema.</returns>
  public XmlSchemaObjectTable Notations { get; }

  /// <summary>Gets the post-schema-compilation value of all schema types in the schema.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchemaObjectCollection` of all schema types in the schema.</returns>
  public XmlSchemaObjectTable SchemaTypes { get; }

  /// <summary>Gets or sets the Uniform Resource Identifier (URI) of the schema target namespace.</summary>
  /// <returns>The schema target namespace.</returns>
  public string TargetNamespace { get; set; }

  /// <summary>Gets or sets the qualified attributes which do not belong to the schema target namespace.</summary>
  /// <returns>An array of qualified `System.Xml.XmlAttribute` objects that do not belong to the schema target namespace.</returns>
  public XmlAttribute[] UnhandledAttributes { get; set; }

  /// <summary>Gets or sets the version of the schema.</summary>
  /// <returns>The version of the schema. The default value is `String.Empty`.</returns>
  public string Version { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchema` class.</summary>
  public XmlSchema();

  /// <summary>Compiles the XML Schema Object Model (SOM) into schema information for validation. Used to check the syntactic and semantic structure of the programmatically built SOM. Semantic validation checking is performed during compilation.</summary>
  /// <param name="validationEventHandler">The validation event handler that receives information about XML Schema validation errors.</param>
  public void Compile(ValidationEventHandler validationEventHandler);

  /// <summary>Compiles the XML Schema Object Model (SOM) into schema information for validation. Used to check the syntactic and semantic structure of the programmatically built SOM. Semantic validation checking is performed during compilation.</summary>
  /// <param name="validationEventHandler">The validation event handler that receives information about the XML Schema validation errors.</param>
  /// <param name="resolver">The `XmlResolver` used to resolve namespaces referenced in `include` and `import` elements.</param>
  public void Compile(ValidationEventHandler validationEventHandler, XmlResolver resolver);

  /// <summary>Reads an XML Schema from the supplied stream.</summary>
  /// <param name="stream">The supplied data stream.</param>
  /// <param name="validationEventHandler">The validation event handler that receives information about XML Schema syntax errors.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaException">An `System.Xml.Schema.XmlSchemaException` is raised if no `System.Xml.Schema.ValidationEventHandler` is specified.</exception>
  /// <returns>The `System.Xml.Schema.XmlSchema` object representing the XML Schema.</returns>
  public static XmlSchema Read(Stream stream, ValidationEventHandler validationEventHandler);

  /// <summary>Reads an XML Schema from the supplied `System.IO.TextReader`.</summary>
  /// <param name="reader">The `TextReader` containing the XML Schema to read.</param>
  /// <param name="validationEventHandler">The validation event handler that receives information about the XML Schema syntax errors.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaException">An `System.Xml.Schema.XmlSchemaException` is raised if no `System.Xml.Schema.ValidationEventHandler` is specified.</exception>
  /// <returns>The `System.Xml.Schema.XmlSchema` object representing the XML Schema.</returns>
  public static XmlSchema Read(TextReader reader, ValidationEventHandler validationEventHandler);

  /// <summary>Reads an XML Schema from the supplied `System.Xml.XmlReader`.</summary>
  /// <param name="reader">The `XmlReader` containing the XML Schema to read.</param>
  /// <param name="validationEventHandler">The validation event handler that receives information about the XML Schema syntax errors.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaException">An `System.Xml.Schema.XmlSchemaException` is raised if no `System.Xml.Schema.ValidationEventHandler` is specified.</exception>
  /// <returns>The `System.Xml.Schema.XmlSchema` object representing the XML Schema.</returns>
  public static XmlSchema Read(XmlReader reader, ValidationEventHandler validationEventHandler);

  /// <summary>Writes the XML Schema to the supplied data stream.</summary>
  /// <param name="stream">The supplied data stream.</param>
  public void Write(Stream stream);

  /// <summary>Writes the XML Schema to the supplied `System.IO.Stream` using the `System.Xml.XmlNamespaceManager` specified.</summary>
  /// <param name="stream">The supplied data stream.</param>
  /// <param name="namespaceManager">The `System.Xml.XmlNamespaceManager`.</param>
  public void Write(Stream stream, XmlNamespaceManager namespaceManager);

  /// <summary>Writes the XML Schema to the supplied `System.IO.TextWriter`.</summary>
  /// <param name="writer">The `System.IO.TextWriter` to write to.</param>
  public void Write(TextWriter writer);

  /// <summary>Writes the XML Schema to the supplied `System.IO.TextWriter`.</summary>
  /// <param name="writer">The `System.IO.TextWriter` to write to.</param>
  /// <param name="namespaceManager">The `System.Xml.XmlNamespaceManager`.</param>
  public void Write(TextWriter writer, XmlNamespaceManager namespaceManager);

  /// <summary>Writes the XML Schema to the supplied `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` to write to.</param>
  /// <exception cref="T:System.ArgumentNullException">The `writer` parameter is null.</exception>
  public void Write(XmlWriter writer);

  /// <summary>Writes the XML Schema to the supplied `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` to write to.</param>
  /// <param name="namespaceManager">The `System.Xml.XmlNamespaceManager`.</param>
  public void Write(XmlWriter writer, XmlNamespaceManager namespaceManager);
}
