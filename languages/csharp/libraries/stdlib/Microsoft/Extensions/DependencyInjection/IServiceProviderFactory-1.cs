using Microsoft.Extensions.DependencyInjection;

/// <summary>Provides an extension point for creating a container specific builder and an `System.IServiceProvider`.</summary>
public interface IServiceProviderFactory<TContainerBuilder> {

  /// <summary>Creates a container builder from an `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The collection of services.</param>
  /// <returns>A container builder that can be used to create an `System.IServiceProvider`.</returns>
  public TContainerBuilder CreateBuilder(IServiceCollection services);

  /// <summary>Creates an `System.IServiceProvider` from the container builder.</summary>
  /// <param name="containerBuilder">The container builder.</param>
  /// <returns>An `System.IServiceProvider` instance.</returns>
  public IServiceProvider CreateServiceProvider(TContainerBuilder containerBuilder);
}
