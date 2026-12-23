using Microsoft.Extensions.Options;

/// <summary>Represents something that configures the `TOptions` type.</summary>
public interface IConfigureNamedOptions<TOptions> {

  /// <summary>Configures a `TOptions` instance.</summary>
  /// <param name="name">The name of the options instance being configured.</param>
  /// <param name="options">The options instance to configure.</param>
  public void Configure(string name, TOptions options);
}
