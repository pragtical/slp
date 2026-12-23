using Microsoft.Extensions.DependencyInjection;

/// <summary>Creates instances of `Microsoft.Extensions.DependencyInjection.IServiceScope`, which is used to create services within a scope.</summary>
public interface IServiceScopeFactory {

  /// <summary>Create an `Microsoft.Extensions.DependencyInjection.IServiceScope` that contains an `System.IServiceProvider` used to resolve dependencies from a newly created scope.</summary>
  /// <returns>An `Microsoft.Extensions.DependencyInjection.IServiceScope` controlling the lifetime of the scope. Once this is disposed, any scoped services and any transient services that have been resolved from the `Microsoft.Extensions.DependencyInjection.IServiceScope.ServiceProvider` will also be disposed.</returns>
  public IServiceScope CreateScope();
}
