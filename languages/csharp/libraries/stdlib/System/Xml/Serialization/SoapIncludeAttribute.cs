using System.Xml.Serialization;

/// <summary>Allows the `System.Xml.Serialization.XmlSerializer` to recognize a type when it serializes or deserializes an object as encoded SOAP XML.</summary>
public class SoapIncludeAttribute : Attribute {

  /// <summary>Gets or sets the type of the object to use when serializing or deserializing an object.</summary>
  /// <returns>The type of the object to include.</returns>
  public Type Type { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.SoapIncludeAttribute` class using the specified type.</summary>
  /// <param name="type">The type of the object to include.</param>
  public SoapIncludeAttribute(Type type);
}
