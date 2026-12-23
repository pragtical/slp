using System.Xml.Serialization;

/// <summary>Represents a collection of attribute objects that control how the `System.Xml.Serialization.XmlSerializer` serializes and deserializes SOAP methods.</summary>
public class SoapAttributes {

  /// <summary>Gets or sets the `System.Xml.Serialization.SoapAttributeAttribute` to override.</summary>
  /// <returns>A `System.Xml.Serialization.SoapAttributeAttribute` that overrides the behavior of the `System.Xml.Serialization.XmlSerializer` when the member is serialized.</returns>
  public SoapAttributeAttribute SoapAttribute { get; set; }

  /// <summary>Gets or sets the default value of an XML element or attribute.</summary>
  /// <returns>An object that represents the default value of an XML element or attribute.</returns>
  public object SoapDefaultValue { get; set; }

  /// <summary>Gets or sets a `System.Xml.Serialization.SoapElementAttribute` to override.</summary>
  /// <returns>The `System.Xml.Serialization.SoapElementAttribute` to override.</returns>
  public SoapElementAttribute SoapElement { get; set; }

  /// <summary>Gets or sets an object that specifies how the `System.Xml.Serialization.XmlSerializer` serializes a SOAP enumeration.</summary>
  /// <returns>An object that specifies how the `System.Xml.Serialization.XmlSerializer` serializes an enumeration member.</returns>
  public SoapEnumAttribute SoapEnum { get; set; }

  /// <summary>Gets or sets a value that specifies whether the `System.Xml.Serialization.XmlSerializer` serializes a public field or property as encoded SOAP XML.</summary>
  /// <returns>`true` if the `System.Xml.Serialization.XmlSerializer` must not serialize the field or property; otherwise, `false`.</returns>
  public bool SoapIgnore { get; set; }

  /// <summary>Gets or sets an object that instructs the `System.Xml.Serialization.XmlSerializer` how to serialize an object type into encoded SOAP XML.</summary>
  /// <returns>A `System.Xml.Serialization.SoapTypeAttribute` that either overrides a `System.Xml.Serialization.SoapTypeAttribute` applied to a class declaration, or is applied to a class declaration.</returns>
  public SoapTypeAttribute SoapType { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.SoapAttributes` class.</summary>
  public SoapAttributes();

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.SoapAttributes` class using the specified custom type.</summary>
  /// <param name="provider">Any object that implements the `System.Reflection.ICustomAttributeProvider` interface, such as the `System.Type` class.</param>
  public SoapAttributes(ICustomAttributeProvider provider);
}
