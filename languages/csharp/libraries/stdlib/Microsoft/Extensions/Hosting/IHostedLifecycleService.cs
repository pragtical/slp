using Microsoft.Extensions.Hosting;

/// <summary>Defines methods that are run before or after `Microsoft.Extensions.Hosting.IHostedService.StartAsync(System.Threading.CancellationToken)` and `Microsoft.Extensions.Hosting.IHostedService.StopAsync(System.Threading.CancellationToken)`.</summary>
public interface IHostedLifecycleService {

  /// <summary>Triggered after `Microsoft.Extensions.Hosting.IHostedService.StartAsync(System.Threading.CancellationToken)`.</summary>
  /// <param name="cancellationToken">Indicates that the start process has been aborted.</param>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task StartedAsync(CancellationToken cancellationToken);

  /// <summary>Triggered before `Microsoft.Extensions.Hosting.IHostedService.StartAsync(System.Threading.CancellationToken)`.</summary>
  /// <param name="cancellationToken">Indicates that the start process has been aborted.</param>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task StartingAsync(CancellationToken cancellationToken);

  /// <summary>Triggered after `Microsoft.Extensions.Hosting.IHostedService.StopAsync(System.Threading.CancellationToken)`.</summary>
  /// <param name="cancellationToken">Indicates that the stop process has been aborted.</param>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task StoppedAsync(CancellationToken cancellationToken);

  /// <summary>Triggered before `Microsoft.Extensions.Hosting.IHostedService.StopAsync(System.Threading.CancellationToken)`.</summary>
  /// <param name="cancellationToken">Indicates that the start process has been aborted.</param>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task StoppingAsync(CancellationToken cancellationToken);
}
