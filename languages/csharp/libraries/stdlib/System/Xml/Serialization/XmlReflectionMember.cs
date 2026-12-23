using System.Xml.Serialization;

/// <summary>Provides mappings between code entities in .NET Web service methods and the content of Web Services Description Language (WSDL) messages that are defined for SOAP Web services.</summary>
public class XmlReflectionMember {

  /// <summary>Gets or sets a value that indicates whether the `System.Xml.Serialization.XmlReflectionMember` represents a Web service method return value, as opposed to an output parameter.</summary>
  /// <returns>`true`, if the member represents a Web service return value; otherwise, `false`.</returns>
  public bool IsReturnValue { get; set; }

  /// <summary>Gets or sets the name of the Web service method member for this mapping.</summary>
  /// <returns>The name of the Web service method.</returns>
  public string MemberName { get; set; }

  /// <summary>Gets or sets the type of the Web service method member code entity that is represented by this mapping.</summary>
  /// <returns>The `System.Type` of the Web service method member code entity that is represented by this mapping.</returns>
  public Type MemberType { get; set; }

  /// <summary>Gets or sets a value that indicates that the value of the corresponding XML element definition's `isNullable` attribute is `false`.</summary>
  /// <returns>`true` to override the `System.Xml.Serialization.XmlElementAttribute.IsNullable` property; otherwise, `false`.</returns>
  public bool OverrideIsNullable { get; set; }

  /// <summary>Gets or sets a `System.Xml.Serialization.SoapAttributes` with the collection of SOAP-related attributes that have been applied to the member code entity.</summary>
  /// <returns>A `System.Xml.Serialization.SoapAttributes` that contains the objects that represent SOAP attributes applied to the member.</returns>
  public SoapAttributes SoapAttributes { get; set; }

  /// <summary>Gets or sets an `System.Xml.Serialization.XmlAttributes` with the collection of `System.Xml.Serialization.XmlSerializer`-related attributes that have been applied to the member code entity.</summary>
  /// <returns>An `System.Xml.Serialization.XmlAttributes` that represents XML attributes that have been applied to the member code.</returns>
  public XmlAttributes XmlAttributes { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlReflectionMember` class.</summary>
  public XmlReflectionMember();
}
