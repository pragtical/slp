using System.ComponentModel.DataAnnotations;

/// <summary>Specifies the maximum length of array or string data allowed in a property.</summary>
public class MaxLengthAttribute : ValidationAttribute {

  /// <summary>Gets the maximum allowable length of the array or string data.</summary>
  /// <returns>The maximum allowable length of the array or string data.</returns>
  public int Length { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.MaxLengthAttribute` class.</summary>
  public MaxLengthAttribute();

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.MaxLengthAttribute` class based on the `length` parameter.</summary>
  /// <param name="length">The maximum allowable length of array or string data.</param>
  public MaxLengthAttribute(int length);

  /// <summary>Applies formatting to a specified error message.</summary>
  /// <param name="name">The name to include in the formatted string.</param>
  /// <returns>A localized string to describe the maximum acceptable length.</returns>
  public string FormatErrorMessage(string name);

  /// <summary>Call `FormatMessage(format, name)` to obtain a `string` value.</summary>
  public string FormatMessage(string format, string name);

  /// <summary>Determines whether a specified object is valid.</summary>
  /// <param name="value">The object to validate.</param>
  /// <exception cref="T:System.InvalidOperationException">Length is zero or less than negative one.</exception>
  /// <returns>`true` if the value is null, or if the value is less than or equal to the specified maximum length; otherwise, `false`.</returns>
  public bool IsValid(object value);
}
