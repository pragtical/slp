using Microsoft.Extensions.Options;

/// <summary>Implementation of `Microsoft.Extensions.Options.IConfigureNamedOptions`.</summary>
public class ConfigureNamedOptions<TOptions,TDep1,TDep2> {

  /// <summary>Gets the configuration action.</summary>
  public Action<TOptions,TDep1,TDep2> Action { get; }

  /// <summary>Gets the first dependency.</summary>
  public TDep1 Dependency1 { get; }

  /// <summary>Gets the second dependency.</summary>
  public TDep2 Dependency2 { get; }

  /// <summary>Gets the options name.</summary>
  public string Name { get; }

  /// <summary>Initializes a new instance of `Microsoft.Extensions.Options.ConfigureNamedOptions`.</summary>
  /// <param name="name">The name of the options.</param>
  /// <param name="dependency">A dependency.</param>
  /// <param name="dependency2">A second dependency.</param>
  /// <param name="action">The action to register.</param>
  public ConfigureNamedOptions(string name, TDep1 dependency, TDep2 dependency2, Action<TOptions,TDep1,TDep2> action);

  /// <summary>Invokes the registered configure `Microsoft.Extensions.Options.ConfigureNamedOptions.Action` if the `name` matches.</summary>
  /// <param name="name">The name of the options instance being configured.</param>
  /// <param name="options">The options instance to configure.</param>
  public void Configure(string name, TOptions options);

  /// <summary>Configures a `TOptions` instance with the `Microsoft.Extensions.Options.Options.DefaultName`.</summary>
  /// <param name="options">The options instance to configure.</param>
  public void Configure(TOptions options);
}
