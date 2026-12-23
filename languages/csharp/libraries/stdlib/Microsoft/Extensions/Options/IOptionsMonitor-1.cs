using Microsoft.Extensions.Options;

/// <summary>Monitors changes on a `TOptions` instance.</summary>
public interface IOptionsMonitor<TOptions> {

  /// <summary>Gets the current `TOptions` instance with the `Microsoft.Extensions.Options.Options.DefaultName`.</summary>
  public TOptions CurrentValue { get; }

  /// <summary>Returns a configured `TOptions` instance with the given `name`.</summary>
  /// <param name="name">The name of the `TOptions` instance. If `null`, `Microsoft.Extensions.Options.Options.DefaultName`, which is the empty string, is used.</param>
  /// <returns>The `TOptions` instance that matches the given `name`.</returns>
  public TOptions Get(string name);

  /// <summary>Registers a listener to be called whenever a named `TOptions` changes.</summary>
  /// <param name="listener">The action to be invoked when `TOptions` has changed.</param>
  /// <returns>An `System.IDisposable` that should be disposed to stop listening for changes.</returns>
  public IDisposable OnChange(Action<TOptions,string> listener);
}
