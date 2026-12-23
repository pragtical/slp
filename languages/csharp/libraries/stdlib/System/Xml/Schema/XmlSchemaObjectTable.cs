using System.Xml.Schema;

/// <summary>Provides the collections for contained elements in the `System.Xml.Schema.XmlSchema` class (for example, Attributes, AttributeGroups, Elements, and so on).</summary>
public class XmlSchemaObjectTable {

  /// <summary>Gets the number of items contained in the `System.Xml.Schema.XmlSchemaObjectTable`.</summary>
  /// <returns>The number of items contained in the `System.Xml.Schema.XmlSchemaObjectTable`.</returns>
  public int Count { get; }

  /// <summary>Returns the element in the `System.Xml.Schema.XmlSchemaObjectTable` specified by qualified name.</summary>
  /// <param name="name">The `System.Xml.XmlQualifiedName` of the element to return.</param>
  /// <returns>The `System.Xml.Schema.XmlSchemaObject` of the element in the `System.Xml.Schema.XmlSchemaObjectTable` specified by qualified name.</returns>
  public XmlSchemaObject Item { get; }

  /// <summary>Returns a collection of all the named elements in the `System.Xml.Schema.XmlSchemaObjectTable`.</summary>
  /// <returns>A collection of all the named elements in the `System.Xml.Schema.XmlSchemaObjectTable`.</returns>
  public ICollection Names { get; }

  /// <summary>Returns a collection of all the values for all the elements in the `System.Xml.Schema.XmlSchemaObjectTable`.</summary>
  /// <returns>A collection of all the values for all the elements in the `System.Xml.Schema.XmlSchemaObjectTable`.</returns>
  public ICollection Values { get; }

  /// <summary>Determines if the qualified name specified exists in the collection.</summary>
  /// <param name="name">The `System.Xml.XmlQualifiedName`.</param>
  /// <returns>`true` if the qualified name specified exists in the collection; otherwise, `false`.</returns>
  public bool Contains(XmlQualifiedName name);

  /// <summary>Returns an enumerator that can iterate through the `System.Xml.Schema.XmlSchemaObjectTable`.</summary>
  /// <returns>An `System.Collections.IDictionaryEnumerator` that can iterate through `System.Xml.Schema.XmlSchemaObjectTable`.</returns>
  public IDictionaryEnumerator GetEnumerator();
}
