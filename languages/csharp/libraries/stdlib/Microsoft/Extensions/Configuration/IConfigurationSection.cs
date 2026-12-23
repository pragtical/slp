using Microsoft.Extensions.Configuration;

/// <summary>Represents a section of application configuration values.</summary>
public interface IConfigurationSection {

  /// <summary>Gets the key this section occupies in its parent.</summary>
  public string Key { get; }

  /// <summary>Gets the full path to this section within the `Microsoft.Extensions.Configuration.IConfiguration`.</summary>
  public string Path { get; }

  /// <summary>Gets or sets the section value.</summary>
  public string Value { get; set; }
}
