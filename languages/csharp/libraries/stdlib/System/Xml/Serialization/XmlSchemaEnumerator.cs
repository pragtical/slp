using System.Xml.Serialization;

/// <summary>Enables iteration over a collection of `System.Xml.Schema.XmlSchema` objects.</summary>
public class XmlSchemaEnumerator {

  /// <summary>Gets the current element in the collection.</summary>
  /// <returns>The current `System.Xml.Schema.XmlSchema` object in the collection.</returns>
  public XmlSchema Current { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlSchemaEnumerator` class.</summary>
  /// <param name="list">The `System.Xml.Serialization.XmlSchemas` object you want to iterate over.</param>
  public XmlSchemaEnumerator(XmlSchemas list);

  /// <summary>Releases all resources used by the `System.Xml.Serialization.XmlSchemaEnumerator`.</summary>
  public void Dispose();

  /// <summary>Advances the enumerator to the next item in the collection.</summary>
  /// <returns>`true` if the move is successful; otherwise, `false`.</returns>
  public bool MoveNext();
}
