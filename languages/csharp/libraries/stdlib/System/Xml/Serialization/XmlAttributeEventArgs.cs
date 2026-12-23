using System.Xml.Serialization;

/// <summary>Provides data for the `System.Xml.Serialization.XmlSerializer.UnknownAttribute` event.</summary>
public class XmlAttributeEventArgs : EventArgs {

  /// <summary>Gets an object that represents the unknown XML attribute.</summary>
  /// <returns>An `System.Xml.XmlAttribute` that represents the unknown XML attribute.</returns>
  public XmlAttribute Attr { get; }

  /// <summary>Gets a comma-delimited list of XML attribute names expected to be in an XML document instance.</summary>
  /// <returns>A comma-delimited list of XML attribute names. Each name is in the following format: `namespace`:`name`.</returns>
  public string ExpectedAttributes { get; }

  /// <summary>Gets the line number of the unknown XML attribute.</summary>
  /// <returns>The line number of the unknown XML attribute.</returns>
  public int LineNumber { get; }

  /// <summary>Gets the position in the line of the unknown XML attribute.</summary>
  /// <returns>The position number of the unknown XML attribute.</returns>
  public int LinePosition { get; }

  /// <summary>Gets the object being deserialized.</summary>
  /// <returns>The object being deserialized.</returns>
  public object ObjectBeingDeserialized { get; }
}
