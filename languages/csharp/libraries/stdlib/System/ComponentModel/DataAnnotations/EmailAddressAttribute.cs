using System.ComponentModel.DataAnnotations;

/// <summary>Validates an email address.</summary>
public class EmailAddressAttribute : DataTypeAttribute {

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.EmailAddressAttribute` class.</summary>
  public EmailAddressAttribute();

  /// <summary>Determines whether the specified value matches the pattern of a valid email address.</summary>
  /// <param name="value">The value to validate.</param>
  /// <returns>`true` if the specified value is valid or `null`; otherwise, `false`.</returns>
  public bool IsValid(object value);
}
