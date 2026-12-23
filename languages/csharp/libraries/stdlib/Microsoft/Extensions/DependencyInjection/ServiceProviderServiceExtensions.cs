using Microsoft.Extensions.DependencyInjection;

/// <summary>Extension methods for getting services from an `System.IServiceProvider`.</summary>
public class ServiceProviderServiceExtensions {

  /// <summary>Creates a new `Microsoft.Extensions.DependencyInjection.AsyncServiceScope` that can be used to resolve scoped services.</summary>
  /// <param name="serviceScopeFactory">The `Microsoft.Extensions.DependencyInjection.IServiceScopeFactory` to create the scope from.</param>
  /// <returns>An `Microsoft.Extensions.DependencyInjection.AsyncServiceScope` that can be used to resolve scoped services.</returns>
  public static AsyncServiceScope CreateAsyncScope(IServiceScopeFactory serviceScopeFactory);

  /// <summary>Creates a new `Microsoft.Extensions.DependencyInjection.AsyncServiceScope` that can be used to resolve scoped services.</summary>
  /// <param name="provider">The `System.IServiceProvider` to create the scope from.</param>
  /// <returns>An `Microsoft.Extensions.DependencyInjection.AsyncServiceScope` that can be used to resolve scoped services.</returns>
  public static AsyncServiceScope CreateAsyncScope(IServiceProvider provider);

  /// <summary>Creates a new `Microsoft.Extensions.DependencyInjection.IServiceScope` that can be used to resolve scoped services.</summary>
  /// <param name="provider">The `System.IServiceProvider` to create the scope from.</param>
  /// <returns>A `Microsoft.Extensions.DependencyInjection.IServiceScope` that can be used to resolve scoped services.</returns>
  public static IServiceScope CreateScope(IServiceProvider provider);

  /// <summary>Get service of type `serviceType` from the `System.IServiceProvider`.</summary>
  /// <param name="provider">The `System.IServiceProvider` to retrieve the service object from.</param>
  /// <param name="serviceType">An object that specifies the type of service object to get.</param>
  /// <returns>A service object of type `serviceType`.</returns>
  /// <exception cref="T:System.InvalidOperationException">There is no service of type `serviceType`.</exception>
  public static object GetRequiredService(IServiceProvider provider, Type serviceType);

  /// <summary>Get service of type `T` from the `System.IServiceProvider`.</summary>
  /// <param name="provider">The `System.IServiceProvider` to retrieve the service object from.</param>
  /// <returns>A service object of type `T`.</returns>
  /// <exception cref="T:System.InvalidOperationException">There is no service of type `T`.</exception>
  public static T GetRequiredService<T>(IServiceProvider provider);

  /// <summary>Get an enumeration of services of type `serviceType` from the `System.IServiceProvider`.</summary>
  /// <param name="provider">The `System.IServiceProvider` to retrieve the services from.</param>
  /// <param name="serviceType">An object that specifies the type of service object to get.</param>
  /// <returns>An enumeration of services of type `serviceType`.</returns>
  public static IEnumerable<object> GetServices(IServiceProvider provider, Type serviceType);

  /// <summary>Get an enumeration of services of type `T` from the `System.IServiceProvider`.</summary>
  /// <param name="provider">The `System.IServiceProvider` to retrieve the services from.</param>
  /// <returns>An enumeration of services of type `T`.</returns>
  public static IEnumerable<T> GetServices<T>(IServiceProvider provider);

  /// <summary>Get service of type `T` from the `System.IServiceProvider`.</summary>
  /// <param name="provider">The `System.IServiceProvider` to retrieve the service object from.</param>
  /// <returns>A service object of type `T` or null if there is no such service.</returns>
  public static T GetService<T>(IServiceProvider provider);
}
