using Microsoft.Extensions.Options;

/// <summary>Represents something that configures the `TOptions` type.</summary>
public interface IConfigureOptions<TOptions> {

  /// <summary>Configures a `TOptions` instance.</summary>
  /// <param name="options">The options instance to configure.</param>
  public void Configure(TOptions options);
}
