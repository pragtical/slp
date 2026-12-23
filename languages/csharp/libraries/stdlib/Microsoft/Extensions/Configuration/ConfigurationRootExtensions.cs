using Microsoft.Extensions.Configuration;

/// <summary>Provides extension methods for `Microsoft.Extensions.Configuration.IConfigurationRoot`.</summary>
public class ConfigurationRootExtensions {

  /// <summary>Generates a human-readable view of the configuration showing where each value came from.</summary>
  /// <returns>The debug view.</returns>
  public static string GetDebugView(IConfigurationRoot root);

  /// <summary>Generates a human-readable view of the configuration showing where each value came from.</summary>
  /// <param name="root">The configuration root.</param>
  /// <param name="processValue">The function for processing the value, for example, hiding secrets. Parameters: ConfigurationDebugViewContext: Context of the current configuration item. returns: A string value is used to assign as the Value of the configuration section.</param>
  /// <returns>The debug view.</returns>
  public static string GetDebugView(IConfigurationRoot root, Func<ConfigurationDebugViewContext,string> processValue);
}
