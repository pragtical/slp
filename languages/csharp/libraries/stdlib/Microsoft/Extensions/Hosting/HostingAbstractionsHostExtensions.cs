using Microsoft.Extensions.Hosting;

/// <summary>Provides extension methods for the `Microsoft.Extensions.Hosting.IHost` from the hosting abstractions package.</summary>
public class HostingAbstractionsHostExtensions {

  /// <summary>Runs an application and blocks the calling thread until host shutdown is triggered and all `Microsoft.Extensions.Hosting.IHostedService` instances are stopped.</summary>
  /// <param name="host">The `Microsoft.Extensions.Hosting.IHost` to run.</param>
  public static void Run(IHost host);

  /// <summary>Runs an application and returns a `System.Threading.Tasks.Task` that only completes when the token is triggered or shutdown is triggered. The `host` instance is disposed of after running.</summary>
  /// <param name="host">The `Microsoft.Extensions.Hosting.IHost` to run.</param>
  /// <param name="token">The token to trigger shutdown.</param>
  /// <returns>The `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public static Task RunAsync(IHost host, CancellationToken token = default);

  /// <summary>Starts the host synchronously.</summary>
  /// <param name="host">The `Microsoft.Extensions.Hosting.IHost` to start.</param>
  public static void Start(IHost host);

  /// <summary>Attempts to gracefully stop the host with the given timeout.</summary>
  /// <param name="host">The `Microsoft.Extensions.Hosting.IHost` to stop.</param>
  /// <param name="timeout">The timeout for stopping gracefully. Once expired the server may terminate any remaining active connections.</param>
  /// <returns>The `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public static Task StopAsync(IHost host, TimeSpan timeout);

  /// <summary>Blocks the calling thread until shutdown is triggered via Ctrl+C or SIGTERM.</summary>
  /// <param name="host">The running `Microsoft.Extensions.Hosting.IHost`.</param>
  public static void WaitForShutdown(IHost host);

  /// <summary>Returns a Task that completes when shutdown is triggered via the given token.</summary>
  /// <param name="host">The running `Microsoft.Extensions.Hosting.IHost`.</param>
  /// <param name="token">The token to trigger shutdown.</param>
  /// <returns>The `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public static Task WaitForShutdownAsync(IHost host, CancellationToken token = default);
}
