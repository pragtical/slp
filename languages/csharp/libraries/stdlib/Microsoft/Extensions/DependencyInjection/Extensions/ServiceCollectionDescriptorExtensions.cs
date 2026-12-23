using Microsoft.Extensions.DependencyInjection.Extensions;

/// <summary>Extension methods for adding and removing services to an `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
public class ServiceCollectionDescriptorExtensions {

  /// <summary>Adds the specified `descriptor` to the `collection`.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="descriptor">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` to add.</param>
  /// <returns>A reference to the current instance of `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</returns>
  public static IServiceCollection Add(IServiceCollection collection, ServiceDescriptor descriptor);

  /// <summary>Adds a sequence of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` to the `collection`.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="descriptors">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`s to add.</param>
  /// <returns>A reference to the current instance of `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</returns>
  public static IServiceCollection Add(IServiceCollection collection, IEnumerable<ServiceDescriptor> descriptors);

  /// <summary>Removes all services of type `serviceType` in `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="serviceType">The service type to remove.</param>
  /// <returns>The `Microsoft.Extensions.DependencyInjection.IServiceCollection` for chaining.</returns>
  public static IServiceCollection RemoveAll(IServiceCollection collection, Type serviceType);

  /// <summary>Removes all services of type `T` in `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <returns>The `Microsoft.Extensions.DependencyInjection.IServiceCollection` for chaining.</returns>
  public static IServiceCollection RemoveAll<T>(IServiceCollection collection);

  /// <summary>Removes the first service in `Microsoft.Extensions.DependencyInjection.IServiceCollection` with the same service type as `descriptor` and adds `descriptor` to the collection.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="descriptor">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` to replace with.</param>
  /// <returns>The `Microsoft.Extensions.DependencyInjection.IServiceCollection` for chaining.</returns>
  public static IServiceCollection Replace(IServiceCollection collection, ServiceDescriptor descriptor);

  /// <summary>Adds the specified `descriptor` to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="descriptor">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` to add.</param>
  public static void TryAdd(IServiceCollection collection, ServiceDescriptor descriptor);

  /// <summary>Adds the specified `descriptors` to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="descriptors">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`s to add.</param>
  public static void TryAdd(IServiceCollection collection, IEnumerable<ServiceDescriptor> descriptors);

  /// <summary>Adds a `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` if an existing descriptor with the same `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceType` and an implementation that does not already exist in `services`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="descriptor">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</param>
  public static void TryAddEnumerable(IServiceCollection services, ServiceDescriptor descriptor);

  /// <summary>Adds the specified `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`s if an existing descriptor with the same `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceType` and an implementation that does not already exist in `services`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="descriptors">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`s.</param>
  public static void TryAddEnumerable(IServiceCollection services, IEnumerable<ServiceDescriptor> descriptors);

  /// <summary>Adds the specified `service` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` service to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="service">The type of the service to register.</param>
  public static void TryAddScoped(IServiceCollection collection, Type service);

  /// <summary>Adds the specified `service` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` service using the factory specified in `implementationFactory` to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="service">The type of the service to register.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  public static void TryAddScoped(IServiceCollection collection, Type service, Func<IServiceProvider,object> implementationFactory);

  /// <summary>Adds the specified `service` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` service with the `implementationType` implementation to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="service">The type of the service to register.</param>
  /// <param name="implementationType">The implementation type of the service.</param>
  public static void TryAddScoped(IServiceCollection collection, Type service, Type implementationType);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` service to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  public static void TryAddScoped<TService>(IServiceCollection collection);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` service using the factory specified in `implementationFactory` to the `services` if the service type hasn't already been registered.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  public static void TryAddScoped<TService>(IServiceCollection services, Func<IServiceProvider,TService> implementationFactory);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` service implementation type specified in `TImplementation` to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  public static void TryAddScoped<TService,TImplementation>(IServiceCollection collection);

  /// <summary>Adds the specified `service` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` service to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="service">The type of the service to register.</param>
  public static void TryAddSingleton(IServiceCollection collection, Type service);

  /// <summary>Adds the specified `service` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` service using the factory specified in `implementationFactory` to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="service">The type of the service to register.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  public static void TryAddSingleton(IServiceCollection collection, Type service, Func<IServiceProvider,object> implementationFactory);

  /// <summary>Adds the specified `service` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` service with the `implementationType` implementation to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="service">The type of the service to register.</param>
  /// <param name="implementationType">The implementation type of the service.</param>
  public static void TryAddSingleton(IServiceCollection collection, Type service, Type implementationType);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` service to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  public static void TryAddSingleton<TService>(IServiceCollection collection);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` service using the factory specified in `implementationFactory` to the `services` if the service type hasn't already been registered.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  public static void TryAddSingleton<TService>(IServiceCollection services, Func<IServiceProvider,TService> implementationFactory);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` service with an instance specified in `instance` to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="instance">The instance of the service to add.</param>
  public static void TryAddSingleton<TService>(IServiceCollection collection, TService instance);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` service implementation type specified in `TImplementation` to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  public static void TryAddSingleton<TService,TImplementation>(IServiceCollection collection);

  /// <summary>Adds the specified `service` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` service to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="service">The type of the service to register.</param>
  public static void TryAddTransient(IServiceCollection collection, Type service);

  /// <summary>Adds the specified `service` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` service using the factory specified in `implementationFactory` to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="service">The type of the service to register.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  public static void TryAddTransient(IServiceCollection collection, Type service, Func<IServiceProvider,object> implementationFactory);

  /// <summary>Adds the specified `service` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` service with the `implementationType` implementation to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="service">The type of the service to register.</param>
  /// <param name="implementationType">The implementation type of the service.</param>
  public static void TryAddTransient(IServiceCollection collection, Type service, Type implementationType);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` service to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  public static void TryAddTransient<TService>(IServiceCollection collection);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` service using the factory specified in `implementationFactory` to the `services` if the service type hasn't already been registered.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  public static void TryAddTransient<TService>(IServiceCollection services, Func<IServiceProvider,TService> implementationFactory);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` service implementation type specified in `TImplementation` to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  public static void TryAddTransient<TService,TImplementation>(IServiceCollection collection);

  /// <summary>Removes all services of type `serviceType` in `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="serviceType">The service type to remove.</param>
  /// <param name="serviceKey">The service key.</param>
  /// <returns>The `Microsoft.Extensions.DependencyInjection.IServiceCollection` for chaining.</returns>
  public static IServiceCollection RemoveAllKeyed(IServiceCollection collection, Type serviceType, object serviceKey);

  /// <summary>Removes all services of type `T` in `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="serviceKey">The service key.</param>
  /// <returns>The `Microsoft.Extensions.DependencyInjection.IServiceCollection` for chaining.</returns>
  public static IServiceCollection RemoveAllKeyed<T>(IServiceCollection collection, object serviceKey);

  /// <summary>Adds the specified `service` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` service to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="service">The type of the service to register.</param>
  /// <param name="serviceKey">The service key.</param>
  public static void TryAddKeyedScoped(IServiceCollection collection, Type service, object serviceKey);

  /// <summary>Adds the specified `service` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` service using the factory specified in `implementationFactory` to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="service">The type of the service to register.</param>
  /// <param name="serviceKey">The service key.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  public static void TryAddKeyedScoped(IServiceCollection collection, Type service, object serviceKey, Func<IServiceProvider,object,object> implementationFactory);

  /// <summary>Adds the specified `service` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` service with the `implementationType` implementation to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="service">The type of the service to register.</param>
  /// <param name="serviceKey">The service key.</param>
  /// <param name="implementationType">The implementation type of the service.</param>
  public static void TryAddKeyedScoped(IServiceCollection collection, Type service, object serviceKey, Type implementationType);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` service to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="serviceKey">The service key.</param>
  public static void TryAddKeyedScoped<TService>(IServiceCollection collection, object serviceKey);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` service using the factory specified in `implementationFactory` to the `services` if the service type hasn't already been registered.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  /// <param name="serviceKey">The service key.</param>
  public static void TryAddKeyedScoped<TService>(IServiceCollection services, object serviceKey, Func<IServiceProvider,object,TService> implementationFactory);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` service implementation type specified in `TImplementation` to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="serviceKey">The service key.</param>
  public static void TryAddKeyedScoped<TService,TImplementation>(IServiceCollection collection, object serviceKey);

  /// <summary>Adds the specified `service` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` service to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="service">The type of the service to register.</param>
  /// <param name="serviceKey">The service key.</param>
  public static void TryAddKeyedSingleton(IServiceCollection collection, Type service, object serviceKey);

  /// <summary>Adds the specified `service` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` service using the factory specified in `implementationFactory` to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="service">The type of the service to register.</param>
  /// <param name="serviceKey">The service key.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  public static void TryAddKeyedSingleton(IServiceCollection collection, Type service, object serviceKey, Func<IServiceProvider,object,object> implementationFactory);

  /// <summary>Adds the specified `service` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` service with the `implementationType` implementation to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="service">The type of the service to register.</param>
  /// <param name="serviceKey">The service key.</param>
  /// <param name="implementationType">The implementation type of the service.</param>
  public static void TryAddKeyedSingleton(IServiceCollection collection, Type service, object serviceKey, Type implementationType);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` service to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="serviceKey">The service key.</param>
  public static void TryAddKeyedSingleton<TService>(IServiceCollection collection, object serviceKey);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` service using the factory specified in `implementationFactory` to the `services` if the service type hasn't already been registered.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="serviceKey">The service key.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  public static void TryAddKeyedSingleton<TService>(IServiceCollection services, object serviceKey, Func<IServiceProvider,object,TService> implementationFactory);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` service with an instance specified in `instance` to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="serviceKey">The service key.</param>
  /// <param name="instance">The instance of the service to add.</param>
  public static void TryAddKeyedSingleton<TService>(IServiceCollection collection, object serviceKey, TService instance);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` service implementation type specified in `TImplementation` to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="serviceKey">The service key.</param>
  public static void TryAddKeyedSingleton<TService,TImplementation>(IServiceCollection collection, object serviceKey);

  /// <summary>Adds the specified `service` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` service to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="service">The type of the service to register.</param>
  /// <param name="serviceKey">The service key.</param>
  public static void TryAddKeyedTransient(IServiceCollection collection, Type service, object serviceKey);

  /// <summary>Adds the specified `service` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` service using the factory specified in `implementationFactory` to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="service">The type of the service to register.</param>
  /// <param name="serviceKey">The service key.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  public static void TryAddKeyedTransient(IServiceCollection collection, Type service, object serviceKey, Func<IServiceProvider,object,object> implementationFactory);

  /// <summary>Adds the specified `service` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` service with the `implementationType` implementation to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="service">The type of the service to register.</param>
  /// <param name="serviceKey">The service key.</param>
  /// <param name="implementationType">The implementation type of the service.</param>
  public static void TryAddKeyedTransient(IServiceCollection collection, Type service, object serviceKey, Type implementationType);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` service to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="serviceKey">The service key.</param>
  public static void TryAddKeyedTransient<TService>(IServiceCollection collection, object serviceKey);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` service using the factory specified in `implementationFactory` to the `services` if the service type hasn't already been registered.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="serviceKey">The service key.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  public static void TryAddKeyedTransient<TService>(IServiceCollection services, object serviceKey, Func<IServiceProvider,object,TService> implementationFactory);

  /// <summary>Adds the specified `TService` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` service implementation type specified in `TImplementation` to the `collection` if the service type hasn't already been registered.</summary>
  /// <param name="collection">The `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</param>
  /// <param name="serviceKey">The service key.</param>
  public static void TryAddKeyedTransient<TService,TImplementation>(IServiceCollection collection, object serviceKey);
}
