using Microsoft.Extensions.Options;

/// <summary>Provides asynchronous options validation during host startup.</summary>
public interface IAsyncStartupValidator {

  /// <summary>Validates options asynchronously during host startup.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <returns>A task that represents the asynchronous validation operation.</returns>
  /// <exception cref="T:Microsoft.Extensions.Options.OptionsValidationException">A single validator returns a failed `Microsoft.Extensions.Options.ValidateOptionsResult` when validating.</exception>
  /// <exception cref="T:System.AggregateException">Multiple failures occur during startup validation.</exception>
  /// <exception cref="T:System.InvalidOperationException">The registered options services do not support asynchronous startup validation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The operation was canceled through `cancellationToken`.</exception>
  public Task ValidateAsync(CancellationToken cancellationToken = default);
}
