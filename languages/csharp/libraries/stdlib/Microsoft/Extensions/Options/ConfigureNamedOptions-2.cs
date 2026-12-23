using Microsoft.Extensions.Options;

/// <summary>Implementation of `Microsoft.Extensions.Options.IConfigureNamedOptions`.</summary>
public class ConfigureNamedOptions<TOptions,TDep> {

  /// <summary>Gets the configuration action.</summary>
  public Action<TOptions,TDep> Action { get; }

  /// <summary>Gets the dependency.</summary>
  public TDep Dependency { get; }

  /// <summary>Gets the options name.</summary>
  public string Name { get; }

  /// <summary>Initializes a new instance of `Microsoft.Extensions.Options.ConfigureNamedOptions`.</summary>
  /// <param name="name">The name of the options.</param>
  /// <param name="dependency">A dependency.</param>
  /// <param name="action">The action to register.</param>
  public ConfigureNamedOptions(string name, TDep dependency, Action<TOptions,TDep> action);

  /// <summary>Invokes the registered configure `Microsoft.Extensions.Options.ConfigureNamedOptions.Action` if the `name` matches.</summary>
  /// <param name="name">The name of the options instance being configured.</param>
  /// <param name="options">The options instance to configure.</param>
  public void Configure(string name, TOptions options);

  /// <summary>Configures a `TOptions` instance with the `Microsoft.Extensions.Options.Options.DefaultName`.</summary>
  /// <param name="options">The options instance to configure.</param>
  public void Configure(TOptions options);
}
