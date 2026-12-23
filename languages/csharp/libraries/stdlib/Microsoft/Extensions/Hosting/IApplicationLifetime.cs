using Microsoft.Extensions.Hosting;

/// <summary>Allows consumers to perform cleanup during a graceful shutdown. This type is obsolete and will be removed in a future version. The recommended alternative is Microsoft.Extensions.Hosting.IHostApplicationLifetime.</summary>
public interface IApplicationLifetime {

  /// <summary>Access the `CancellationToken` property `IApplicationLifetime.ApplicationStarted`.</summary>
  public CancellationToken ApplicationStarted { get; }

  /// <summary>Access the `CancellationToken` property `IApplicationLifetime.ApplicationStopped`.</summary>
  public CancellationToken ApplicationStopped { get; }

  /// <summary>Access the `CancellationToken` property `IApplicationLifetime.ApplicationStopping`.</summary>
  public CancellationToken ApplicationStopping { get; }

  /// <summary>Call `StopApplication()`.</summary>
  public void StopApplication();
}
