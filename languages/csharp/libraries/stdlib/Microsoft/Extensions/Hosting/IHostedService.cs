using Microsoft.Extensions.Hosting;

/// <summary>Defines methods for objects that are managed by the host.</summary>
public interface IHostedService {

  /// <summary>Triggered when the application host is ready to start the service.</summary>
  /// <param name="cancellationToken">Indicates that the start process has been aborted.</param>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous Start operation.</returns>
  public Task StartAsync(CancellationToken cancellationToken);

  /// <summary>Triggered when the application host is performing a graceful shutdown.</summary>
  /// <param name="cancellationToken">Indicates that the shutdown process should no longer be graceful.</param>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous Stop operation.</returns>
  public Task StopAsync(CancellationToken cancellationToken);
}
