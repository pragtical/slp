using Microsoft.Extensions.Configuration;

/// <summary>Provides extension methods for configuration classes.</summary>
public class ConfigurationExtensions {

  /// <summary>Adds a new configuration source.</summary>
  /// <param name="builder">The builder to add to.</param>
  /// <param name="configureSource">Configures the source secrets.</param>
  /// <returns>The `Microsoft.Extensions.Configuration.IConfigurationBuilder`.</returns>
  public static IConfigurationBuilder Add<TSource>(IConfigurationBuilder builder, Action<TSource> configureSource);

  /// <summary>Get the enumeration of key value pairs within the `Microsoft.Extensions.Configuration.IConfiguration`</summary>
  /// <param name="configuration">The configuration to enumerate.</param>
  /// <returns>An enumeration of key value pairs.</returns>
  public static IEnumerable<KeyValuePair<string,string>> AsEnumerable(IConfiguration configuration);

  /// <summary>Get the enumeration of key value pairs within the `Microsoft.Extensions.Configuration.IConfiguration`</summary>
  /// <param name="configuration">The configuration to enumerate.</param>
  /// <param name="makePathsRelative">`true` to trim the current configuration's path from the front of the returned child keys.</param>
  /// <returns>An enumeration of key value pairs.</returns>
  public static IEnumerable<KeyValuePair<string,string>> AsEnumerable(IConfiguration configuration, bool makePathsRelative);

  /// <summary>Determines whether the section has a `Microsoft.Extensions.Configuration.IConfigurationSection.Value` or has children.</summary>
  /// <param name="section">The section to enumerate.</param>
  /// <returns>`true` if the section has values or children; otherwise, `false`.</returns>
  public static bool Exists(IConfigurationSection section);

  /// <summary>Gets the specified connection string from the specified configuration. Shorthand for `GetSection("ConnectionStrings")[name]`.</summary>
  /// <param name="configuration">The configuration to enumerate.</param>
  /// <param name="name">The connection string key.</param>
  /// <returns>The connection string.</returns>
  public static string GetConnectionString(IConfiguration configuration, string name);

  /// <summary>Gets a configuration subsection with the specified key.</summary>
  /// <param name="configuration">The configuration to enumerate.</param>
  /// <param name="key">The key of the configuration section.</param>
  /// <returns>The `Microsoft.Extensions.Configuration.IConfigurationSection`.</returns>
  /// <exception cref="T:System.InvalidOperationException">There is no section with key `key`.</exception>
  public static IConfigurationSection GetRequiredSection(IConfiguration configuration, string key);
}
