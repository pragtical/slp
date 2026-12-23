using System.ComponentModel.DataAnnotations;

/// <summary>Specifies that a data field value in ASP.NET Dynamic Data must match the specified regular expression.</summary>
public class RegularExpressionAttribute : ValidationAttribute {

  /// <summary>Gets the timeout to use when matching the regular expression pattern</summary>
  public TimeSpan MatchTimeout { get; }

  /// <summary>Gets or sets the amount of time in milliseconds to execute a single matching operation before the operation times out.</summary>
  /// <returns>The amount of time in milliseconds to execute a single matching operation.</returns>
  public int MatchTimeoutInMilliseconds { get; set; }

  /// <summary>Gets the regular expression pattern.</summary>
  /// <returns>The pattern to match.</returns>
  public string Pattern { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.RegularExpressionAttribute` class.</summary>
  /// <param name="pattern">The regular expression that is used to validate the data field value.</param>
  /// <exception cref="T:System.ArgumentNullException">`pattern` is `null`.</exception>
  public RegularExpressionAttribute(string pattern);

  /// <summary>Formats the error message to display if the regular expression validation fails.</summary>
  /// <param name="name">The name of the field that caused the validation failure.</param>
  /// <exception cref="T:System.InvalidOperationException">The current attribute is ill-formed.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.ComponentModel.DataAnnotations.RegularExpressionAttribute.Pattern` is not a valid regular expression.</exception>
  /// <returns>The formatted error message.</returns>
  public string FormatErrorMessage(string name);

  /// <summary>Call `FormatMessage(format, name)` to obtain a `string` value.</summary>
  public string FormatMessage(string format, string name);

  /// <summary>Checks whether the value entered by the user matches the regular expression pattern.</summary>
  /// <param name="value">The data field value to validate.</param>
  /// <exception cref="T:System.ComponentModel.DataAnnotations.ValidationException">The data field value did not match the regular expression pattern.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current attribute is ill-formed.</exception>
  /// <exception cref="T:System.ArgumentException">`System.ComponentModel.DataAnnotations.RegularExpressionAttribute.Pattern` is not a valid regular expression.</exception>
  /// <returns>`true` if validation is successful; otherwise, `false`.</returns>
  public bool IsValid(object value);
}
