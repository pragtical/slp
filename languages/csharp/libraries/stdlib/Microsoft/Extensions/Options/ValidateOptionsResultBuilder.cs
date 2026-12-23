using Microsoft.Extensions.Options;

/// <summary>Builds `Microsoft.Extensions.Options.ValidateOptionsResult` with support for multiple error messages.</summary>
public class ValidateOptionsResultBuilder {

  /// <summary>Creates new instance of the `Microsoft.Extensions.Options.ValidateOptionsResultBuilder` class.</summary>
  public ValidateOptionsResultBuilder();

  /// <summary>Adds a new validation error to the builder.</summary>
  /// <param name="error">The content of the error message.</param>
  /// <param name="propertyName">The property in the option object which contains an error.</param>
  public void AddError(string error, string propertyName = default);

  /// <summary>Adds any validation errors carried by the `Microsoft.Extensions.Options.ValidateOptionsResult` instance to this instance.</summary>
  /// <param name="result">The instance to consume the errors from.</param>
  public void AddResult(ValidateOptionsResult result);

  /// <summary>Adds any validation error carried by the `System.ComponentModel.DataAnnotations.ValidationResult` instance to this instance.</summary>
  /// <param name="result">The instance to append the error from.</param>
  public void AddResult(ValidationResult result);

  /// <summary>Adds any validation error carried by the enumeration of `System.ComponentModel.DataAnnotations.ValidationResult` instances to this instance.</summary>
  /// <param name="results">The enumeration to consume the errors from.</param>
  public void AddResults(IEnumerable<ValidationResult> results);

  /// <summary>Builds `Microsoft.Extensions.Options.ValidateOptionsResult` based on provided data.</summary>
  /// <returns>A new instance of `Microsoft.Extensions.Options.ValidateOptionsResult`.</returns>
  public ValidateOptionsResult Build();

  /// <summary>Reset the builder to the empty state.</summary>
  public void Clear();
}
