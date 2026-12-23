using Microsoft.Extensions.DependencyInjection;

/// <summary>Extension methods for adding services to an `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
public class ServiceCollectionServiceExtensions {

  /// <summary>Adds a scoped service of the type specified in `serviceType` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register and the implementation to use.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedScoped(IServiceCollection services, Type serviceType, object serviceKey);

  /// <summary>Adds a scoped service of the type specified in `serviceType` with a factory specified in `implementationFactory` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedScoped(IServiceCollection services, Type serviceType, object serviceKey, Func<IServiceProvider,object,object> implementationFactory);

  /// <summary>Adds a scoped service of the type specified in `serviceType` with an implementation of the type specified in `implementationType` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationType">The implementation type of the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedScoped(IServiceCollection services, Type serviceType, object serviceKey, Type implementationType);

  /// <summary>Adds a scoped service of the type specified in `TService` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedScoped<TService>(IServiceCollection services, object serviceKey);

  /// <summary>Adds a scoped service of the type specified in `TService` with a factory specified in `implementationFactory` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedScoped<TService>(IServiceCollection services, object serviceKey, Func<IServiceProvider,object,TService> implementationFactory);

  /// <summary>Adds a scoped service of the type specified in `TService` with an implementation type specified in `TImplementation` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedScoped<TService,TImplementation>(IServiceCollection services, object serviceKey);

  /// <summary>Adds a scoped service of the type specified in `TService` with an implementation type specified in `TImplementation` using the factory specified in `implementationFactory` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedScoped<TService,TImplementation>(IServiceCollection services, object serviceKey, Func<IServiceProvider,object,TImplementation> implementationFactory);

  /// <summary>Adds a singleton service of the type specified in `serviceType` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register and the implementation to use.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedSingleton(IServiceCollection services, Type serviceType, object serviceKey);

  /// <summary>Adds a singleton service of the type specified in `serviceType` with a factory specified in `implementationFactory` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedSingleton(IServiceCollection services, Type serviceType, object serviceKey, Func<IServiceProvider,object,object> implementationFactory);

  /// <summary>Adds a singleton service of the type specified in `serviceType` with an instance specified in `implementationInstance` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationInstance">The instance of the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedSingleton(IServiceCollection services, Type serviceType, object serviceKey, object implementationInstance);

  /// <summary>Adds a singleton service of the type specified in `serviceType` with an implementation of the type specified in `implementationType` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationType">The implementation type of the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedSingleton(IServiceCollection services, Type serviceType, object serviceKey, Type implementationType);

  /// <summary>Adds a singleton service of the type specified in `TService` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedSingleton<TService>(IServiceCollection services, object serviceKey);

  /// <summary>Adds a singleton service of the type specified in `TService` with a factory specified in `implementationFactory` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedSingleton<TService>(IServiceCollection services, object serviceKey, Func<IServiceProvider,object,TService> implementationFactory);

  /// <summary>Adds a singleton service of the type specified in `TService` with an instance specified in `implementationInstance` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationInstance">The instance of the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedSingleton<TService>(IServiceCollection services, object serviceKey, TService implementationInstance);

  /// <summary>Adds a singleton service of the type specified in `TService` with an implementation type specified in `TImplementation` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedSingleton<TService,TImplementation>(IServiceCollection services, object serviceKey);

  /// <summary>Adds a singleton service of the type specified in `TService` with an implementation type specified in `TImplementation` using the factory specified in `implementationFactory` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedSingleton<TService,TImplementation>(IServiceCollection services, object serviceKey, Func<IServiceProvider,object,TImplementation> implementationFactory);

  /// <summary>Adds a transient service of the type specified in `serviceType` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register and the implementation to use.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedTransient(IServiceCollection services, Type serviceType, object serviceKey);

  /// <summary>Adds a transient service of the type specified in `serviceType` with a factory specified in `implementationFactory` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedTransient(IServiceCollection services, Type serviceType, object serviceKey, Func<IServiceProvider,object,object> implementationFactory);

  /// <summary>Adds a transient service of the type specified in `serviceType` with an implementation of the type specified in `implementationType` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationType">The implementation type of the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedTransient(IServiceCollection services, Type serviceType, object serviceKey, Type implementationType);

  /// <summary>Adds a transient service of the type specified in `TService` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedTransient<TService>(IServiceCollection services, object serviceKey);

  /// <summary>Adds a transient service of the type specified in `TService` with a factory specified in `implementationFactory` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedTransient<TService>(IServiceCollection services, object serviceKey, Func<IServiceProvider,object,TService> implementationFactory);

  /// <summary>Adds a transient service of the type specified in `TService` with an implementation type specified in `TImplementation` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedTransient<TService,TImplementation>(IServiceCollection services, object serviceKey);

  /// <summary>Adds a transient service of the type specified in `TService` with an implementation type specified in `TImplementation` using the factory specified in `implementationFactory` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceKey">The `Microsoft.Extensions.DependencyInjection.ServiceDescriptor.ServiceKey` of the service.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddKeyedTransient<TService,TImplementation>(IServiceCollection services, object serviceKey, Func<IServiceProvider,object,TImplementation> implementationFactory);

  /// <summary>Adds a scoped service of the type specified in `serviceType` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register and the implementation to use.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddScoped(IServiceCollection services, Type serviceType);

  /// <summary>Adds a scoped service of the type specified in `serviceType` with a factory specified in `implementationFactory` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddScoped(IServiceCollection services, Type serviceType, Func<IServiceProvider,object> implementationFactory);

  /// <summary>Adds a scoped service of the type specified in `serviceType` with an implementation of the type specified in `implementationType` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register.</param>
  /// <param name="implementationType">The implementation type of the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddScoped(IServiceCollection services, Type serviceType, Type implementationType);

  /// <summary>Adds a scoped service of the type specified in `TService` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddScoped<TService>(IServiceCollection services);

  /// <summary>Adds a scoped service of the type specified in `TService` with a factory specified in `implementationFactory` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddScoped<TService>(IServiceCollection services, Func<IServiceProvider,TService> implementationFactory);

  /// <summary>Adds a scoped service of the type specified in `TService` with an implementation type specified in `TImplementation` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddScoped<TService,TImplementation>(IServiceCollection services);

  /// <summary>Adds a scoped service of the type specified in `TService` with an implementation type specified in `TImplementation` using the factory specified in `implementationFactory` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddScoped<TService,TImplementation>(IServiceCollection services, Func<IServiceProvider,TImplementation> implementationFactory);

  /// <summary>Adds a singleton service of the type specified in `serviceType` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register and the implementation to use.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddSingleton(IServiceCollection services, Type serviceType);

  /// <summary>Adds a singleton service of the type specified in `serviceType` with a factory specified in `implementationFactory` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddSingleton(IServiceCollection services, Type serviceType, Func<IServiceProvider,object> implementationFactory);

  /// <summary>Adds a singleton service of the type specified in `serviceType` with an instance specified in `implementationInstance` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register.</param>
  /// <param name="implementationInstance">The instance of the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddSingleton(IServiceCollection services, Type serviceType, object implementationInstance);

  /// <summary>Adds a singleton service of the type specified in `serviceType` with an implementation of the type specified in `implementationType` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register.</param>
  /// <param name="implementationType">The implementation type of the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddSingleton(IServiceCollection services, Type serviceType, Type implementationType);

  /// <summary>Adds a singleton service of the type specified in `TService` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddSingleton<TService>(IServiceCollection services);

  /// <summary>Adds a singleton service of the type specified in `TService` with a factory specified in `implementationFactory` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddSingleton<TService>(IServiceCollection services, Func<IServiceProvider,TService> implementationFactory);

  /// <summary>Adds a singleton service of the type specified in `TService` with an instance specified in `implementationInstance` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="implementationInstance">The instance of the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddSingleton<TService>(IServiceCollection services, TService implementationInstance);

  /// <summary>Adds a singleton service of the type specified in `TService` with an implementation type specified in `TImplementation` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddSingleton<TService,TImplementation>(IServiceCollection services);

  /// <summary>Adds a singleton service of the type specified in `TService` with an implementation type specified in `TImplementation` using the factory specified in `implementationFactory` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddSingleton<TService,TImplementation>(IServiceCollection services, Func<IServiceProvider,TImplementation> implementationFactory);

  /// <summary>Adds a transient service of the type specified in `serviceType` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register and the implementation to use.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddTransient(IServiceCollection services, Type serviceType);

  /// <summary>Adds a transient service of the type specified in `serviceType` with a factory specified in `implementationFactory` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddTransient(IServiceCollection services, Type serviceType, Func<IServiceProvider,object> implementationFactory);

  /// <summary>Adds a transient service of the type specified in `serviceType` with an implementation of the type specified in `implementationType` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="serviceType">The type of the service to register.</param>
  /// <param name="implementationType">The implementation type of the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddTransient(IServiceCollection services, Type serviceType, Type implementationType);

  /// <summary>Adds a transient service of the type specified in `TService` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddTransient<TService>(IServiceCollection services);

  /// <summary>Adds a transient service of the type specified in `TService` with a factory specified in `implementationFactory` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddTransient<TService>(IServiceCollection services, Func<IServiceProvider,TService> implementationFactory);

  /// <summary>Adds a transient service of the type specified in `TService` with an implementation type specified in `TImplementation` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddTransient<TService,TImplementation>(IServiceCollection services);

  /// <summary>Adds a transient service of the type specified in `TService` with an implementation type specified in `TImplementation` using the factory specified in `implementationFactory` to the specified `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the service to.</param>
  /// <param name="implementationFactory">The factory that creates the service.</param>
  /// <returns>A reference to this instance after the operation has completed.</returns>
  public static IServiceCollection AddTransient<TService,TImplementation>(IServiceCollection services, Func<IServiceProvider,TImplementation> implementationFactory);
}
