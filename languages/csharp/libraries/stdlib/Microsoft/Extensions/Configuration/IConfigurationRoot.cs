using Microsoft.Extensions.Configuration;

/// <summary>Represents the root of an `Microsoft.Extensions.Configuration.IConfiguration` hierarchy.</summary>
public interface IConfigurationRoot {

  /// <summary>Gets the `Microsoft.Extensions.Configuration.IConfigurationProvider` providers for this configuration.</summary>
  public IEnumerable<IConfigurationProvider> Providers { get; }

  /// <summary>Forces the configuration values to be reloaded from the underlying `Microsoft.Extensions.Configuration.IConfigurationProvider` providers.</summary>
  public void Reload();
}
