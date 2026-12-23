using System.ComponentModel.DataAnnotations;

/// <summary>Provides a way for an object to be validated.</summary>
public interface IValidatableObject {

  /// <summary>Determines whether the specified object is valid.</summary>
  /// <param name="validationContext">The validation context.</param>
  /// <returns>A collection that holds failed-validation information.</returns>
  public IEnumerable<ValidationResult> Validate(ValidationContext validationContext);
}
