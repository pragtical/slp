using Microsoft.Extensions.Options;

/// <summary>Wraps the options instance.</summary>
public class OptionsWrapper<TOptions> {

  /// <summary>Gets the options instance.</summary>
  public TOptions Value { get; }

  /// <summary>Initializes the wrapper with the options instance to return.</summary>
  /// <param name="options">The options instance to return.</param>
  public OptionsWrapper(TOptions options);
}
