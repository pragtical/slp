using Microsoft.Extensions.DependencyInjection;

/// <summary>Extension methods for getting services from an `System.IServiceProvider`.</summary>
public class ServiceProviderKeyedServiceExtensions {

  /// <summary>Get an enumeration of services of type `serviceType` from the `System.IServiceProvider`.</summary>
  /// <param name="provider">The `System.IServiceProvider` to retrieve the services from.</param>
  /// <param name="serviceType">An object that specifies the type of service object to get.</param>
  /// <param name="serviceKey">An object that specifies the key of service object to get.</param>
  /// <returns>An enumeration of services of type `serviceType`.</returns>
  public static IEnumerable<object> GetKeyedServices(IServiceProvider provider, Type serviceType, object serviceKey);

  /// <summary>Get an enumeration of services of type `T` from the `System.IServiceProvider`.</summary>
  /// <param name="provider">The `System.IServiceProvider` to retrieve the services from.</param>
  /// <param name="serviceKey">An object that specifies the key of service object to get.</param>
  /// <returns>An enumeration of services of type `T`.</returns>
  public static IEnumerable<T> GetKeyedServices<T>(IServiceProvider provider, object serviceKey);

  /// <summary>Get service of type `T` from the `System.IServiceProvider`.</summary>
  /// <param name="provider">The `System.IServiceProvider` to retrieve the service object from.</param>
  /// <param name="serviceKey">An object that specifies the key of service object to get.</param>
  /// <returns>A service object of type `T` or null if there is no such service.</returns>
  public static T GetKeyedService<T>(IServiceProvider provider, object serviceKey);

  /// <summary>Get service of type `serviceType` from the `System.IServiceProvider`.</summary>
  /// <param name="provider">The `System.IServiceProvider` to retrieve the service object from.</param>
  /// <param name="serviceType">An object that specifies the type of service object to get.</param>
  /// <param name="serviceKey">An object that specifies the key of service object to get.</param>
  /// <returns>A service object of type `serviceType` or null if there is no such service.</returns>
  public static object GetKeyedService(IServiceProvider provider, Type serviceType, object serviceKey);

  /// <summary>Get service of type `serviceType` from the `System.IServiceProvider`.</summary>
  /// <param name="provider">The `System.IServiceProvider` to retrieve the service object from.</param>
  /// <param name="serviceType">An object that specifies the type of service object to get.</param>
  /// <param name="serviceKey">An object that specifies the key of service object to get.</param>
  /// <returns>A service object of type `serviceType`.</returns>
  /// <exception cref="T:System.InvalidOperationException">There is no service of type `serviceType`.</exception>
  public static object GetRequiredKeyedService(IServiceProvider provider, Type serviceType, object serviceKey);

  /// <summary>Get service of type `T` from the `System.IServiceProvider`.</summary>
  /// <param name="provider">The `System.IServiceProvider` to retrieve the service object from.</param>
  /// <param name="serviceKey">An object that specifies the key of service object to get.</param>
  /// <returns>A service object of type `T`.</returns>
  /// <exception cref="T:System.InvalidOperationException">There is no service of type `T`.</exception>
  public static T GetRequiredKeyedService<T>(IServiceProvider provider, object serviceKey);
}
