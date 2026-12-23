using Microsoft.Extensions.Options;

/// <summary>Implementation of `Microsoft.Extensions.Options.IAsyncValidateOptions`.</summary>
public class AsyncValidateOptions<TOptions> {

  /// <summary>Gets the error to return when validation fails.</summary>
  public string FailureMessage { get; }

  /// <summary>Gets the options name.</summary>
  public string Name { get; }

  /// <summary>Gets the asynchronous validation function.</summary>
  public Func<TOptions,CancellationToken,Task<bool>> Validation { get; }

  /// <summary>Initializes a new instance of `Microsoft.Extensions.Options.AsyncValidateOptions`.</summary>
  /// <param name="name">Options name.</param>
  /// <param name="validation">Asynchronous validation function.</param>
  /// <param name="failureMessage">Validation failure message.</param>
  public AsyncValidateOptions(string name, Func<TOptions,CancellationToken,Task<bool>> validation, string failureMessage);

  /// <summary>Attempts to validate a specific named options instance synchronously.</summary>
  /// <param name="name">The name of the options instance being validated.</param>
  /// <param name="options">The options instance.</param>
  /// <returns>`Microsoft.Extensions.Options.ValidateOptionsResult.Skip` when the configured name does not match; otherwise, a failed result indicating that synchronous validation is unsupported.</returns>
  public ValidateOptionsResult Validate(string name, TOptions options);

  /// <summary>Asynchronously validates a specific named options instance (or all when `name` is null).</summary>
  /// <param name="name">The name of the options instance being validated.</param>
  /// <param name="options">The options instance.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <returns>The `Microsoft.Extensions.Options.ValidateOptionsResult` result.</returns>
  public Task<ValidateOptionsResult> ValidateAsync(string name, TOptions options, CancellationToken cancellationToken = default);
}
