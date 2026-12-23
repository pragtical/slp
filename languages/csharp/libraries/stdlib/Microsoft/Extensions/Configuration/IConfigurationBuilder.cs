using Microsoft.Extensions.Configuration;

/// <summary>Represents a type used to build application configuration.</summary>
public interface IConfigurationBuilder {

  /// <summary>Gets a key/value collection that can be used to share data between the `Microsoft.Extensions.Configuration.IConfigurationBuilder` and the registered `Microsoft.Extensions.Configuration.IConfigurationSource`s.</summary>
  public IDictionary<string,object> Properties { get; }

  /// <summary>Gets the sources used to obtain configuration values</summary>
  public IList<IConfigurationSource> Sources { get; }

  /// <summary>Adds a new configuration source.</summary>
  /// <param name="source">The configuration source to add.</param>
  /// <returns>The same `Microsoft.Extensions.Configuration.IConfigurationBuilder`.</returns>
  public IConfigurationBuilder Add(IConfigurationSource source);

  /// <summary>Builds an `Microsoft.Extensions.Configuration.IConfiguration` with keys and values from the set of sources registered in `Microsoft.Extensions.Configuration.IConfigurationBuilder.Sources`.</summary>
  /// <returns>An `Microsoft.Extensions.Configuration.IConfigurationRoot` with keys and values from the registered sources.</returns>
  public IConfigurationRoot Build();
}
