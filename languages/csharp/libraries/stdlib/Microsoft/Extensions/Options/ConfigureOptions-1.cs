using Microsoft.Extensions.Options;

/// <summary>Implementation of `Microsoft.Extensions.Options.IConfigureOptions`.</summary>
public class ConfigureOptions<TOptions> {

  /// <summary>Gets the configuration action.</summary>
  public Action<TOptions> Action { get; }

  /// <summary>Initializes a new instance of `Microsoft.Extensions.Options.ConfigureOptions`.</summary>
  /// <param name="action">The action to register.</param>
  public ConfigureOptions(Action<TOptions> action);

  /// <summary>Invokes the registered configure `Microsoft.Extensions.Options.ConfigureOptions.Action`.</summary>
  /// <param name="options">The options instance to configure.</param>
  public void Configure(TOptions options);
}
