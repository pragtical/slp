using Microsoft.Extensions.Configuration;

/// <summary>Specifies the key name for a configuration property.</summary>
public class ConfigurationKeyNameAttribute : Attribute {

  /// <summary>Gets the key name for a configuration property.</summary>
  public string Name { get; }

  /// <summary>Initializes a new instance of `Microsoft.Extensions.Configuration.ConfigurationKeyNameAttribute`.</summary>
  /// <param name="name">The key name.</param>
  public ConfigurationKeyNameAttribute(string name);
}
