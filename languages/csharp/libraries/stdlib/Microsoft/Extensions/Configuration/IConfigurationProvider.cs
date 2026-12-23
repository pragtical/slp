using Microsoft.Extensions.Configuration;

/// <summary>Provides configuration key/values for an application.</summary>
public interface IConfigurationProvider {

  /// <summary>Returns the immediate descendant configuration keys for a given parent path based on the data of this `Microsoft.Extensions.Configuration.IConfigurationProvider` and the set of keys returned by all the preceding `Microsoft.Extensions.Configuration.IConfigurationProvider` providers.</summary>
  /// <param name="earlierKeys">The child keys returned by the preceding providers for the same parent path.</param>
  /// <param name="parentPath">The parent path.</param>
  /// <returns>The child keys.</returns>
  public IEnumerable<string> GetChildKeys(IEnumerable<string> earlierKeys, string parentPath);

  /// <summary>Attempts to get an `Microsoft.Extensions.Primitives.IChangeToken` for change tracking.</summary>
  /// <returns>An `Microsoft.Extensions.Primitives.IChangeToken` token if this provider supports change tracking, `null` otherwise.</returns>
  public IChangeToken GetReloadToken();

  /// <summary>Loads configuration values from the source represented by this `Microsoft.Extensions.Configuration.IConfigurationProvider`.</summary>
  public void Load();

  /// <summary>Sets a configuration value for the specified key.</summary>
  /// <param name="key">The key.</param>
  /// <param name="value">The value.</param>
  public void Set(string key, string value);

  /// <summary>Tries to get a configuration value for the specified key.</summary>
  /// <param name="key">The key.</param>
  /// <param name="value">When this method returns, contains the value for the specified key.</param>
  /// <returns>`true` if a value for the specified key was found, otherwise `false`.</returns>
  public bool TryGet(string key, out string value);
}
