using System.Xml.Serialization;

/// <summary>Contains fields that can be used to pass event delegates to a thread-safe `erload:System.Xml.Serialization.XmlSerializer.Deserialize` method of the `System.Xml.Serialization.XmlSerializer`.</summary>
public struct XmlDeserializationEvents {

  /// <summary>Gets or sets an object that represents the method that handles the `System.Xml.Serialization.XmlSerializer.UnknownAttribute` event.</summary>
  /// <returns>An `System.Xml.Serialization.XmlAttributeEventHandler` that points to the event handler.</returns>
  public XmlAttributeEventHandler OnUnknownAttribute { get; set; }

  /// <summary>Gets or sets an object that represents the method that handles the `System.Xml.Serialization.XmlSerializer.UnknownElement` event.</summary>
  /// <returns>An `System.Xml.Serialization.XmlElementEventHandler` that points to the event handler.</returns>
  public XmlElementEventHandler OnUnknownElement { get; set; }

  /// <summary>Gets or sets an object that represents the method that handles the `System.Xml.Serialization.XmlSerializer.UnknownNode` event.</summary>
  /// <returns>An `System.Xml.Serialization.XmlNodeEventHandler` that points to the event handler.</returns>
  public XmlNodeEventHandler OnUnknownNode { get; set; }

  /// <summary>Gets or sets an object that represents the method that handles the `System.Xml.Serialization.XmlSerializer.UnreferencedObject` event.</summary>
  /// <returns>An `System.Xml.Serialization.UnreferencedObjectEventHandler` that points to the event handler.</returns>
  public UnreferencedObjectEventHandler OnUnreferencedObject { get; set; }
}
