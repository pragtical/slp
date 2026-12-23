using System.ComponentModel.DataAnnotations;

/// <summary>Defines a helper class that can be used to validate objects, properties, and methods when it is included in their associated `System.ComponentModel.DataAnnotations.ValidationAttribute` attributes.</summary>
public class Validator {

  /// <summary>Determines whether the specified object is valid using the validation context and validation results collection.</summary>
  /// <param name="instance">The object to validate.</param>
  /// <param name="validationContext">The context that describes the object to validate.</param>
  /// <param name="validationResults">A collection to hold each failed validation.</param>
  /// <exception cref="T:System.ArgumentNullException">`instance` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`instance` doesn't match the `System.ComponentModel.DataAnnotations.ValidationContext.ObjectInstance`on `validationContext`.</exception>
  /// <returns>`true` if the object validates; otherwise, `false`.</returns>
  public static bool TryValidateObject(object instance, ValidationContext validationContext, ICollection<ValidationResult> validationResults);

  /// <summary>Determines whether the specified object is valid using the validation context, validation results collection, and a value that specifies whether to validate all properties.</summary>
  /// <param name="instance">The object to validate.</param>
  /// <param name="validationContext">The context that describes the object to validate.</param>
  /// <param name="validationResults">A collection to hold each failed validation.</param>
  /// <param name="validateAllProperties">`true` to validate all properties; if `false`, only required attributes are validated.</param>
  /// <exception cref="T:System.ArgumentNullException">`instance` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`instance` doesn't match the`System.ComponentModel.DataAnnotations.ValidationContext.ObjectInstance`on `validationContext`.</exception>
  /// <returns>`true` if the object validates; otherwise, `false`.</returns>
  public static bool TryValidateObject(object instance, ValidationContext validationContext, ICollection<ValidationResult> validationResults, bool validateAllProperties);

  /// <summary>Call `Validator.TryValidateObjectAsync(instance, validationContext, validationResults, cancellationToken)` to obtain a `Task&lt;bool&gt;` value.</summary>
  public static Task<bool> TryValidateObjectAsync(object instance, ValidationContext validationContext, ICollection<ValidationResult> validationResults, CancellationToken cancellationToken = default);

  /// <summary>Call `Validator.TryValidateObjectAsync(instance, validationContext, validationResults, validateAllProperties, cancellationToken)` to obtain a `Task&lt;bool&gt;` value.</summary>
  public static Task<bool> TryValidateObjectAsync(object instance, ValidationContext validationContext, ICollection<ValidationResult> validationResults, bool validateAllProperties, CancellationToken cancellationToken = default);

  /// <summary>Validates the property.</summary>
  /// <param name="value">The value to validate.</param>
  /// <param name="validationContext">The context that describes the property to validate.</param>
  /// <param name="validationResults">A collection to hold each failed validation.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` cannot be assigned to the property. -or- `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.ComponentModel.DataAnnotations.ValidationContext.MemberName` property of `validationContext` is not a valid property.</exception>
  /// <returns>`true` if the property validates; otherwise, `false`.</returns>
  public static bool TryValidateProperty(object value, ValidationContext validationContext, ICollection<ValidationResult> validationResults);

  /// <summary>Call `Validator.TryValidatePropertyAsync(value, validationContext, validationResults, cancellationToken)` to obtain a `Task&lt;bool&gt;` value.</summary>
  public static Task<bool> TryValidatePropertyAsync(object value, ValidationContext validationContext, ICollection<ValidationResult> validationResults, CancellationToken cancellationToken = default);

  /// <summary>Returns a value that indicates whether the specified value is valid with the specified attributes.</summary>
  /// <param name="value">The value to validate.</param>
  /// <param name="validationContext">The context that describes the object to validate.</param>
  /// <param name="validationResults">A collection to hold failed validations.</param>
  /// <param name="validationAttributes">The validation attributes.</param>
  /// <returns>`true` if the object validates; otherwise, `false`.</returns>
  public static bool TryValidateValue(object value, ValidationContext validationContext, ICollection<ValidationResult> validationResults, IEnumerable<ValidationAttribute> validationAttributes);

  /// <summary>Call `Validator.TryValidateValueAsync(value, validationContext, validationResults, validationAttributes, cancellationToken)` to obtain a `Task&lt;bool&gt;` value.</summary>
  public static Task<bool> TryValidateValueAsync(object value, ValidationContext validationContext, ICollection<ValidationResult> validationResults, IEnumerable<ValidationAttribute> validationAttributes, CancellationToken cancellationToken = default);

  /// <summary>Determines whether the specified object is valid using the validation context.</summary>
  /// <param name="instance">The object to validate.</param>
  /// <param name="validationContext">The context that describes the object to validate.</param>
  /// <exception cref="T:System.ComponentModel.DataAnnotations.ValidationException">The object is not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">`instance` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`instance` doesn't match the `System.ComponentModel.DataAnnotations.ValidationContext.ObjectInstance` on `validationContext`.</exception>
  public static void ValidateObject(object instance, ValidationContext validationContext);

  /// <summary>Determines whether the specified object is valid using the validation context, and a value that specifies whether to validate all properties.</summary>
  /// <param name="instance">The object to validate.</param>
  /// <param name="validationContext">The context that describes the object to validate.</param>
  /// <param name="validateAllProperties">`true` to validate all properties; otherwise, `false`.</param>
  /// <exception cref="T:System.ComponentModel.DataAnnotations.ValidationException">`instance` is not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">`instance` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`instance` doesn't match the `System.ComponentModel.DataAnnotations.ValidationContext.ObjectInstance` on `validationContext`.</exception>
  public static void ValidateObject(object instance, ValidationContext validationContext, bool validateAllProperties);

  /// <summary>Call `Validator.ValidateObjectAsync(instance, validationContext, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task ValidateObjectAsync(object instance, ValidationContext validationContext, CancellationToken cancellationToken = default);

  /// <summary>Call `Validator.ValidateObjectAsync(instance, validationContext, validateAllProperties, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task ValidateObjectAsync(object instance, ValidationContext validationContext, bool validateAllProperties, CancellationToken cancellationToken = default);

  /// <summary>Validates the property.</summary>
  /// <param name="value">The value to validate.</param>
  /// <param name="validationContext">The context that describes the property to validate.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` cannot be assigned to the property.</exception>
  /// <exception cref="T:System.ComponentModel.DataAnnotations.ValidationException">The `value` parameter is not valid.</exception>
  public static void ValidateProperty(object value, ValidationContext validationContext);

  /// <summary>Call `Validator.ValidatePropertyAsync(value, validationContext, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task ValidatePropertyAsync(object value, ValidationContext validationContext, CancellationToken cancellationToken = default);

  /// <summary>Validates the specified attributes.</summary>
  /// <param name="value">The value to validate.</param>
  /// <param name="validationContext">The context that describes the object to validate.</param>
  /// <param name="validationAttributes">The validation attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">The `validationContext` parameter is `null`.</exception>
  /// <exception cref="T:System.ComponentModel.DataAnnotations.ValidationException">The `value` parameter does not validate with the `validationAttributes` parameter.</exception>
  public static void ValidateValue(object value, ValidationContext validationContext, IEnumerable<ValidationAttribute> validationAttributes);

  /// <summary>Call `Validator.ValidateValueAsync(value, validationContext, validationAttributes, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task ValidateValueAsync(object value, ValidationContext validationContext, IEnumerable<ValidationAttribute> validationAttributes, CancellationToken cancellationToken = default);
}
