using System.ComponentModel.DataAnnotations;

/// <summary>Specifies the minimum and maximum length of characters that are allowed in a data field.</summary>
public class StringLengthAttribute : ValidationAttribute {

  /// <summary>Gets or sets the maximum length of a string.</summary>
  /// <returns>The maximum length a string.</returns>
  public int MaximumLength { get; }

  /// <summary>Gets or sets the minimum length of a string.</summary>
  /// <returns>The minimum length of a string.</returns>
  public int MinimumLength { get; set; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.StringLengthAttribute` class by using a specified maximum length.</summary>
  /// <param name="maximumLength">The maximum length of a string.</param>
  public StringLengthAttribute(int maximumLength);

  /// <summary>Applies formatting to a specified error message.</summary>
  /// <param name="name">The name of the field that caused the validation failure.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`maximumLength` is negative. -or- `maximumLength` is less than `minimumLength`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current attribute is ill-formed.</exception>
  /// <returns>The formatted error message.</returns>
  public string FormatErrorMessage(string name);

  /// <summary>Call `FormatMessage(format, name)` to obtain a `string` value.</summary>
  public string FormatMessage(string format, string name);

  /// <summary>Determines whether a specified object is valid.</summary>
  /// <param name="value">The object to validate.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`maximumLength` is negative. -or- `maximumLength` is less than `System.ComponentModel.DataAnnotations.StringLengthAttribute.MinimumLength`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current attribute is ill-formed.</exception>
  /// <returns>`true` if the specified object is valid; otherwise, `false`.</returns>
  public bool IsValid(object value);
}
