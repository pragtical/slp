using Microsoft.Extensions.Hosting;

/// <summary>Provides extension methods for the `Microsoft.Extensions.Hosting.IHostBuilder` from the hosting abstractions package.</summary>
public class HostingAbstractionsHostBuilderExtensions {

  /// <summary>Builds and starts the host.</summary>
  /// <param name="hostBuilder">The `Microsoft.Extensions.Hosting.IHostBuilder` to start.</param>
  /// <returns>The started `Microsoft.Extensions.Hosting.IHost`.</returns>
  public static IHost Start(IHostBuilder hostBuilder);

  /// <summary>Builds and starts the host.</summary>
  /// <param name="hostBuilder">The `Microsoft.Extensions.Hosting.IHostBuilder` to start.</param>
  /// <param name="cancellationToken">A `System.Threading.CancellationToken` that can be used to cancel the start.</param>
  /// <returns>The started `Microsoft.Extensions.Hosting.IHost`.</returns>
  public static Task<IHost> StartAsync(IHostBuilder hostBuilder, CancellationToken cancellationToken = default);
}
