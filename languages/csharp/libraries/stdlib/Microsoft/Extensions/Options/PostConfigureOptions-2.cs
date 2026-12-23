using Microsoft.Extensions.Options;

/// <summary>Implementation of `Microsoft.Extensions.Options.IPostConfigureOptions`.</summary>
public class PostConfigureOptions<TOptions,TDep> {

  /// <summary>Gets the configuration action.</summary>
  public Action<TOptions,TDep> Action { get; }

  /// <summary>The dependency.</summary>
  public TDep Dependency { get; }

  /// <summary>Gets the options name.</summary>
  public string Name { get; }

  /// <summary>Initializes a new instance of `Microsoft.Extensions.Options.PostConfigureOptions`.</summary>
  /// <param name="name">The name of the options.</param>
  /// <param name="dependency">A dependency.</param>
  /// <param name="action">The action to register.</param>
  public PostConfigureOptions(string name, TDep dependency, Action<TOptions,TDep> action);

  /// <summary>Invokes the registered initialization `Microsoft.Extensions.Options.PostConfigureOptions.Action` if the `name` matches.</summary>
  /// <param name="name">The name of the options instance being configured.</param>
  /// <param name="options">The options instance to configured.</param>
  public void PostConfigure(string name, TOptions options);

  /// <summary>Configures a `TOptions` instance using the `Microsoft.Extensions.Options.Options.DefaultName`.</summary>
  /// <param name="options">The options instance to configured.</param>
  public void PostConfigure(TOptions options);
}
