using System.ComponentModel.DataAnnotations;

/// <summary>Specifies the minimum and maximum length of collection/string data allowed in a property.</summary>
public class LengthAttribute : ValidationAttribute {

  /// <summary>Gets the maximum allowable length of the collection/string data.</summary>
  public int MaximumLength { get; }

  /// <summary>Gets the minimum allowable length of the collection/string data.</summary>
  public int MinimumLength { get; }

  /// <summary>Call `new LengthAttribute(minimumLength, maximumLength)`.</summary>
  public LengthAttribute(int minimumLength, int maximumLength);

  /// <summary>Applies formatting to a specified error message. (Overrides `System.ComponentModel.DataAnnotations.ValidationAttribute.FormatErrorMessage(System.String)`)</summary>
  /// <param name="name">The name to include in the formatted string.</param>
  /// <returns>A localized string to describe the minimum acceptable length.</returns>
  public string FormatErrorMessage(string name);

  /// <summary>Call `FormatMessage(format, name)` to obtain a `string` value.</summary>
  public string FormatMessage(string format, string name);

  /// <summary>Determines whether a specified object is valid. (Overrides `System.ComponentModel.DataAnnotations.ValidationAttribute.IsValid(System.Object)`)</summary>
  /// <param name="value">The object to validate.</param>
  /// <exception cref="T:System.InvalidOperationException">`System.ComponentModel.DataAnnotations.LengthAttribute.MinimumLength` is less than zero or `System.ComponentModel.DataAnnotations.LengthAttribute.MaximumLength` is less than `System.ComponentModel.DataAnnotations.LengthAttribute.MinimumLength`.</exception>
  /// <returns>`true` if the value is `null` or its length is between the specified minimum length and maximum length, otherwise `false`</returns>
  public bool IsValid(object value);
}
