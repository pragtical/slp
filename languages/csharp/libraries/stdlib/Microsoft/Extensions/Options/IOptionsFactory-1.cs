using Microsoft.Extensions.Options;

/// <summary>Creates `TOptions` instances.</summary>
public interface IOptionsFactory<TOptions> {

  /// <summary>Returns a configured `TOptions` instance with the given `name`.</summary>
  /// <param name="name">The name of the `TOptions` instance to create.</param>
  /// <returns>The created `TOptions` instance with the given `name`.</returns>
  public TOptions Create(string name);
}
