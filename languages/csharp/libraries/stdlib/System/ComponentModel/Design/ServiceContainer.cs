using System.ComponentModel.Design;

/// <summary>Provides a simple implementation of the `System.ComponentModel.Design.IServiceContainer` interface. This class cannot be inherited.</summary>
public class ServiceContainer {

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.ServiceContainer` class.</summary>
  public ServiceContainer();

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.ServiceContainer` class using the specified parent service provider.</summary>
  /// <param name="parentProvider">A parent service provider.</param>
  public ServiceContainer(IServiceProvider parentProvider);

  /// <summary>Adds the specified service to the service container.</summary>
  /// <param name="serviceType">The type of service to add.</param>
  /// <param name="callback">A callback object that can create the service. This allows a service to be declared as available, but delays creation of the object until the service is requested.</param>
  /// <exception cref="T:System.ArgumentNullException">`serviceType` or `callback` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">A service of type `serviceType` already exists in the container.</exception>
  public void AddService(Type serviceType, ServiceCreatorCallback callback);

  /// <summary>Adds the specified service to the service container.</summary>
  /// <param name="serviceType">The type of service to add.</param>
  /// <param name="callback">A callback object that can create the service. This allows a service to be declared as available, but delays creation of the object until the service is requested.</param>
  /// <param name="promote">`true` if this service should be added to any parent service containers; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`serviceType` or `callback` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">A service of type `serviceType` already exists in the container.</exception>
  public void AddService(Type serviceType, ServiceCreatorCallback callback, bool promote);

  /// <summary>Adds the specified service to the service container.</summary>
  /// <param name="serviceType">The type of service to add.</param>
  /// <param name="serviceInstance">An instance of the service to add. This object must implement or inherit from the type indicated by the `serviceType` parameter.</param>
  /// <exception cref="T:System.ArgumentNullException">`serviceType` or `serviceInstance` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">A service of type `serviceType` already exists in the container.</exception>
  public void AddService(Type serviceType, object serviceInstance);

  /// <summary>Adds the specified service to the service container.</summary>
  /// <param name="serviceType">The type of service to add.</param>
  /// <param name="serviceInstance">An instance of the service type to add. This object must implement or inherit from the type indicated by the `serviceType` parameter.</param>
  /// <param name="promote">`true` if this service should be added to any parent service containers; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`serviceType` or `serviceInstance` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">A service of type `serviceType` already exists in the container.</exception>
  public void AddService(Type serviceType, object serviceInstance, bool promote);

  /// <summary>Disposes this service container.</summary>
  public void Dispose();

  /// <summary>Gets the requested service.</summary>
  /// <param name="serviceType">The type of service to retrieve.</param>
  /// <returns>An instance of the service if it could be found, or `null` if it could not be found.</returns>
  public object GetService(Type serviceType);

  /// <summary>Removes the specified service type from the service container.</summary>
  /// <param name="serviceType">The type of service to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`serviceType` is `null`.</exception>
  public void RemoveService(Type serviceType);

  /// <summary>Removes the specified service type from the service container.</summary>
  /// <param name="serviceType">The type of service to remove.</param>
  /// <param name="promote">`true` if this service should be removed from any parent service containers; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`serviceType` is `null`.</exception>
  public void RemoveService(Type serviceType, bool promote);
}
