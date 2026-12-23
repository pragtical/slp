using Microsoft.Extensions.Options;

/// <summary>Caches `TOptions` instances.</summary>
public class OptionsCache<TOptions> {

  /// <summary>Call `new OptionsCache()`.</summary>
  public OptionsCache();

  /// <summary>Clears all options instances from the cache.</summary>
  public void Clear();

  /// <summary>Gets a named options instance, or adds a new instance created with `createOptions`.</summary>
  /// <param name="name">The name of the options instance.</param>
  /// <param name="createOptions">The function used to create the new instance.</param>
  /// <returns>The options instance.</returns>
  public TOptions GetOrAdd(string name, Func<TOptions> createOptions);

  /// <summary>Tries to adds a new option to the cache.</summary>
  /// <param name="name">The name of the options instance.</param>
  /// <param name="options">The options instance.</param>
  /// <returns>`true` if the option was added; `false` if the name already exists.</returns>
  public bool TryAdd(string name, TOptions options);

  /// <summary>Tries to remove an options instance.</summary>
  /// <param name="name">The name of the options instance.</param>
  /// <returns>`true` if anything was removed; otherwise, `false`.</returns>
  public bool TryRemove(string name);
}
