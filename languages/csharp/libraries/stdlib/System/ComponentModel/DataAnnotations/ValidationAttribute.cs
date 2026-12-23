using System.ComponentModel.DataAnnotations;

/// <summary>Serves as the base class for all validation attributes.</summary>
public class ValidationAttribute : Attribute {

  /// <summary>Gets or sets an error message to associate with a validation control if validation fails.</summary>
  /// <returns>The error message that is associated with the validation control.</returns>
  public string ErrorMessage { get; set; }

  /// <summary>Gets or sets the error message resource name to use in order to look up the `System.ComponentModel.DataAnnotations.ValidationAttribute.ErrorMessageResourceType` property value if validation fails.</summary>
  /// <returns>The error message resource that is associated with a validation control.</returns>
  public string ErrorMessageResourceName { get; set; }

  /// <summary>Gets or sets the resource type to use for error-message lookup if validation fails.</summary>
  /// <returns>The type of error message that is associated with a validation control.</returns>
  public Type ErrorMessageResourceType { get; set; }

  /// <summary>Gets a value that indicates whether the attribute requires validation context.</summary>
  /// <returns>`true` if the attribute requires validation context; otherwise, `false`.</returns>
  public bool RequiresValidationContext { get; }

  /// <summary>Applies formatting to an error message, based on the data field where the error occurred.</summary>
  /// <param name="name">The name to include in the formatted message.</param>
  /// <exception cref="T:System.InvalidOperationException">The current attribute is malformed.</exception>
  /// <returns>An instance of the formatted error message.</returns>
  public string FormatErrorMessage(string name);

  /// <summary>Call `FormatMessage(format, name)` to obtain a `string` value.</summary>
  public string FormatMessage(string format, string name);

  /// <summary>Checks whether the specified value is valid with respect to the current validation attribute.</summary>
  /// <param name="value">The value to validate.</param>
  /// <param name="validationContext">The context information about the validation operation.</param>
  /// <exception cref="T:System.InvalidOperationException">The current attribute is malformed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`validationContext` is `null`.</exception>
  /// <exception cref="T:System.NotImplementedException">`System.ComponentModel.DataAnnotations.ValidationAttribute.IsValid(System.Object,System.ComponentModel.DataAnnotations.ValidationContext)` has not been implemented by a derived class.</exception>
  /// <returns>An instance of the `System.ComponentModel.DataAnnotations.ValidationResult` class.</returns>
  public ValidationResult GetValidationResult(object value, ValidationContext validationContext);

  /// <summary>Determines whether the specified value of the object is valid.</summary>
  /// <param name="value">The value of the object to validate.</param>
  /// <exception cref="T:System.InvalidOperationException">The current attribute is malformed.</exception>
  /// <exception cref="T:System.NotImplementedException">Neither overload of `IsValid` has been implemented by a derived class.</exception>
  /// <returns>`true` if the specified value is valid; otherwise, `false`.</returns>
  public bool IsValid(object value);

  /// <summary>Validates the specified object.</summary>
  /// <param name="value">The object to validate.</param>
  /// <param name="validationContext">The `System.ComponentModel.DataAnnotations.ValidationContext` object that describes the context where the validation checks are performed. This parameter cannot be `null`.</param>
  /// <exception cref="T:System.ComponentModel.DataAnnotations.ValidationException">Validation failed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current attribute is malformed.</exception>
  /// <exception cref="T:System.NotImplementedException">`System.ComponentModel.DataAnnotations.ValidationAttribute.IsValid(System.Object,System.ComponentModel.DataAnnotations.ValidationContext)` has not been implemented by a derived class.</exception>
  public void Validate(object value, ValidationContext validationContext);

  /// <summary>Validates the specified object.</summary>
  /// <param name="value">The value of the object to validate.</param>
  /// <param name="name">The name to include in the error message.</param>
  /// <exception cref="T:System.ComponentModel.DataAnnotations.ValidationException">`value` is not valid.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current attribute is malformed.</exception>
  public void Validate(object value, string name);
}
