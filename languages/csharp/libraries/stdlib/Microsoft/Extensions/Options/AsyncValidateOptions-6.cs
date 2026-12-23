using Microsoft.Extensions.Options;

/// <summary>Implementation of `Microsoft.Extensions.Options.IAsyncValidateOptions`.</summary>
public class AsyncValidateOptions<TOptions,TDep1,TDep2,TDep3,TDep4,TDep5> {

  /// <summary>Gets the first dependency.</summary>
  public TDep1 Dependency1 { get; }

  /// <summary>Gets the second dependency.</summary>
  public TDep2 Dependency2 { get; }

  /// <summary>Gets the third dependency.</summary>
  public TDep3 Dependency3 { get; }

  /// <summary>Gets the fourth dependency.</summary>
  public TDep4 Dependency4 { get; }

  /// <summary>Gets the fifth dependency.</summary>
  public TDep5 Dependency5 { get; }

  /// <summary>Gets the error to return when validation fails.</summary>
  public string FailureMessage { get; }

  /// <summary>Gets the options name.</summary>
  public string Name { get; }

  /// <summary>Gets the asynchronous validation function.</summary>
  public Func<TOptions,TDep1,TDep2,TDep3,TDep4,TDep5,CancellationToken,Task<bool>> Validation { get; }

  /// <summary>Initializes a new instance of `Microsoft.Extensions.Options.AsyncValidateOptions`.</summary>
  /// <param name="name">Options name.</param>
  /// <param name="dependency1">The first dependency.</param>
  /// <param name="dependency2">The second dependency.</param>
  /// <param name="dependency3">The third dependency.</param>
  /// <param name="dependency4">The fourth dependency.</param>
  /// <param name="dependency5">The fifth dependency.</param>
  /// <param name="validation">Asynchronous validation function.</param>
  /// <param name="failureMessage">Validation failure message.</param>
  public AsyncValidateOptions(string name, TDep1 dependency1, TDep2 dependency2, TDep3 dependency3, TDep4 dependency4, TDep5 dependency5, Func<TOptions,TDep1,TDep2,TDep3,TDep4,TDep5,CancellationToken,Task<bool>> validation, string failureMessage);

  /// <summary>Attempts to validate a specific named options instance synchronously.</summary>
  /// <param name="name">The name of the options instance being validated.</param>
  /// <param name="options">The options instance.</param>
  /// <returns>`Microsoft.Extensions.Options.ValidateOptionsResult.Skip` when the configured name does not match; otherwise, a failed result indicating that synchronous validation is unsupported.</returns>
  public ValidateOptionsResult Validate(string name, TOptions options);

  /// <summary>Call `ValidateAsync(name, options, cancellationToken)` to obtain a `Task&lt;ValidateOptionsResult&gt;` value.</summary>
  public Task<ValidateOptionsResult> ValidateAsync(string name, TOptions options, CancellationToken cancellationToken = default);
}
