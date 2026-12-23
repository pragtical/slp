using System.ComponentModel.DataAnnotations;

/// <summary>Use `IAsyncValidatableObject` from `System.ComponentModel.DataAnnotations.IAsyncValidatableObject`.</summary>
public interface IAsyncValidatableObject {

  /// <summary>Call `ValidateAsync(validationContext, cancellationToken)` to obtain a `IAsyncEnumerable&lt;ValidationResult&gt;` value.</summary>
  public IAsyncEnumerable<ValidationResult> ValidateAsync(ValidationContext validationContext, CancellationToken cancellationToken = default);
}
