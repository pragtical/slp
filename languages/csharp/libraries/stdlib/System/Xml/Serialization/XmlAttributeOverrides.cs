using System.Xml.Serialization;

/// <summary>Allows you to override property, field, and class attributes when you use the `System.Xml.Serialization.XmlSerializer` to serialize or deserialize an object.</summary>
public class XmlAttributeOverrides {

  /// <summary>Gets the object associated with the specified, base-class, type.</summary>
  /// <param name="type">The base class `System.Type` that is associated with the collection of attributes you want to retrieve.</param>
  /// <returns>An `System.Xml.Serialization.XmlAttributes` that represents the collection of overriding attributes.</returns>
  public XmlAttributes Item { get; }

  /// <summary>Gets the object associated with the specified (base-class) type. The member parameter specifies the base-class member that is overridden.</summary>
  /// <param name="type">The base class `System.Type` that is associated with the collection of attributes you want.</param>
  /// <param name="member">The name of the overridden member that specifies the `System.Xml.Serialization.XmlAttributes` to return.</param>
  /// <returns>An `System.Xml.Serialization.XmlAttributes` that represents the collection of overriding attributes.</returns>
  public XmlAttributes Item { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlAttributeOverrides` class.</summary>
  public XmlAttributeOverrides();

  /// <summary>Adds an `System.Xml.Serialization.XmlAttributes` object to the collection of `System.Xml.Serialization.XmlAttributes` objects. The `type` parameter specifies an object to be overridden. The `member` parameter specifies the name of a member that is overridden.</summary>
  /// <param name="type">The `System.Type` of the object to override.</param>
  /// <param name="member">The name of the member to override.</param>
  /// <param name="attributes">An `System.Xml.Serialization.XmlAttributes` object that represents the overriding attributes.</param>
  public void Add(Type type, string member, XmlAttributes attributes);

  /// <summary>Adds an `System.Xml.Serialization.XmlAttributes` object to the collection of `System.Xml.Serialization.XmlAttributes` objects. The `type` parameter specifies an object to be overridden by the `System.Xml.Serialization.XmlAttributes` object.</summary>
  /// <param name="type">The `System.Type` of the object that is overridden.</param>
  /// <param name="attributes">An `System.Xml.Serialization.XmlAttributes` object that represents the overriding attributes.</param>
  public void Add(Type type, XmlAttributes attributes);
}
