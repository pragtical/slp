using System.Xml.Serialization;

/// <summary>Provides data for the `System.Xml.Serialization.XmlSerializer.UnknownElement` event.</summary>
public class XmlElementEventArgs : EventArgs {

  /// <summary>Gets the object that represents the unknown XML element.</summary>
  /// <returns>The object that represents the unknown XML element.</returns>
  public XmlElement Element { get; }

  /// <summary>Gets a comma-delimited list of XML element names expected to be in an XML document instance.</summary>
  /// <returns>A comma-delimited list of XML element names. Each name is in the following format: `namespace`:`name`.</returns>
  public string ExpectedElements { get; }

  /// <summary>Gets the line number where the unknown element was encountered if the XML reader is an `System.Xml.XmlTextReader`.</summary>
  /// <returns>The line number where the unknown element was encountered if the XML reader is an `System.Xml.XmlTextReader`; otherwise, -1.</returns>
  public int LineNumber { get; }

  /// <summary>Gets the place in the line where the unknown element occurs if the XML reader is an `System.Xml.XmlTextReader`.</summary>
  /// <returns>The number in the line where the unknown element occurs if the XML reader is an `System.Xml.XmlTextReader`; otherwise, -1.</returns>
  public int LinePosition { get; }

  /// <summary>Gets the object the `System.Xml.Serialization.XmlSerializer` is deserializing.</summary>
  /// <returns>The object that is being deserialized by the `System.Xml.Serialization.XmlSerializer`.</returns>
  public object ObjectBeingDeserialized { get; }
}
