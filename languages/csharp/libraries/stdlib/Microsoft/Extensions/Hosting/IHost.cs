using Microsoft.Extensions.Hosting;

/// <summary>A program abstraction.</summary>
public interface IHost {

  /// <summary>Gets the services configured for the program (for example, using `Microsoft.Extensions.Hosting.IHostBuilder.ConfigureServices(System.Action{Microsoft.Extensions.Hosting.HostBuilderContext,Microsoft.Extensions.DependencyInjection.IServiceCollection})`).</summary>
  public IServiceProvider Services { get; }

  /// <summary>Starts the `Microsoft.Extensions.Hosting.IHostedService` objects configured for the program. The application will run until interrupted or until `Microsoft.Extensions.Hosting.IHostApplicationLifetime.StopApplication` is called.</summary>
  /// <param name="cancellationToken">Used to abort program start.</param>
  /// <returns>A `System.Threading.Tasks.Task` that will be completed when the `Microsoft.Extensions.Hosting.IHost` starts.</returns>
  public Task StartAsync(CancellationToken cancellationToken = default);

  /// <summary>Attempts to gracefully stop the program.</summary>
  /// <param name="cancellationToken">Used to indicate when stop should no longer be graceful.</param>
  /// <returns>A `System.Threading.Tasks.Task` that will be completed when the `Microsoft.Extensions.Hosting.IHost` stops.</returns>
  public Task StopAsync(CancellationToken cancellationToken = default);
}
