using Microsoft.Extensions.DependencyInjection;

/// <summary>Extension methods for adding options services to the DI container.</summary>
public class OptionsServiceCollectionExtensions {

  /// <summary>Adds services required for using options.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the services to.</param>
  /// <returns>The `Microsoft.Extensions.DependencyInjection.IServiceCollection` so that additional calls can be chained.</returns>
  public static IServiceCollection AddOptions(IServiceCollection services);

  /// <summary>Adds services required for using options and enforces options validation check on start rather than at run time.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the services to.</param>
  /// <param name="name">The name of the options instance.</param>
  /// <returns>The `Microsoft.Extensions.Options.OptionsBuilder` so that configure calls can be chained in it.</returns>
  public static OptionsBuilder<TOptions> AddOptionsWithValidateOnStart<TOptions>(IServiceCollection services, string name = default);

  /// <summary>Adds services required for using options and enforces options validation check on start rather than at run time.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the services to.</param>
  /// <param name="name">The name of the options instance.</param>
  /// <returns>The `Microsoft.Extensions.Options.OptionsBuilder` so that configure calls can be chained in it.</returns>
  public static OptionsBuilder<TOptions> AddOptionsWithValidateOnStart<TOptions,TValidateOptions>(IServiceCollection services, string name = default);

  /// <summary>Gets an options builder that forwards Configure calls for the same `TOptions` to the underlying service collection.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the services to.</param>
  /// <returns>The `Microsoft.Extensions.Options.OptionsBuilder` so that configure calls can be chained in it.</returns>
  public static OptionsBuilder<TOptions> AddOptions<TOptions>(IServiceCollection services);

  /// <summary>Gets an options builder that forwards Configure calls for the same named `TOptions` to the underlying service collection.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the services to.</param>
  /// <param name="name">The name of the options instance.</param>
  /// <returns>The `Microsoft.Extensions.Options.OptionsBuilder` so that configure calls can be chained in it.</returns>
  public static OptionsBuilder<TOptions> AddOptions<TOptions>(IServiceCollection services, string name);

  /// <summary>Registers an action used to configure all instances of a particular type of options.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the services to.</param>
  /// <param name="configureOptions">The action used to configure the options.</param>
  /// <returns>The `Microsoft.Extensions.DependencyInjection.IServiceCollection` so that additional calls can be chained.</returns>
  public static IServiceCollection ConfigureAll<TOptions>(IServiceCollection services, Action<TOptions> configureOptions);

  /// <summary>Registers an object that will have all of its `Microsoft.Extensions.Options.IConfigureOptions`, `Microsoft.Extensions.Options.IPostConfigureOptions`, and `Microsoft.Extensions.Options.IValidateOptions` registered.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the services to.</param>
  /// <param name="configureInstance">The instance that will configure options.</param>
  /// <returns>The `Microsoft.Extensions.DependencyInjection.IServiceCollection` so that additional calls can be chained.</returns>
  public static IServiceCollection ConfigureOptions(IServiceCollection services, object configureInstance);

  /// <summary>Registers a type that will have all of its `Microsoft.Extensions.Options.IConfigureOptions`, `Microsoft.Extensions.Options.IPostConfigureOptions`, and `Microsoft.Extensions.Options.IValidateOptions` registered.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the services to.</param>
  /// <param name="configureType">The type that will configure options.</param>
  /// <returns>The `Microsoft.Extensions.DependencyInjection.IServiceCollection` so that additional calls can be chained.</returns>
  public static IServiceCollection ConfigureOptions(IServiceCollection services, Type configureType);

  /// <summary>Registers a type that will have all of its `Microsoft.Extensions.Options.IConfigureOptions`, `Microsoft.Extensions.Options.IPostConfigureOptions`, and `Microsoft.Extensions.Options.IValidateOptions` registered.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the services to.</param>
  /// <returns>The `Microsoft.Extensions.DependencyInjection.IServiceCollection` so that additional calls can be chained.</returns>
  public static IServiceCollection ConfigureOptions<TConfigureOptions>(IServiceCollection services);

  /// <summary>Registers an action used to configure a particular type of options. Note: These are run before all `Microsoft.Extensions.DependencyInjection.OptionsServiceCollectionExtensions.PostConfigure(Microsoft.Extensions.DependencyInjection.IServiceCollection,System.Action{})`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the services to.</param>
  /// <param name="configureOptions">The action used to configure the options.</param>
  /// <returns>The `Microsoft.Extensions.DependencyInjection.IServiceCollection` so that additional calls can be chained.</returns>
  public static IServiceCollection Configure<TOptions>(IServiceCollection services, Action<TOptions> configureOptions);

  /// <summary>Registers an action used to configure a particular type of options. Note: These are run before all `Microsoft.Extensions.DependencyInjection.OptionsServiceCollectionExtensions.PostConfigure(Microsoft.Extensions.DependencyInjection.IServiceCollection,System.Action{})`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the services to.</param>
  /// <param name="name">The name of the options instance.</param>
  /// <param name="configureOptions">The action used to configure the options.</param>
  /// <returns>The `Microsoft.Extensions.DependencyInjection.IServiceCollection` so that additional calls can be chained.</returns>
  public static IServiceCollection Configure<TOptions>(IServiceCollection services, string name, Action<TOptions> configureOptions);

  /// <summary>Registers an action used to post configure all instances of a particular type of options. Note: These are run after all `Microsoft.Extensions.DependencyInjection.OptionsServiceCollectionExtensions.Configure(Microsoft.Extensions.DependencyInjection.IServiceCollection,System.Action{})`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the services to.</param>
  /// <param name="configureOptions">The action used to configure the options.</param>
  /// <returns>The `Microsoft.Extensions.DependencyInjection.IServiceCollection` so that additional calls can be chained.</returns>
  public static IServiceCollection PostConfigureAll<TOptions>(IServiceCollection services, Action<TOptions> configureOptions);

  /// <summary>Registers an action used to initialize a particular type of options. Note: These are run after all `Microsoft.Extensions.DependencyInjection.OptionsServiceCollectionExtensions.Configure(Microsoft.Extensions.DependencyInjection.IServiceCollection,System.Action{})`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the services to.</param>
  /// <param name="configureOptions">The action used to configure the options.</param>
  /// <returns>The `Microsoft.Extensions.DependencyInjection.IServiceCollection` so that additional calls can be chained.</returns>
  public static IServiceCollection PostConfigure<TOptions>(IServiceCollection services, Action<TOptions> configureOptions);

  /// <summary>Registers an action used to configure a particular type of options. Note: These are run after all `Microsoft.Extensions.DependencyInjection.OptionsServiceCollectionExtensions.Configure(Microsoft.Extensions.DependencyInjection.IServiceCollection,System.Action{})`.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` to add the services to.</param>
  /// <param name="name">The name of the options instance.</param>
  /// <param name="configureOptions">The action used to configure the options.</param>
  /// <returns>The `Microsoft.Extensions.DependencyInjection.IServiceCollection` so that additional calls can be chained.</returns>
  public static IServiceCollection PostConfigure<TOptions>(IServiceCollection services, string name, Action<TOptions> configureOptions);
}
