using Microsoft.Extensions.Options;

/// <summary>Extension methods for `Microsoft.Extensions.Options.IOptionsMonitor`.</summary>
public class OptionsMonitorExtensions {

  /// <summary>Registers a listener to be called whenever `TOptions` changes.</summary>
  /// <param name="monitor">The IOptionsMonitor.</param>
  /// <param name="listener">The action to be invoked when `TOptions` has changed.</param>
  /// <returns>An object that should be disposed to stop listening for changes.</returns>
  public static IDisposable OnChange<TOptions>(IOptionsMonitor<TOptions> monitor, Action<TOptions> listener);
}
