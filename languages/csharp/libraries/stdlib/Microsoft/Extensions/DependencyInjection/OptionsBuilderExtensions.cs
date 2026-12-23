using Microsoft.Extensions.DependencyInjection;

/// <summary>Extension methods for adding configuration-related options services to the DI container via `Microsoft.Extensions.Options.OptionsBuilder`.</summary>
public class OptionsBuilderExtensions {

  /// <summary>Enforces options validation check on start rather than at run time.</summary>
  /// <param name="optionsBuilder">The `Microsoft.Extensions.Options.OptionsBuilder` to configure options instance.</param>
  /// <returns>The `Microsoft.Extensions.Options.OptionsBuilder` so that additional calls can be chained.</returns>
  public static OptionsBuilder<TOptions> ValidateOnStart<TOptions>(OptionsBuilder<TOptions> optionsBuilder);
}
