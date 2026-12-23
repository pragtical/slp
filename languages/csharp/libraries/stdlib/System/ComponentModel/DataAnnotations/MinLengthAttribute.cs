using System.ComponentModel.DataAnnotations;

/// <summary>Specifies the minimum length of array or string data allowed in a property.</summary>
public class MinLengthAttribute : ValidationAttribute {

  /// <summary>Gets or sets the minimum allowable length of the array or string data.</summary>
  /// <returns>The minimum allowable length of the array or string data.</returns>
  public int Length { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.MinLengthAttribute` class.</summary>
  /// <param name="length">The length of the array or string data.</param>
  public MinLengthAttribute(int length);

  /// <summary>Applies formatting to a specified error message.</summary>
  /// <param name="name">The name to include in the formatted string.</param>
  /// <returns>A localized string to describe the minimum acceptable length.</returns>
  public string FormatErrorMessage(string name);

  /// <summary>Call `FormatMessage(format, name)` to obtain a `string` value.</summary>
  public string FormatMessage(string format, string name);

  /// <summary>Determines whether a specified object is valid.</summary>
  /// <param name="value">The object to validate.</param>
  /// <exception cref="T:System.InvalidOperationException">Length is less than zero.</exception>
  /// <returns>`true` if the specified object is valid; otherwise, `false`.</returns>
  public bool IsValid(object value);
}
