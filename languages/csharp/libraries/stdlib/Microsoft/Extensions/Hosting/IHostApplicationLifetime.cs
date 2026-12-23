using Microsoft.Extensions.Hosting;

/// <summary>Allows consumers to be notified of application lifetime events. This interface is not intended to be user-replaceable.</summary>
public interface IHostApplicationLifetime {

  /// <summary>Gets a cancellation token that is triggered when the application host has fully started and is about to wait for a graceful shutdown.</summary>
  public CancellationToken ApplicationStarted { get; }

  /// <summary>Gets a cancellation token that is triggered when the application host has completed a graceful shutdown. All requests should be complete at this point. The application will not exit until all callbacks registered on this token have completed.</summary>
  public CancellationToken ApplicationStopped { get; }

  /// <summary>Gets a cancellation token that is triggered when the application host is starting a graceful shutdown. Requests might still be in flight. Shutdown will block until all callbacks registered on this token have completed.</summary>
  public CancellationToken ApplicationStopping { get; }

  /// <summary>Requests termination of the current application.</summary>
  public void StopApplication();
}
