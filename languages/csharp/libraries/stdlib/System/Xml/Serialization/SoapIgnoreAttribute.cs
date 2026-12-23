using System.Xml.Serialization;

/// <summary>Instructs the `System.Xml.Serialization.XmlSerializer` not to serialize the public field or public read/write property value.</summary>
public class SoapIgnoreAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.SoapIgnoreAttribute` class.</summary>
  public SoapIgnoreAttribute();
}
