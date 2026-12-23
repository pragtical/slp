using System.ComponentModel.DataAnnotations;

/// <summary>Specifies that a data field value is required.</summary>
public class RequiredAttribute : ValidationAttribute {

  /// <summary>Gets or sets a value that indicates whether an empty string is allowed.</summary>
  /// <returns>`true` if an empty string is allowed; otherwise, `false`. The default value is `false`.</returns>
  public bool AllowEmptyStrings { get; set; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.RequiredAttribute` class.</summary>
  public RequiredAttribute();

  /// <summary>Checks that the value of the required data field is not empty.</summary>
  /// <param name="value">The data field value to validate.</param>
  /// <exception cref="T:System.ComponentModel.DataAnnotations.ValidationException">The data field value was `null`.</exception>
  /// <returns>`true` if validation is successful; otherwise, `false`.</returns>
  public bool IsValid(object value);
}
