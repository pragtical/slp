using Microsoft.Extensions.DependencyInjection;

/// <summary>Provides an `System.IServiceProvider` that contains no application services.</summary>
public class EmptyServiceProvider {

  /// <summary>Gets the shared `Microsoft.Extensions.DependencyInjection.EmptyServiceProvider` instance.</summary>
  public static EmptyServiceProvider Instance { get; }
}
