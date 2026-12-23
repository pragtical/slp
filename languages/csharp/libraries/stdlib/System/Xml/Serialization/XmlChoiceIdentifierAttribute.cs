using System.Xml.Serialization;

/// <summary>Specifies that the member can be further detected by using an enumeration.</summary>
public class XmlChoiceIdentifierAttribute : Attribute {

  /// <summary>Gets or sets the name of the field that returns the enumeration to use when detecting types.</summary>
  /// <returns>The name of a field that returns an enumeration.</returns>
  public string MemberName { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlChoiceIdentifierAttribute` class.</summary>
  public XmlChoiceIdentifierAttribute();

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlChoiceIdentifierAttribute` class.</summary>
  /// <param name="name">The member name that returns the enumeration used to detect a choice.</param>
  public XmlChoiceIdentifierAttribute(string name);
}
