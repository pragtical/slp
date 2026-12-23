using Microsoft.Extensions.Options;

/// <summary>Implementation of `Microsoft.Extensions.Options.IPostConfigureOptions`.</summary>
public class PostConfigureOptions<TOptions> {

  /// <summary>Gets the initialization action.</summary>
  public Action<TOptions> Action { get; }

  /// <summary>Gets the options name.</summary>
  public string Name { get; }

  /// <summary>Creates a new instance of `Microsoft.Extensions.Options.PostConfigureOptions`.</summary>
  /// <param name="name">The name of the options.</param>
  /// <param name="action">The action to register.</param>
  public PostConfigureOptions(string name, Action<TOptions> action);

  /// <summary>Invokes the registered initialization `Microsoft.Extensions.Options.PostConfigureOptions.Action` if the `name` matches.</summary>
  /// <param name="name">The name of the action to invoke.</param>
  /// <param name="options">The options to use in initialization.</param>
  public void PostConfigure(string name, TOptions options);
}
