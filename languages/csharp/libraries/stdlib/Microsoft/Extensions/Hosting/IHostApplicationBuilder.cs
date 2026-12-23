using Microsoft.Extensions.Hosting;

/// <summary>Represents a hosted applications and services builder which helps manage configuration, logging, lifetime, and more.</summary>
public interface IHostApplicationBuilder {

  /// <summary>Gets the set of key/value configuration properties.</summary>
  public IConfigurationManager Configuration { get; }

  /// <summary>Gets the information about the hosting environment an application is running in.</summary>
  public IHostEnvironment Environment { get; }

  /// <summary>Gets a collection of logging providers for the application to compose. This is useful for adding new logging providers.</summary>
  public ILoggingBuilder Logging { get; }

  /// <summary>Gets a builder that allows enabling metrics and directing their output.</summary>
  public IMetricsBuilder Metrics { get; }

  /// <summary>Gets a central location for sharing state between components during the host building process.</summary>
  public IDictionary<object,object> Properties { get; }

  /// <summary>Gets a collection of services for the application to compose. This is useful for adding user provided or framework provided services.</summary>
  public IServiceCollection Services { get; }

  /// <summary>Registers a `Microsoft.Extensions.DependencyInjection.IServiceProviderFactory` instance to be used to create the `System.IServiceProvider`.</summary>
  /// <param name="factory">The factory object that can create the `TContainerBuilder` and `System.IServiceProvider`.</param>
  /// <param name="configure">A delegate used to configure the `TContainerBuilder`. This can be used to configure services using APIS specific to the `Microsoft.Extensions.DependencyInjection.IServiceProviderFactory` implementation.</param>
  public void ConfigureContainer<TContainerBuilder>(IServiceProviderFactory<TContainerBuilder> factory, Action<TContainerBuilder> configure = default);
}
