using Microsoft.Extensions.Logging;

/// <summary>Defines an alias for `Microsoft.Extensions.Logging.ILoggerProvider` implementation to be used in filtering rules.</summary>
public class ProviderAliasAttribute : Attribute {

  /// <summary>Gets the alias of the provider.</summary>
  public string Alias { get; }

  /// <summary>Creates a new `Microsoft.Extensions.Logging.ProviderAliasAttribute` instance.</summary>
  /// <param name="alias">The alias to set.</param>
  public ProviderAliasAttribute(string alias);
}
