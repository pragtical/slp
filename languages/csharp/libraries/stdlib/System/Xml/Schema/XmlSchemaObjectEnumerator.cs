using System.Xml.Schema;

/// <summary>Represents the enumerator for the `System.Xml.Schema.XmlSchemaObjectCollection`.</summary>
public class XmlSchemaObjectEnumerator {

  /// <summary>Gets the current `System.Xml.Schema.XmlSchemaObject` in the collection.</summary>
  /// <returns>The current `System.Xml.Schema.XmlSchemaObject`.</returns>
  public XmlSchemaObject Current { get; }

  /// <summary>Moves to the next item in the collection.</summary>
  /// <returns>`false` at the end of the collection.</returns>
  public bool MoveNext();

  /// <summary>Resets the enumerator to the start of the collection.</summary>
  public void Reset();
}
