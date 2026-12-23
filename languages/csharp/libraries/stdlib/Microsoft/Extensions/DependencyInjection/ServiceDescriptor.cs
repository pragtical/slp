using Microsoft.Extensions.DependencyInjection;

/// <summary>Describes a service with its service type, implementation, and lifetime.</summary>
public class ServiceDescriptor {

  /// <summary>Gets the factory used for creating service instance, or returns `null` if `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.IsKeyedService` is `true`.</summary>
  public Func<IServiceProvider,object> ImplementationFactory { get; }

  /// <summary>Gets the instance that implements the service, or returns `null` if `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.IsKeyedService` is `true`.</summary>
  public object ImplementationInstance { get; }

  /// <summary>Gets the `System.Type` that implements the service, or returns `null` if `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.IsKeyedService` is `true`.</summary>
  public Type ImplementationType { get; }

  /// <summary>Indicates whether the service is a keyed service.</summary>
  public bool IsKeyedService { get; }

  /// <summary>Gets the factory used for creating Keyed service instances, or throws `System.InvalidOperationException` if `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.IsKeyedService` is `false`.</summary>
  public Func<IServiceProvider,object,object> KeyedImplementationFactory { get; }

  /// <summary>Gets the instance that implements the service, or throws `System.InvalidOperationException` if `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.IsKeyedService` is `false`.</summary>
  public object KeyedImplementationInstance { get; }

  /// <summary>Gets the `System.Type` that implements the service, or throws `System.InvalidOperationException` if `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.IsKeyedService` is `false`.</summary>
  public Type KeyedImplementationType { get; }

  /// <summary>Gets the `Microsoft.Extensions.DependencyInjection.ServiceLifetime` of the service.</summary>
  public ServiceLifetime Lifetime { get; }

  /// <summary>Get the key of the service, if applicable.</summary>
  public object ServiceKey { get; }

  /// <summary>Gets the `System.Type` of the service.</summary>
  public Type ServiceType { get; }

  /// <summary>Initializes a new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `factory`.</summary>
  /// <param name="serviceType">The `System.Type` of the service.</param>
  /// <param name="factory">A factory used for creating service instances.</param>
  /// <param name="lifetime">The `Microsoft.Extensions.DependencyInjection.ServiceLifetime` of the service.</param>
  public ServiceDescriptor(Type serviceType, Func<IServiceProvider,object> factory, ServiceLifetime lifetime);

  /// <summary>Initializes a new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `instance` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton`.</summary>
  /// <param name="serviceType">The `System.Type` of the service.</param>
  /// <param name="instance">The instance implementing the service.</param>
  public ServiceDescriptor(Type serviceType, object instance);

  /// <summary>Initializes a new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `factory`.</summary>
  /// <param name="serviceType">The `System.Type` of the service.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="factory">A factory used for creating service instances.</param>
  /// <param name="lifetime">The `Microsoft.Extensions.DependencyInjection.ServiceLifetime` of the service.</param>
  public ServiceDescriptor(Type serviceType, object serviceKey, Func<IServiceProvider,object,object> factory, ServiceLifetime lifetime);

  /// <summary>Initializes a new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `instance` as a `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton`.</summary>
  /// <param name="serviceType">The `System.Type` of the service.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="instance">The instance implementing the service.</param>
  public ServiceDescriptor(Type serviceType, object serviceKey, object instance);

  /// <summary>Initializes a new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `implementationType`.</summary>
  /// <param name="serviceType">The `System.Type` of the service.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationType">The `System.Type` implementing the service.</param>
  /// <param name="lifetime">The `Microsoft.Extensions.DependencyInjection.ServiceLifetime` of the service.</param>
  public ServiceDescriptor(Type serviceType, object serviceKey, Type implementationType, ServiceLifetime lifetime);

  /// <summary>Initializes a new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `implementationType`.</summary>
  /// <param name="serviceType">The `System.Type` of the service.</param>
  /// <param name="implementationType">The `System.Type` implementing the service.</param>
  /// <param name="lifetime">The `Microsoft.Extensions.DependencyInjection.ServiceLifetime` of the service.</param>
  public ServiceDescriptor(Type serviceType, Type implementationType, ServiceLifetime lifetime);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `serviceType`, `implementationFactory`, and `lifetime`.</summary>
  /// <param name="serviceType">The type of the service.</param>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <param name="lifetime">The lifetime of the service.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor Describe(Type serviceType, Func<IServiceProvider,object> implementationFactory, ServiceLifetime lifetime);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `serviceType`, `implementationType`, and `lifetime`.</summary>
  /// <param name="serviceType">The type of the service.</param>
  /// <param name="implementationType">The type of the implementation.</param>
  /// <param name="lifetime">The lifetime of the service.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor Describe(Type serviceType, Type implementationType, ServiceLifetime lifetime);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `serviceType`, `implementationFactory`, and `lifetime`.</summary>
  /// <param name="serviceType">The type of the service.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <param name="lifetime">The lifetime of the service.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor DescribeKeyed(Type serviceType, object serviceKey, Func<IServiceProvider,object,object> implementationFactory, ServiceLifetime lifetime);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `serviceType`, `implementationType`, and `lifetime`.</summary>
  /// <param name="serviceType">The type of the service.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationType">The type of the implementation.</param>
  /// <param name="lifetime">The lifetime of the service.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor DescribeKeyed(Type serviceType, object serviceKey, Type implementationType, ServiceLifetime lifetime);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `service`, `implementationFactory`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` lifetime.</summary>
  /// <param name="service">The type of the service.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor KeyedScoped(Type service, object serviceKey, Func<IServiceProvider,object,object> implementationFactory);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `service` and `implementationType` and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` lifetime.</summary>
  /// <param name="service">The type of the service.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationType">The type of the implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor KeyedScoped(Type service, object serviceKey, Type implementationType);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `implementationFactory`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` lifetime.</summary>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor KeyedScoped<TService>(object serviceKey, Func<IServiceProvider,object,TService> implementationFactory);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `TImplementation`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` lifetime.</summary>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor KeyedScoped<TService,TImplementation>(object serviceKey);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `TImplementation`, `implementationFactory`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` lifetime.</summary>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor KeyedScoped<TService,TImplementation>(object serviceKey, Func<IServiceProvider,object,TImplementation> implementationFactory);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `serviceType`, `implementationFactory`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` lifetime.</summary>
  /// <param name="serviceType">The type of the service.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor KeyedSingleton(Type serviceType, object serviceKey, Func<IServiceProvider,object,object> implementationFactory);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `serviceType`, `implementationInstance`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` lifetime.</summary>
  /// <param name="serviceType">The type of the service.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationInstance">The instance of the implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor KeyedSingleton(Type serviceType, object serviceKey, object implementationInstance);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `service` and `implementationType` and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` lifetime.</summary>
  /// <param name="service">The type of the service.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationType">The type of the implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor KeyedSingleton(Type service, object serviceKey, Type implementationType);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `implementationFactory`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` lifetime.</summary>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor KeyedSingleton<TService>(object serviceKey, Func<IServiceProvider,object,TService> implementationFactory);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `implementationInstance`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` lifetime.</summary>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationInstance">The instance of the implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor KeyedSingleton<TService>(object serviceKey, TService implementationInstance);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `TImplementation`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` lifetime.</summary>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor KeyedSingleton<TService,TImplementation>(object serviceKey);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `TImplementation`, `implementationFactory`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` lifetime.</summary>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor KeyedSingleton<TService,TImplementation>(object serviceKey, Func<IServiceProvider,object,TImplementation> implementationFactory);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `service`, `implementationFactory`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` lifetime.</summary>
  /// <param name="service">The type of the service.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor KeyedTransient(Type service, object serviceKey, Func<IServiceProvider,object,object> implementationFactory);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `service` and `implementationType` and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` lifetime.</summary>
  /// <param name="service">The type of the service.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationType">The type of the implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor KeyedTransient(Type service, object serviceKey, Type implementationType);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `implementationFactory`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` lifetime.</summary>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor KeyedTransient<TService>(object serviceKey, Func<IServiceProvider,object,TService> implementationFactory);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `TImplementation`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` lifetime.</summary>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor KeyedTransient<TService,TImplementation>(object serviceKey);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `TImplementation`, `implementationFactory`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` lifetime.</summary>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor KeyedTransient<TService,TImplementation>(object serviceKey, Func<IServiceProvider,object,TImplementation> implementationFactory);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `service`, `implementationFactory`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` lifetime.</summary>
  /// <param name="service">The type of the service.</param>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor Scoped(Type service, Func<IServiceProvider,object> implementationFactory);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `service` and `implementationType` and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` lifetime.</summary>
  /// <param name="service">The type of the service.</param>
  /// <param name="implementationType">The type of the implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor Scoped(Type service, Type implementationType);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `implementationFactory`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` lifetime.</summary>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor Scoped<TService>(Func<IServiceProvider,TService> implementationFactory);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `TImplementation`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` lifetime.</summary>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor Scoped<TService,TImplementation>();

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `TImplementation`, `implementationFactory`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Scoped` lifetime.</summary>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor Scoped<TService,TImplementation>(Func<IServiceProvider,TImplementation> implementationFactory);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `serviceType`, `implementationFactory`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` lifetime.</summary>
  /// <param name="serviceType">The type of the service.</param>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor Singleton(Type serviceType, Func<IServiceProvider,object> implementationFactory);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `serviceType`, `implementationInstance`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` lifetime.</summary>
  /// <param name="serviceType">The type of the service.</param>
  /// <param name="implementationInstance">The instance of the implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor Singleton(Type serviceType, object implementationInstance);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `service` and `implementationType` and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` lifetime.</summary>
  /// <param name="service">The type of the service.</param>
  /// <param name="implementationType">The type of the implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor Singleton(Type service, Type implementationType);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `implementationFactory`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` lifetime.</summary>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor Singleton<TService>(Func<IServiceProvider,TService> implementationFactory);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `implementationInstance`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` lifetime.</summary>
  /// <param name="implementationInstance">The instance of the implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor Singleton<TService>(TService implementationInstance);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `TImplementation`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` lifetime.</summary>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor Singleton<TService,TImplementation>();

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `TImplementation`, `implementationFactory`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Singleton` lifetime.</summary>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor Singleton<TService,TImplementation>(Func<IServiceProvider,TImplementation> implementationFactory);

  /// <summary>Call `ToString()` to obtain a `string` value.</summary>
  public string ToString();

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `service`, `implementationFactory`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` lifetime.</summary>
  /// <param name="service">The type of the service.</param>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor Transient(Type service, Func<IServiceProvider,object> implementationFactory);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `service` and `implementationType` and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` lifetime.</summary>
  /// <param name="service">The type of the service.</param>
  /// <param name="implementationType">The type of the implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor Transient(Type service, Type implementationType);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `implementationFactory`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` lifetime.</summary>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor Transient<TService>(Func<IServiceProvider,TService> implementationFactory);

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `TImplementation`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` lifetime.</summary>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor Transient<TService,TImplementation>();

  /// <summary>Creates an instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor` with the specified `TService`, `TImplementation`, `implementationFactory`, and the `Microsoft.Extensions.DependencyInjection.ServiceLifetime.Transient` lifetime.</summary>
  /// <param name="implementationFactory">A factory to create new instances of the service implementation.</param>
  /// <returns>A new instance of `Microsoft.Extensions.DependencyInjection.ServiceDescriptor`.</returns>
  public static ServiceDescriptor Transient<TService,TImplementation>(Func<IServiceProvider,TImplementation> implementationFactory);
}
