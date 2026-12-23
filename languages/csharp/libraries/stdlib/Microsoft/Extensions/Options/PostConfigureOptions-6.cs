using Microsoft.Extensions.Options;

/// <summary>Implementation of `Microsoft.Extensions.Options.IPostConfigureOptions`.</summary>
public class PostConfigureOptions<TOptions,TDep1,TDep2,TDep3,TDep4,TDep5> {

  /// <summary>Gets the configuration action.</summary>
  public Action<TOptions,TDep1,TDep2,TDep3,TDep4,TDep5> Action { get; }

  /// <summary>Gets the first dependency.</summary>
  public TDep1 Dependency1 { get; }

  /// <summary>Gets the second dependency.</summary>
  public TDep2 Dependency2 { get; }

  /// <summary>Gets the third dependency.</summary>
  public TDep3 Dependency3 { get; }

  /// <summary>Gets the fourth dependency.</summary>
  public TDep4 Dependency4 { get; }

  /// <summary>Gets the fifth dependency.</summary>
  public TDep5 Dependency5 { get; }

  /// <summary>Gets the options name.</summary>
  public string Name { get; }

  /// <summary>Initializes a new instance of `Microsoft.Extensions.Options.PostConfigureOptions`.</summary>
  /// <param name="name">The name of the options.</param>
  /// <param name="dependency1">A dependency.</param>
  /// <param name="dependency2">A second dependency.</param>
  /// <param name="dependency3">A third dependency.</param>
  /// <param name="dependency4">A fourth dependency.</param>
  /// <param name="dependency5">A fifth dependency.</param>
  /// <param name="action">The action to register.</param>
  public PostConfigureOptions(string name, TDep1 dependency1, TDep2 dependency2, TDep3 dependency3, TDep4 dependency4, TDep5 dependency5, Action<TOptions,TDep1,TDep2,TDep3,TDep4,TDep5> action);

  /// <summary>Invokes the registered initialization `Microsoft.Extensions.Options.PostConfigureOptions.Action` if the `name` matches.</summary>
  /// <param name="name">The name of the options instance being configured.</param>
  /// <param name="options">The options instance to configured.</param>
  public void PostConfigure(string name, TOptions options);

  /// <summary>Configures a `TOptions` instance using the `Microsoft.Extensions.Options.Options.DefaultName`.</summary>
  /// <param name="options">The options instance to configured.</param>
  public void PostConfigure(TOptions options);
}
