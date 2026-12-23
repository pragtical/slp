using Microsoft.Extensions.Configuration;

/// <summary>Represents a source of configuration key/values for an application.</summary>
public interface IConfigurationSource {

  /// <summary>Builds the `Microsoft.Extensions.Configuration.IConfigurationProvider` for this source.</summary>
  /// <param name="builder">The `Microsoft.Extensions.Configuration.IConfigurationBuilder`.</param>
  /// <returns>An `Microsoft.Extensions.Configuration.IConfigurationProvider`</returns>
  public IConfigurationProvider Build(IConfigurationBuilder builder);
}
