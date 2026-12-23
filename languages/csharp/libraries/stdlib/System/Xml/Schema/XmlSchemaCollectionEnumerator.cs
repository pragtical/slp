using System.Xml.Schema;

/// <summary>Supports a simple iteration over a collection. This class cannot be inherited.</summary>
public class XmlSchemaCollectionEnumerator {

  /// <summary>Gets the current `System.Xml.Schema.XmlSchema` in the collection.</summary>
  /// <returns>The current `XmlSchema` in the collection.</returns>
  public XmlSchema Current { get; }

  /// <summary>Advances the enumerator to the next schema in the collection.</summary>
  /// <returns>`true` if the move was successful; `false` if the enumerator has passed the end of the collection.</returns>
  public bool MoveNext();
}
