using Microsoft.Extensions.Options;

/// <summary>Helper class for options.</summary>
public class Options {

  /// <summary>The default name used for options instances: "".</summary>
  public static string DefaultName;

  /// <summary>Creates a wrapper around an instance of `TOptions` to return itself as an `Microsoft.Extensions.Options.IOptions`.</summary>
  /// <param name="options">Options object.</param>
  /// <returns>Wrapped options object.</returns>
  public static IOptions<TOptions> Create<TOptions>(TOptions options);
}
