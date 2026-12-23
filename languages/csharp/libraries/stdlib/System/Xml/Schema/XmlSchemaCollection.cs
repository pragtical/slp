using System.Xml.Schema;

/// <summary>Contains a cache of XML Schema definition language (XSD) and XML-Data Reduced (XDR) schemas. The `System.Xml.Schema.XmlSchemaCollection` class is obsolete. Use `System.Xml.Schema.XmlSchemaSet` instead.</summary>
public class XmlSchemaCollection {

  /// <summary>Gets the number of namespaces defined in this collection.</summary>
  /// <returns>The number of namespaces defined in this collection.</returns>
  public int Count { get; }

  /// <summary>Gets the `System.Xml.Schema.XmlSchema` associated with the given namespace URI.</summary>
  /// <param name="ns">The namespace URI associated with the schema you want to return. This will typically be the `targetNamespace` of the schema.</param>
  /// <returns>The `XmlSchema` associated with the namespace URI; `null` if there is no loaded schema associated with the given namespace or if the namespace is associated with an XDR schema.</returns>
  public XmlSchema Item { get; }

  /// <summary>Gets the default `XmlNameTable` used by the `XmlSchemaCollection` when loading new schemas.</summary>
  /// <returns>An `XmlNameTable`.</returns>
  public XmlNameTable NameTable { get; }

  /// <summary>Sets an event handler for receiving information about the XDR and XML schema validation errors.</summary>
  public event ValidationEventHandler ValidationEventHandler;

  /// <summary>Initializes a new instance of the `XmlSchemaCollection` class.</summary>
  public XmlSchemaCollection();

  /// <summary>Initializes a new instance of the `XmlSchemaCollection` class with the specified `System.Xml.XmlNameTable`. The `XmlNameTable` is used when loading schemas.</summary>
  /// <param name="nametable">The `XmlNameTable` to use.</param>
  public XmlSchemaCollection(XmlNameTable nametable);

  /// <summary>Adds the schema located by the given URL into the schema collection.</summary>
  /// <param name="ns">The namespace URI associated with the schema. For XML Schemas, this will typically be the `targetNamespace`.</param>
  /// <param name="uri">The URL that specifies the schema to load.</param>
  /// <exception cref="T:System.Xml.XmlException">The schema is not a valid schema.</exception>
  /// <returns>The `System.Xml.Schema.XmlSchema` added to the schema collection; `null` if the schema being added is an XDR schema or if there are compilation errors in the schema.</returns>
  public XmlSchema Add(string ns, string uri);

  /// <summary>Adds the schema contained in the `System.Xml.XmlReader` to the schema collection.</summary>
  /// <param name="ns">The namespace URI associated with the schema. For XML Schemas, this will typically be the `targetNamespace`.</param>
  /// <param name="reader">`System.Xml.XmlReader` containing the schema to add.</param>
  /// <exception cref="T:System.Xml.XmlException">The schema is not a valid schema.</exception>
  /// <returns>The `System.Xml.Schema.XmlSchema` added to the schema collection; `null` if the schema being added is an XDR schema or if there are compilation errors in the schema.</returns>
  public XmlSchema Add(string ns, XmlReader reader);

  /// <summary>Adds the schema contained in the `System.Xml.XmlReader` to the schema collection. The specified `System.Xml.XmlResolver` is used to resolve any external resources.</summary>
  /// <param name="ns">The namespace URI associated with the schema. For XML Schemas, this will typically be the `targetNamespace`.</param>
  /// <param name="reader">`System.Xml.XmlReader` containing the schema to add.</param>
  /// <param name="resolver">The `System.Xml.XmlResolver` used to resolve namespaces referenced in `include` and `import` elements or `x-schema` attribute (XDR schemas). If this is `null`, external references are not resolved.</param>
  /// <exception cref="T:System.Xml.XmlException">The schema is not a valid schema.</exception>
  /// <returns>The `System.Xml.Schema.XmlSchema` added to the schema collection; `null` if the schema being added is an XDR schema or if there are compilation errors in the schema.</returns>
  public XmlSchema Add(string ns, XmlReader reader, XmlResolver resolver);

  /// <summary>Adds the `System.Xml.Schema.XmlSchema` to the collection.</summary>
  /// <param name="schema">The `XmlSchema` to add to the collection.</param>
  /// <returns>The `XmlSchema` object.</returns>
  public XmlSchema Add(XmlSchema schema);

  /// <summary>Adds the `System.Xml.Schema.XmlSchema` to the collection. The specified `System.Xml.XmlResolver` is used to resolve any external references.</summary>
  /// <param name="schema">The `XmlSchema` to add to the collection.</param>
  /// <param name="resolver">The `System.Xml.XmlResolver` used to resolve namespaces referenced in `include` and `import` elements. If this is `null`, external references are not resolved.</param>
  /// <exception cref="T:System.Xml.XmlException">The schema is not a valid schema.</exception>
  /// <returns>The `XmlSchema` added to the schema collection.</returns>
  public XmlSchema Add(XmlSchema schema, XmlResolver resolver);

  /// <summary>Adds all the namespaces defined in the given collection (including their associated schemas) to this collection.</summary>
  /// <param name="schema">The `XmlSchemaCollection` you want to add to this collection.</param>
  public void Add(XmlSchemaCollection schema);

  /// <summary>Gets a value indicating whether a schema with the specified namespace is in the collection.</summary>
  /// <param name="ns">The namespace URI associated with the schema. For XML Schemas, this will typically be the target namespace.</param>
  /// <returns>`true` if a schema with the specified namespace is in the collection; otherwise, `false`.</returns>
  public bool Contains(string ns);

  /// <summary>Gets a value indicating whether the `targetNamespace` of the specified `System.Xml.Schema.XmlSchema` is in the collection.</summary>
  /// <param name="schema">The `XmlSchema` object.</param>
  /// <returns>`true` if there is a schema in the collection with the same `targetNamespace`; otherwise, `false`.</returns>
  public bool Contains(XmlSchema schema);

  /// <summary>Copies all the `XmlSchema` objects from this collection into the given array starting at the given index.</summary>
  /// <param name="array">The array to copy the objects to.</param>
  /// <param name="index">The index in `array` where copying will begin.</param>
  public void CopyTo(XmlSchema[] array, int index);

  /// <summary>Provides support for the "for each" style iteration over the collection of schemas.</summary>
  /// <returns>An enumerator for iterating over all schemas in the current collection.</returns>
  public XmlSchemaCollectionEnumerator GetEnumerator();
}
