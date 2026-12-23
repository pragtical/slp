using Microsoft.Extensions.Options;

/// <summary>Represents the result of an options validation.</summary>
public class ValidateOptionsResult {

  /// <summary>The result when validation was skipped due to name not matching.</summary>
  public static ValidateOptionsResult Skip;

  /// <summary>The result when validation was successful.</summary>
  public static ValidateOptionsResult Success;

  /// <summary>Gets a value that indicates whether validation failed.</summary>
  public bool Failed { get; }

  /// <summary>Gets the description of why validation failed.</summary>
  public string FailureMessage { get; }

  /// <summary>Gets the full list of failures (can be multiple).</summary>
  public IEnumerable<string> Failures { get; }

  /// <summary>Gets a value that indicates whether validation was run.</summary>
  public bool Skipped { get; }

  /// <summary>Gets a value that indicates whether validation was successful.</summary>
  public bool Succeeded { get; }

  /// <summary>Call `new ValidateOptionsResult()`.</summary>
  public ValidateOptionsResult();

  /// <summary>Returns a failure result.</summary>
  /// <param name="failures">The reasons for the failure.</param>
  /// <returns>The failure result.</returns>
  public static ValidateOptionsResult Fail(IEnumerable<string> failures);

  /// <summary>Returns a failure result.</summary>
  /// <param name="failureMessage">The reason for the failure.</param>
  /// <returns>The failure result.</returns>
  public static ValidateOptionsResult Fail(string failureMessage);
}
