using System.Xml.Serialization;

/// <summary>Provides custom formatting for XML serialization and deserialization.</summary>
public interface IXmlSerializable {

  /// <summary>This method is reserved and should not be used. When implementing the `IXmlSerializable` interface, you should return `null` (`Nothing` in Visual Basic) from this method, and instead, if specifying a custom schema is required, apply the `System.Xml.Serialization.XmlSchemaProviderAttribute` to the class.</summary>
  /// <returns>An `System.Xml.Schema.XmlSchema` that describes the XML representation of the object that is produced by the `System.Xml.Serialization.IXmlSerializable.WriteXml(System.Xml.XmlWriter)` method and consumed by the `System.Xml.Serialization.IXmlSerializable.ReadXml(System.Xml.XmlReader)` method.</returns>
  public XmlSchema GetSchema();

  /// <summary>Generates an object from its XML representation.</summary>
  /// <param name="reader">The `System.Xml.XmlReader` stream from which the object is deserialized.</param>
  public void ReadXml(XmlReader reader);

  /// <summary>Converts an object into its XML representation.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` stream to which the object is serialized.</param>
  public void WriteXml(XmlWriter writer);
}
