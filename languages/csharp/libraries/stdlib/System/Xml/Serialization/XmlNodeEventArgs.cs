using System.Xml.Serialization;

/// <summary>Provides data for the `System.Xml.Serialization.XmlSerializer.UnknownNode` event.</summary>
public class XmlNodeEventArgs : EventArgs {

  /// <summary>Gets the line number of the unknown XML node.</summary>
  /// <returns>The line number of the unknown XML node.</returns>
  public int LineNumber { get; }

  /// <summary>Gets the position in the line of the unknown XML node.</summary>
  /// <returns>The position number of the unknown XML node.</returns>
  public int LinePosition { get; }

  /// <summary>Gets the XML local name of the XML node being deserialized.</summary>
  /// <returns>The XML local name of the node being deserialized.</returns>
  public string LocalName { get; }

  /// <summary>Gets the name of the XML node being deserialized.</summary>
  /// <returns>The name of the node being deserialized.</returns>
  public string Name { get; }

  /// <summary>Gets the namespace URI that is associated with the XML node being deserialized.</summary>
  /// <returns>The namespace URI that is associated with the XML node being deserialized.</returns>
  public string NamespaceURI { get; }

  /// <summary>Gets the type of the XML node being deserialized.</summary>
  /// <returns>The `System.Xml.XmlNodeType` that represents the XML node being deserialized.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets the object being deserialized.</summary>
  /// <returns>The `System.Object` being deserialized.</returns>
  public object ObjectBeingDeserialized { get; }

  /// <summary>Gets the text of the XML node being deserialized.</summary>
  /// <returns>The text of the XML node being deserialized.</returns>
  public string Text { get; }
}
