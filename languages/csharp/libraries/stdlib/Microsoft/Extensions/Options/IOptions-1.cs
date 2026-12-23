using Microsoft.Extensions.Options;

/// <summary>Retrieves configured `TOptions` instances.</summary>
public interface IOptions<TOptions> {

  /// <summary>Gets the default configured `TOptions` instance.</summary>
  public TOptions Value { get; }
}
