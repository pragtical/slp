using System.ComponentModel.DataAnnotations;

/// <summary>Specifies a custom validation method that is used to validate a property or class instance.</summary>
public class CustomValidationAttribute : ValidationAttribute {

  /// <summary>Gets the validation method.</summary>
  /// <returns>The name of the validation method.</returns>
  public string Method { get; }

  /// <summary>Gets the type that performs custom validation.</summary>
  /// <returns>The type that performs custom validation.</returns>
  public Type ValidatorType { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.CustomValidationAttribute` class.</summary>
  /// <param name="validatorType">The type that contains the method that performs custom validation.</param>
  /// <param name="method">The method that performs custom validation.</param>
  public CustomValidationAttribute(Type validatorType, string method);

  /// <summary>Formats a validation error message.</summary>
  /// <param name="name">The name to include in the formatted message.</param>
  /// <exception cref="T:System.InvalidOperationException">The current attribute is malformed.</exception>
  /// <returns>An instance of the formatted error message.</returns>
  public string FormatErrorMessage(string name);
}
