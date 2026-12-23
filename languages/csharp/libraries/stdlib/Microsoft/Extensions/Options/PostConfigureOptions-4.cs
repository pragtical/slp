using Microsoft.Extensions.Options;

/// <summary>Implementation of `Microsoft.Extensions.Options.IPostConfigureOptions`.</summary>
public class PostConfigureOptions<TOptions,TDep1,TDep2,TDep3> {

  /// <summary>Gets the configuration action.</summary>
  public Action<TOptions,TDep1,TDep2,TDep3> Action { get; }

  /// <summary>Gets the first dependency.</summary>
  public TDep1 Dependency1 { get; }

  /// <summary>Gets the second dependency.</summary>
  public TDep2 Dependency2 { get; }

  /// <summary>Gets the third dependency.</summary>
  public TDep3 Dependency3 { get; }

  /// <summary>Gets the options name.</summary>
  public string Name { get; }

  /// <summary>Initializes a new instance of `Microsoft.Extensions.Options.PostConfigureOptions`.</summary>
  /// <param name="name">The name of the options.</param>
  /// <param name="dependency">A dependency.</param>
  /// <param name="dependency2">A second dependency.</param>
  /// <param name="dependency3">A third dependency.</param>
  /// <param name="action">The action to register.</param>
  public PostConfigureOptions(string name, TDep1 dependency, TDep2 dependency2, TDep3 dependency3, Action<TOptions,TDep1,TDep2,TDep3> action);

  /// <summary>Invokes the registered initialization `Microsoft.Extensions.Options.PostConfigureOptions.Action` if the `name` matches.</summary>
  /// <param name="name">The name of the options instance being configured.</param>
  /// <param name="options">The options instance to configured.</param>
  public void PostConfigure(string name, TOptions options);

  /// <summary>Configures a `TOptions` instance using the `Microsoft.Extensions.Options.Options.DefaultName`.</summary>
  /// <param name="options">The options instance to configured.</param>
  public void PostConfigure(TOptions options);
}
