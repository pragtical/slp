using Microsoft.Extensions.DependencyInjection;

/// <summary>Retrieves services using a key and a type.</summary>
public interface IKeyedServiceProvider {

  /// <summary>Gets the service object of the specified type.</summary>
  /// <param name="serviceType">An object that specifies the type of service object to get.</param>
  /// <param name="serviceKey">An object that specifies the key of service object to get.</param>
  /// <returns>A service object of type `serviceType`. -or- `null` if there is no service object of type `serviceType`.</returns>
  public object GetKeyedService(Type serviceType, object serviceKey);

  /// <summary>Gets service of type `serviceType` from the `System.IServiceProvider` implementing this interface.</summary>
  /// <param name="serviceType">An object that specifies the type of service object to get.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <returns>A service object of type `serviceType`. Throws an exception if the `System.IServiceProvider` cannot create the object.</returns>
  public object GetRequiredKeyedService(Type serviceType, object serviceKey);
}
