using System.Xml.Serialization;

/// <summary>Represents the collection of XML schemas.</summary>
public class XmlSchemas : CollectionBase {

  /// <summary>Gets a value that indicates whether the schemas have been compiled.</summary>
  /// <returns>`true`, if the schemas have been compiled; otherwise, `false`.</returns>
  public bool IsCompiled { get; }

  /// <summary>Gets or sets the `System.Xml.Schema.XmlSchema` object at the specified index.</summary>
  /// <param name="index">The index of the item to retrieve.</param>
  /// <returns>The specified `System.Xml.Schema.XmlSchema`.</returns>
  public XmlSchema Item { get; set; }

  /// <summary>Gets a specified `System.Xml.Schema.XmlSchema` object that represents the XML schema associated with the specified namespace.</summary>
  /// <param name="ns">The namespace of the specified object.</param>
  /// <returns>The specified `System.Xml.Schema.XmlSchema` object.</returns>
  public XmlSchema Item { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlSchemas` class.</summary>
  public XmlSchemas();

  /// <summary>Adds an object to the end of the collection.</summary>
  /// <param name="schema">The `System.Xml.Schema.XmlSchema` object to be added to the collection of objects.</param>
  /// <returns>The index at which the `System.Xml.Schema.XmlSchema` is added.</returns>
  public int Add(XmlSchema schema);

  /// <summary>Adds an `System.Xml.Schema.XmlSchema` object that represents an assembly reference to the collection.</summary>
  /// <param name="schema">The `System.Xml.Schema.XmlSchema` to add.</param>
  /// <param name="baseUri">The `System.Uri` of the schema object.</param>
  /// <returns>The index at which the `System.Xml.Schema.XmlSchema` is added.</returns>
  public int Add(XmlSchema schema, Uri baseUri);

  /// <summary>Adds an instance of the `System.Xml.Serialization.XmlSchemas` class to the end of the collection.</summary>
  /// <param name="schemas">The `System.Xml.Serialization.XmlSchemas` object to be added to the end of the collection.</param>
  public void Add(XmlSchemas schemas);

  /// <summary>Adds an `System.Xml.Schema.XmlSchema` object that represents an assembly reference to the collection.</summary>
  /// <param name="schema">The `System.Xml.Schema.XmlSchema` to add.</param>
  public void AddReference(XmlSchema schema);

  /// <summary>Processes the element and attribute names in the XML schemas and, optionally, validates the XML schemas.</summary>
  /// <param name="handler">A `System.Xml.Schema.ValidationEventHandler` that specifies the callback method that handles errors and warnings during XML Schema validation, if the strict parameter is set to `true`.</param>
  /// <param name="fullCompile">`true` to validate the XML schemas in the collection using the `System.Xml.Serialization.XmlSchemas.Compile(System.Xml.Schema.ValidationEventHandler,System.Boolean)` method of the `System.Xml.Serialization.XmlSchemas` class; otherwise, `false`.</param>
  public void Compile(ValidationEventHandler handler, bool fullCompile);

  /// <summary>Returns a value that indicates whether the collection contains an `System.Xml.Schema.XmlSchema` object that belongs to the specified namespace.</summary>
  /// <param name="targetNamespace">The namespace of the item to check for.</param>
  /// <returns>`true` if the item is found; otherwise, `false`.</returns>
  public bool Contains(string targetNamespace);

  /// <summary>Determines whether the `System.Xml.Serialization.XmlSchemas` contains a specific schema.</summary>
  /// <param name="schema">The `System.Xml.Schema.XmlSchema` object to locate.</param>
  /// <returns>`true`, if the collection contains the specified item; otherwise, `false`.</returns>
  public bool Contains(XmlSchema schema);

  /// <summary>Copies the entire `System.Xml.Serialization.XmlSchemas` to a compatible one-dimensional `System.Array`, which starts at the specified index of the target array.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the schemas copied from `System.Xml.Serialization.XmlSchemas`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="index">A 32-bit integer that represents the index in the array where copying begins.</param>
  public void CopyTo(XmlSchema[] array, int index);

  /// <summary>Locates in one of the XML schemas an `System.Xml.Schema.XmlSchemaObject` of the specified name and type.</summary>
  /// <param name="name">An `System.Xml.XmlQualifiedName` that specifies a fully qualified name with a namespace used to locate an `System.Xml.Schema.XmlSchema` object in the collection.</param>
  /// <param name="type">The `System.Type` of the object to find. Possible types include: `System.Xml.Schema.XmlSchemaGroup`, `System.Xml.Schema.XmlSchemaAttributeGroup`, `System.Xml.Schema.XmlSchemaElement`, `System.Xml.Schema.XmlSchemaAttribute`, and `System.Xml.Schema.XmlSchemaNotation`.</param>
  /// <returns>An `System.Xml.Schema.XmlSchemaObject` instance, such as an `System.Xml.Schema.XmlSchemaElement` or `System.Xml.Schema.XmlSchemaAttribute`.</returns>
  public object Find(XmlQualifiedName name, Type type);

  /// <summary>Gets a collection of schemas that belong to the same namespace.</summary>
  /// <param name="ns">The namespace of the schemas to retrieve.</param>
  /// <returns>An `System.Collections.IList` implementation that contains the schemas.</returns>
  public IList GetSchemas(string ns);

  /// <summary>Searches for the specified schema and returns the zero-based index of the first occurrence within the entire `System.Xml.Serialization.XmlSchemas`.</summary>
  /// <param name="schema">The `System.Xml.Schema.XmlSchema` to locate.</param>
  /// <returns>The zero-based index of the first occurrence of the value within the entire `System.Xml.Serialization.XmlSchemas`, if found; otherwise, -1.</returns>
  public int IndexOf(XmlSchema schema);

  /// <summary>Inserts a schema into the `System.Xml.Serialization.XmlSchemas` at the specified index.</summary>
  /// <param name="index">The zero-based index at which `schema` should be inserted.</param>
  /// <param name="schema">The `System.Xml.Schema.XmlSchema` object to be inserted.</param>
  public void Insert(int index, XmlSchema schema);

  /// <summary>Static method that determines whether the specified XML schema contains a custom `IsDataSet` attribute set to `true`, or its equivalent.</summary>
  /// <param name="schema">The XML schema to check for an `IsDataSet` attribute with a `true` value.</param>
  /// <returns>`true` if the specified schema exists; otherwise, `false`.</returns>
  public static bool IsDataSet(XmlSchema schema);

  /// <summary>Removes the first occurrence of a specific schema from the `System.Xml.Serialization.XmlSchemas`.</summary>
  /// <param name="schema">The `System.Xml.Schema.XmlSchema` to remove.</param>
  public void Remove(XmlSchema schema);
}
