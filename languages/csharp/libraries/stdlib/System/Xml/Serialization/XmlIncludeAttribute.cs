using System.Xml.Serialization;

/// <summary>Allows the `System.Xml.Serialization.XmlSerializer` to recognize a type when it serializes or deserializes an object.</summary>
public class XmlIncludeAttribute : Attribute {

  /// <summary>Gets or sets the type of the object to include.</summary>
  /// <returns>The `System.Type` of the object to include.</returns>
  public Type Type { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlIncludeAttribute` class.</summary>
  /// <param name="type">The `System.Type` of the object to include.</param>
  public XmlIncludeAttribute(Type type);
}
