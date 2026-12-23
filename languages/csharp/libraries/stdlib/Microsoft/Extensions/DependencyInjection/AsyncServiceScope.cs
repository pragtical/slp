using Microsoft.Extensions.DependencyInjection;

/// <summary>An `Microsoft.Extensions.DependencyInjection.IServiceScope` implementation that implements `System.IAsyncDisposable`.</summary>
public struct AsyncServiceScope {

  /// <summary>Access the `IServiceProvider` property `AsyncServiceScope.ServiceProvider`.</summary>
  public IServiceProvider ServiceProvider { get; }

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.DependencyInjection.AsyncServiceScope` struct. Wraps an instance of `Microsoft.Extensions.DependencyInjection.IServiceScope`.</summary>
  /// <param name="serviceScope">The `Microsoft.Extensions.DependencyInjection.IServiceScope` instance to wrap.</param>
  public AsyncServiceScope(IServiceScope serviceScope);

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();

  /// <summary>Call `DisposeAsync()` to obtain a `ValueTask` value.</summary>
  public ValueTask DisposeAsync();
}
