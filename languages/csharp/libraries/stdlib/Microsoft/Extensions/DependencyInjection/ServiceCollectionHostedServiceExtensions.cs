using Microsoft.Extensions.DependencyInjection;

/// <summary>Extension methods for adding hosted services to an `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
public class ServiceCollectionHostedServiceExtensions {

  /// <summary>Add an `Microsoft.Extensions.Hosting.IHostedService` registration for the given type.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to register with.</param>
  /// <returns>The original `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</returns>
  public static IServiceCollection AddHostedService<THostedService>(IServiceCollection services);

  /// <summary>Add an `Microsoft.Extensions.Hosting.IHostedService` registration for the given type.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to register with.</param>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <returns>The original `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</returns>
  public static IServiceCollection AddHostedService<THostedService>(IServiceCollection services, Func<IServiceProvider,THostedService> implementationFactory);
}
