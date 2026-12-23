using System.ComponentModel.DataAnnotations;

/// <summary>Specifies that a data field value is a well-formed phone number.</summary>
public class PhoneAttribute : DataTypeAttribute {

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.PhoneAttribute` class.</summary>
  public PhoneAttribute();

  /// <summary>Determines whether the specified phone number is in a valid phone number format.</summary>
  /// <param name="value">The value to validate.</param>
  /// <returns>`true` if the phone number is valid; otherwise, `false`.</returns>
  public bool IsValid(object value);
}
