using System.Xml.Schema;

/// <summary>Contains a cache of XML Schema definition language (XSD) schemas.</summary>
public class XmlSchemaSet {

  /// <summary>Gets or sets the `System.Xml.Schema.XmlSchemaCompilationSettings` for the `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <returns>The `System.Xml.Schema.XmlSchemaCompilationSettings` for the `System.Xml.Schema.XmlSchemaSet`. The default is an `System.Xml.Schema.XmlSchemaCompilationSettings` instance with the `System.Xml.Schema.XmlSchemaCompilationSettings.EnableUpaCheck` property set to `true`.</returns>
  public XmlSchemaCompilationSettings CompilationSettings { get; set; }

  /// <summary>Gets the number of logical XML Schema definition language (XSD) schemas in the `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <returns>The number of logical schemas in the `System.Xml.Schema.XmlSchemaSet`.</returns>
  public int Count { get; }

  /// <summary>Gets all the global attributes in all the XML Schema definition language (XSD) schemas in the `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <returns>The collection of global attributes.</returns>
  public XmlSchemaObjectTable GlobalAttributes { get; }

  /// <summary>Gets all the global elements in all the XML Schema definition language (XSD) schemas in the `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <returns>The collection of global elements.</returns>
  public XmlSchemaObjectTable GlobalElements { get; }

  /// <summary>Gets all of the global simple and complex types in all the XML Schema definition language (XSD) schemas in the `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <returns>The collection of global simple and complex types.</returns>
  public XmlSchemaObjectTable GlobalTypes { get; }

  /// <summary>Gets a value that indicates whether the XML Schema definition language (XSD) schemas in the `System.Xml.Schema.XmlSchemaSet` have been compiled.</summary>
  /// <returns>`true` if the schemas in the `System.Xml.Schema.XmlSchemaSet` have been compiled since the last time a schema was added or removed from the `System.Xml.Schema.XmlSchemaSet`; otherwise, `false`.</returns>
  public bool IsCompiled { get; }

  /// <summary>Gets the default `System.Xml.XmlNameTable` used by the `System.Xml.Schema.XmlSchemaSet` when loading new XML Schema definition language (XSD) schemas.</summary>
  /// <returns>A table of atomized string objects.</returns>
  public XmlNameTable NameTable { get; }

  /// <summary>Sets the `System.Xml.XmlResolver` used to resolve namespaces or locations referenced in include and import elements of a schema.</summary>
  /// <returns>The `System.Xml.XmlResolver` used to resolve namespaces or locations referenced in include and import elements of a schema.</returns>
  public XmlResolver XmlResolver { set; }

  /// <summary>Specifies an event handler for receiving information about XML Schema definition language (XSD) schema validation errors.</summary>
  public event ValidationEventHandler ValidationEventHandler;

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaSet` class.</summary>
  public XmlSchemaSet();

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaSet` class with the specified `System.Xml.XmlNameTable`.</summary>
  /// <param name="nameTable">The `System.Xml.XmlNameTable` object to use.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.XmlNameTable` object passed as a parameter is `null`.</exception>
  public XmlSchemaSet(XmlNameTable nameTable);

  /// <summary>Adds the XML Schema definition language (XSD) schema at the URL specified to the `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="targetNamespace">The schema `targetNamespace` property, or `null` to use the `targetNamespace` specified in the schema.</param>
  /// <param name="schemaUri">The URL that specifies the schema to load.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaException">The schema is not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">The URL passed as a parameter is `null` or `System.String.Empty`.</exception>
  /// <returns>An `System.Xml.Schema.XmlSchema` object if the schema is valid. If the schema is not valid and a `System.Xml.Schema.ValidationEventHandler` is specified, then `null` is returned and the appropriate validation event is raised. Otherwise, an `System.Xml.Schema.XmlSchemaException` is thrown.</returns>
  public XmlSchema Add(string targetNamespace, string schemaUri);

  /// <summary>Adds the XML Schema definition language (XSD) schema contained in the `System.Xml.XmlReader` to the `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="targetNamespace">The schema `targetNamespace` property, or `null` to use the `targetNamespace` specified in the schema.</param>
  /// <param name="schemaDocument">The `System.Xml.XmlReader` object.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaException">The schema is not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.XmlReader` object passed as a parameter is `null`.</exception>
  /// <returns>An `System.Xml.Schema.XmlSchema` object if the schema is valid. If the schema is not valid and a `System.Xml.Schema.ValidationEventHandler` is specified, then `null` is returned and the appropriate validation event is raised. Otherwise, an `System.Xml.Schema.XmlSchemaException` is thrown.</returns>
  public XmlSchema Add(string targetNamespace, XmlReader schemaDocument);

  /// <summary>Adds the given `System.Xml.Schema.XmlSchema` to the `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schema">The `System.Xml.Schema.XmlSchema` object to add to the `System.Xml.Schema.XmlSchemaSet`.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaException">The schema is not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.Schema.XmlSchema` object passed as a parameter is `null`.</exception>
  /// <returns>An `System.Xml.Schema.XmlSchema` object if the schema is valid. If the schema is not valid and a `System.Xml.Schema.ValidationEventHandler` is specified, then `null` is returned and the appropriate validation event is raised. Otherwise, an `System.Xml.Schema.XmlSchemaException` is thrown.</returns>
  public XmlSchema Add(XmlSchema schema);

  /// <summary>Adds all the XML Schema definition language (XSD) schemas in the given `System.Xml.Schema.XmlSchemaSet` to the `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schemas">The `System.Xml.Schema.XmlSchemaSet` object.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaException">A schema in the `System.Xml.Schema.XmlSchemaSet` is not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.Schema.XmlSchemaSet` object passed as a parameter is `null`.</exception>
  public void Add(XmlSchemaSet schemas);

  /// <summary>Compiles the XML Schema definition language (XSD) schemas added to the `System.Xml.Schema.XmlSchemaSet` into one logical schema.</summary>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaException">An error occurred when validating and compiling the schemas in the `System.Xml.Schema.XmlSchemaSet`.</exception>
  public void Compile();

  /// <summary>Indicates whether an XML Schema definition language (XSD) schema with the specified target namespace URI is in the `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="targetNamespace">The schema `targetNamespace` property.</param>
  /// <returns>`true` if a schema with the specified target namespace URI is in the `System.Xml.Schema.XmlSchemaSet`; otherwise, `false`.</returns>
  public bool Contains(string targetNamespace);

  /// <summary>Indicates whether the specified XML Schema definition language (XSD) `System.Xml.Schema.XmlSchema` object is in the `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schema">The `System.Xml.Schema.XmlSchema` object.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.Schema.XmlSchemaSet` passed as a parameter is `null`.</exception>
  /// <returns>`true` if the `System.Xml.Schema.XmlSchema` object is in the `System.Xml.Schema.XmlSchemaSet`; otherwise, `false`.</returns>
  public bool Contains(XmlSchema schema);

  /// <summary>Copies all the `System.Xml.Schema.XmlSchema` objects from the `System.Xml.Schema.XmlSchemaSet` to the given array, starting at the given index.</summary>
  /// <param name="schemas">The array to copy the objects to.</param>
  /// <param name="index">The index in the array where copying will begin.</param>
  public void CopyTo(XmlSchema[] schemas, int index);

  /// <summary>Removes the specified XML Schema definition language (XSD) schema from the `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schema">The `System.Xml.Schema.XmlSchema` object to remove from the `System.Xml.Schema.XmlSchemaSet`.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaException">The schema is not a valid schema.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.Schema.XmlSchema` passed as a parameter is `null`.</exception>
  /// <returns>The `System.Xml.Schema.XmlSchema` object removed from the `System.Xml.Schema.XmlSchemaSet` or `null` if the schema was not found in the `System.Xml.Schema.XmlSchemaSet`.</returns>
  public XmlSchema Remove(XmlSchema schema);

  /// <summary>Removes the specified XML Schema definition language (XSD) schema and all the schemas it imports from the `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schemaToRemove">The `System.Xml.Schema.XmlSchema` object to remove from the `System.Xml.Schema.XmlSchemaSet`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.Schema.XmlSchema` passed as a parameter is `null`.</exception>
  /// <returns>`true` if the `System.Xml.Schema.XmlSchema` object and all its imports were successfully removed; otherwise, `false`.</returns>
  public bool RemoveRecursive(XmlSchema schemaToRemove);

  /// <summary>Reprocesses an XML Schema definition language (XSD) schema that already exists in the `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schema">The schema to reprocess.</param>
  /// <exception cref="T:System.Xml.Schema.XmlSchemaException">The schema is not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.Schema.XmlSchema` object passed as a parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Xml.Schema.XmlSchema` object passed as a parameter does not already exist in the `System.Xml.Schema.XmlSchemaSet`.</exception>
  /// <returns>An `System.Xml.Schema.XmlSchema` object if the schema is a valid schema. If the schema is not valid and a `System.Xml.Schema.ValidationEventHandler` is specified, `null` is returned and the appropriate validation event is raised. Otherwise, an `System.Xml.Schema.XmlSchemaException` is thrown.</returns>
  public XmlSchema Reprocess(XmlSchema schema);

  /// <summary>Returns a collection of all the XML Schema definition language (XSD) schemas in the `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <returns>An `System.Collections.ICollection` object containing all the schemas that have been added to the `System.Xml.Schema.XmlSchemaSet`. If no schemas have been added to the `System.Xml.Schema.XmlSchemaSet`, an empty `System.Collections.ICollection` object is returned.</returns>
  public ICollection Schemas();

  /// <summary>Returns a collection of all the XML Schema definition language (XSD) schemas in the `System.Xml.Schema.XmlSchemaSet` that belong to the given namespace.</summary>
  /// <param name="targetNamespace">The schema `targetNamespace` property.</param>
  /// <returns>An `System.Collections.ICollection` object containing all the schemas that have been added to the `System.Xml.Schema.XmlSchemaSet` that belong to the given namespace. If no schemas have been added to the `System.Xml.Schema.XmlSchemaSet`, an empty `System.Collections.ICollection` object is returned.</returns>
  public ICollection Schemas(string targetNamespace);
}
