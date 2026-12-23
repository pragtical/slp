using System.ComponentModel.DataAnnotations;

/// <summary>Provides an attribute that compares two properties.</summary>
public class CompareAttribute : ValidationAttribute {

  /// <summary>Gets the property to compare with the current property.</summary>
  /// <returns>The other property.</returns>
  public string OtherProperty { get; }

  /// <summary>Gets the display name of the other property.</summary>
  /// <returns>The display name of the other property.</returns>
  public string OtherPropertyDisplayName { get; }

  /// <summary>Gets a value that indicates whether the attribute requires validation context.</summary>
  /// <returns>`true` if the attribute requires validation context; otherwise, `false`.</returns>
  public bool RequiresValidationContext { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.CompareAttribute` class.</summary>
  /// <param name="otherProperty">The property to compare with the current property.</param>
  public CompareAttribute(string otherProperty);

  /// <summary>Applies formatting to an error message, based on the data field where the error occurred.</summary>
  /// <param name="name">The name of the field that caused the validation failure.</param>
  /// <returns>The formatted error message.</returns>
  public string FormatErrorMessage(string name);

  /// <summary>Call `FormatMessage(format, name)` to obtain a `string` value.</summary>
  public string FormatMessage(string format, string name);
}
