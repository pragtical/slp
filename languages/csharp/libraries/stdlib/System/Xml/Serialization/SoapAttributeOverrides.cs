using System.Xml.Serialization;

/// <summary>Allows you to override attributes applied to properties, fields, and classes when you use an `System.Xml.Serialization.XmlSerializer` to serialize or deserialize an object as encoded SOAP.</summary>
public class SoapAttributeOverrides {

  /// <summary>Gets the object associated with the specified (base class) type.</summary>
  /// <param name="type">The base class `System.Type` that is associated with the collection of attributes you want to retrieve.</param>
  /// <returns>A `System.Xml.Serialization.SoapAttributes` that represents the collection of overriding attributes.</returns>
  public SoapAttributes Item { get; }

  /// <summary>Gets the object associated with the specified (base class) type. The `member` parameter specifies the base class member that is overridden.</summary>
  /// <param name="type">The base class `System.Type` that is associated with the collection of attributes you want to override.</param>
  /// <param name="member">The name of the overridden member that specifies the `System.Xml.Serialization.SoapAttributes` to return.</param>
  /// <returns>A `System.Xml.Serialization.SoapAttributes` that represents the collection of overriding attributes.</returns>
  public SoapAttributes Item { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.SoapAttributeOverrides` class.</summary>
  public SoapAttributeOverrides();

  /// <summary>Adds a `System.Xml.Serialization.SoapAttributes` to the collection of `System.Xml.Serialization.SoapAttributes` objects contained by the `System.Xml.Serialization.SoapAttributeOverrides`. The `type` parameter specifies the object to be overridden by the `System.Xml.Serialization.SoapAttributes`. The `member` parameter specifies the name of a member that is overridden.</summary>
  /// <param name="type">The `System.Type` of the object to override.</param>
  /// <param name="member">The name of the member to override.</param>
  /// <param name="attributes">A `System.Xml.Serialization.SoapAttributes` that represents the overriding attributes.</param>
  public void Add(Type type, string member, SoapAttributes attributes);

  /// <summary>Adds a `System.Xml.Serialization.SoapAttributes` to a collection of `System.Xml.Serialization.SoapAttributes` objects. The `type` parameter specifies an object to be overridden by the `System.Xml.Serialization.SoapAttributes`.</summary>
  /// <param name="type">The `System.Type` of the object that is overridden.</param>
  /// <param name="attributes">A `System.Xml.Serialization.SoapAttributes` that represents the overriding attributes.</param>
  public void Add(Type type, SoapAttributes attributes);
}
