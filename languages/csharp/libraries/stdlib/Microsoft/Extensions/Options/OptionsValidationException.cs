using Microsoft.Extensions.Options;

/// <summary>Represents the exception that's thrown when options validation fails.</summary>
public class OptionsValidationException : Exception {

  /// <summary>Gets the validation failures.</summary>
  public IEnumerable<string> Failures { get; }

  /// <summary>Gets a semicolon-separated list of the `Microsoft.Extensions.Options.OptionsValidationException.Failures`.</summary>
  public string Message { get; }

  /// <summary>Gets the name of the options instance that failed.</summary>
  public string OptionsName { get; }

  /// <summary>Gets the type of the options that failed.</summary>
  public Type OptionsType { get; }

  /// <summary>Creates a new instance of `Microsoft.Extensions.Options.OptionsValidationException`.</summary>
  /// <param name="optionsName">The name of the options instance that failed.</param>
  /// <param name="optionsType">The options type that failed.</param>
  /// <param name="failureMessages">The validation failure messages.</param>
  public OptionsValidationException(string optionsName, Type optionsType, IEnumerable<string> failureMessages);
}
