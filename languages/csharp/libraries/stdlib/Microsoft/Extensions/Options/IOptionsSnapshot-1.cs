using Microsoft.Extensions.Options;

/// <summary>Used to access the value of `TOptions` for the lifetime of a request.</summary>
public interface IOptionsSnapshot<TOptions> {

  /// <summary>Returns a configured `TOptions` instance with the given `name`.</summary>
  /// <param name="name">The name of the `TOptions` instance. If `null`, `Microsoft.Extensions.Options.Options.DefaultName`, which is the empty string, is used.</param>
  /// <returns>The `TOptions` instance that matches the given `name`.</returns>
  public TOptions Get(string name);
}
