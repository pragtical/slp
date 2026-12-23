using Microsoft.Extensions.Configuration;

/// <summary>Represents a set of key/value application configuration properties.</summary>
public interface IConfiguration {

  /// <summary>Gets or sets a configuration value.</summary>
  /// <param name="key">The configuration key.</param>
  /// <returns>The configuration value.</returns>
  public string Item { get; set; }

  /// <summary>Gets the immediate descendant configuration sub-sections.</summary>
  /// <returns>The configuration sub-sections.</returns>
  public IEnumerable<IConfigurationSection> GetChildren();

  /// <summary>Returns a `Microsoft.Extensions.Primitives.IChangeToken` that can be used to observe when this configuration is reloaded.</summary>
  /// <returns>An `Microsoft.Extensions.Primitives.IChangeToken` token if this provider supports change tracking; otherwise, `null`.</returns>
  public IChangeToken GetReloadToken();

  /// <summary>Gets a configuration sub-section with the specified key.</summary>
  /// <param name="key">The key of the configuration section.</param>
  /// <returns>The `Microsoft.Extensions.Configuration.IConfigurationSection`.</returns>
  public IConfigurationSection GetSection(string key);
}
