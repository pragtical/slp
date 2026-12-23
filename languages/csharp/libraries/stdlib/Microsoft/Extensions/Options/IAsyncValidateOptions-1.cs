using Microsoft.Extensions.Options;

/// <summary>Asynchronously validates options.</summary>
public interface IAsyncValidateOptions<TOptions> {

  /// <summary>Asynchronously validates a specified named options instance (or all if `name` is `null`).</summary>
  /// <param name="name">The name of the options instance being validated.</param>
  /// <param name="options">The options instance.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <returns>The `Microsoft.Extensions.Options.ValidateOptionsResult` result.</returns>
  public Task<ValidateOptionsResult> ValidateAsync(string name, TOptions options, CancellationToken cancellationToken = default);
}
