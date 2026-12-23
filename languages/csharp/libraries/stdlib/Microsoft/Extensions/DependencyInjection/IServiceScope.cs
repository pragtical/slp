using Microsoft.Extensions.DependencyInjection;

/// <summary>Defines a disposable service scope.</summary>
public interface IServiceScope {

  /// <summary>Gets the `System.IServiceProvider` used to resolve dependencies from the scope.</summary>
  public IServiceProvider ServiceProvider { get; }
}
