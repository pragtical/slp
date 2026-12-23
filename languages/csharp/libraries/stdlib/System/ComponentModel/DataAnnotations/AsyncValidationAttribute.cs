using System.ComponentModel.DataAnnotations;

/// <summary>Use `AsyncValidationAttribute` from `System.ComponentModel.DataAnnotations.AsyncValidationAttribute`.</summary>
public class AsyncValidationAttribute : ValidationAttribute {

  /// <summary>Call `GetValidationResultAsync(value, validationContext, cancellationToken)` to obtain a `Task&lt;ValidationResult&gt;` value.</summary>
  public Task<ValidationResult> GetValidationResultAsync(object value, ValidationContext validationContext, CancellationToken cancellationToken = default);

  /// <summary>Call `IsValid(value)` to obtain a `bool` value.</summary>
  public bool IsValid(object value);
}
