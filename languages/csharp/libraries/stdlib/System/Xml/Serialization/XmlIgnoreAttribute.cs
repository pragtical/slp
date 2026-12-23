using System.Xml.Serialization;

/// <summary>Instructs the `System.Xml.Serialization.XmlSerializer.Serialize(System.IO.TextWriter,System.Object)` method of the `System.Xml.Serialization.XmlSerializer` not to serialize the public field or public read/write property value.</summary>
public class XmlIgnoreAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlIgnoreAttribute` class.</summary>
  public XmlIgnoreAttribute();
}
