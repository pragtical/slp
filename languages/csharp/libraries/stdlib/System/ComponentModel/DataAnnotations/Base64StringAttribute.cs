using System.ComponentModel.DataAnnotations;

/// <summary>Specifies that a data field value is a well-formed Base64 string.</summary>
public class Base64StringAttribute : ValidationAttribute {

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.Base64StringAttribute` class.</summary>
  public Base64StringAttribute();

  /// <summary>Determines whether a specified object is valid. (Overrides `System.ComponentModel.DataAnnotations.ValidationAttribute.IsValid(System.Object)`)</summary>
  /// <param name="value">The object to validate.</param>
  /// <returns>`true` if `value` is `null` or is a valid Base64 string, otherwise `false`</returns>
  public bool IsValid(object value);
}
