using Microsoft.Extensions.Hosting;

/// <summary>A program initialization abstraction.</summary>
public interface IHostBuilder {

  /// <summary>Gets a central location for sharing state between components during the host building process.</summary>
  public IDictionary<object,object> Properties { get; }

  /// <summary>Runs the given actions to initialize the host. This can only be called once.</summary>
  /// <returns>An initialized `Microsoft.Extensions.Hosting.IHost`.</returns>
  public IHost Build();

  /// <summary>Sets up the configuration for the remainder of the build process and application. This can be called multiple times and the results will be additive. The results will be available at `Microsoft.Extensions.Hosting.HostBuilderContext.Configuration` for subsequent operations, as well as in `Microsoft.Extensions.Hosting.IHost.Services`.</summary>
  /// <param name="configureDelegate">The delegate for configuring the `Microsoft.Extensions.Configuration.IConfigurationBuilder` that will be used to construct the `Microsoft.Extensions.Configuration.IConfiguration` for the application.</param>
  /// <returns>The same instance of the `Microsoft.Extensions.Hosting.IHostBuilder` for chaining.</returns>
  public IHostBuilder ConfigureAppConfiguration(Action<HostBuilderContext,IConfigurationBuilder> configureDelegate);

  /// <summary>Enables configuring the instantiated dependency container. This can be called multiple times and the results will be additive.</summary>
  /// <param name="configureDelegate">The delegate which configures the builder.</param>
  /// <returns>The same instance of the `Microsoft.Extensions.Hosting.IHostBuilder` for chaining.</returns>
  public IHostBuilder ConfigureContainer<TContainerBuilder>(Action<HostBuilderContext,TContainerBuilder> configureDelegate);

  /// <summary>Sets up the configuration for the builder itself. This will be used to initialize the `Microsoft.Extensions.Hosting.IHostEnvironment` for use later in the build process. This can be called multiple times and the results will be additive.</summary>
  /// <param name="configureDelegate">The delegate for configuring the `Microsoft.Extensions.Configuration.IConfigurationBuilder` that will be used to construct the `Microsoft.Extensions.Configuration.IConfiguration` for the host.</param>
  /// <returns>The same instance of the `Microsoft.Extensions.Hosting.IHostBuilder` for chaining.</returns>
  public IHostBuilder ConfigureHostConfiguration(Action<IConfigurationBuilder> configureDelegate);

  /// <summary>Adds services to the container. This can be called multiple times and the results will be additive.</summary>
  /// <param name="configureDelegate">The delegate for configuring the `Microsoft.Extensions.DependencyInjection.IServiceCollection` that will be used to construct the `System.IServiceProvider`.</param>
  /// <returns>The same instance of the `Microsoft.Extensions.Hosting.IHostBuilder` for chaining.</returns>
  public IHostBuilder ConfigureServices(Action<HostBuilderContext,IServiceCollection> configureDelegate);

  /// <summary>Overrides the factory used to create the service provider.</summary>
  /// <param name="factory">The factory to register.</param>
  /// <returns>The same instance of the `Microsoft.Extensions.Hosting.IHostBuilder` for chaining.</returns>
  public IHostBuilder UseServiceProviderFactory<TContainerBuilder>(IServiceProviderFactory<TContainerBuilder> factory);

  /// <summary>Overrides the factory used to create the service provider.</summary>
  /// <param name="factory">The factory to register.</param>
  /// <returns>The same instance of the `Microsoft.Extensions.Hosting.IHostBuilder` for chaining.</returns>
  public IHostBuilder UseServiceProviderFactory<TContainerBuilder>(Func<HostBuilderContext,IServiceProviderFactory<TContainerBuilder>> factory);
}
