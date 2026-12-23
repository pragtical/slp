using Microsoft.Extensions.Options;

/// <summary>Implementation of `Microsoft.Extensions.Options.IValidateOptions`</summary>
public class ValidateOptions<TOptions> {

  /// <summary>Gets the error to return when validation fails.</summary>
  public string FailureMessage { get; }

  /// <summary>Gets the options name.</summary>
  public string Name { get; }

  /// <summary>Gets the validation function.</summary>
  public Func<TOptions,bool> Validation { get; }

  /// <summary>Initializes a new instance of `Microsoft.Extensions.Options.ValidateOptions`.</summary>
  /// <param name="name">Options name.</param>
  /// <param name="validation">Validation function.</param>
  /// <param name="failureMessage">Validation failure message.</param>
  public ValidateOptions(string name, Func<TOptions,bool> validation, string failureMessage);

  /// <summary>Validates a specific named options instance (or all when `name` is null).</summary>
  /// <param name="name">The name of the options instance being validated.</param>
  /// <param name="options">The options instance.</param>
  /// <returns>The `Microsoft.Extensions.Options.ValidateOptionsResult` result.</returns>
  public ValidateOptionsResult Validate(string name, TOptions options);
}
