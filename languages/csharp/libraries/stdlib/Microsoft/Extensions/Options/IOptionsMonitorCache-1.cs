using Microsoft.Extensions.Options;

/// <summary>Used by `Microsoft.Extensions.Options.IOptionsMonitor` to cache `TOptions` instances.</summary>
public interface IOptionsMonitorCache<TOptions> {

  /// <summary>Clears all options instances from the cache.</summary>
  public void Clear();

  /// <summary>Gets a named options instance, or adds a new instance created with `createOptions`.</summary>
  /// <param name="name">The name of the options instance.</param>
  /// <param name="createOptions">The func used to create the new instance.</param>
  /// <returns>The options instance.</returns>
  public TOptions GetOrAdd(string name, Func<TOptions> createOptions);

  /// <summary>Tries to adds a new option to the cache.</summary>
  /// <param name="name">The name of the options instance.</param>
  /// <param name="options">The options instance.</param>
  /// <returns>`true` if the options instance was added; `false` if the name already exists.</returns>
  public bool TryAdd(string name, TOptions options);

  /// <summary>Tries to remove an options instance.</summary>
  /// <param name="name">The name of the options instance.</param>
  /// <returns>`true` if the options instance was removed; otherwise, `false`.</returns>
  public bool TryRemove(string name);
}
