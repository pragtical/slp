using Microsoft.Extensions.DependencyInjection;

/// <summary>Provides methods to determine if the specified type with the specified service key is available from the `System.IServiceProvider`.</summary>
public interface IServiceProviderIsKeyedService {

  /// <summary>Determines if the specified service type with the specified service key is available from the `System.IServiceProvider`.</summary>
  /// <param name="serviceType">An object that specifies the type of service object to test.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <returns>true if the specified service is a available, false if it is not.</returns>
  public bool IsKeyedService(Type serviceType, object serviceKey);
}
