using Microsoft.Extensions.Options;

/// <summary>Implements `Microsoft.Extensions.Options.IOptionsMonitor`.</summary>
public class OptionsMonitor<TOptions> {

  /// <summary>Gets the present value of the options (equivalent to `Get(Options.DefaultName)`).</summary>
  /// <exception cref="T:Microsoft.Extensions.Options.OptionsValidationException">One or more `Microsoft.Extensions.Options.IValidateOptions` return failed `Microsoft.Extensions.Options.ValidateOptionsResult` when validating the `TOptions` instance created.</exception>
  /// <exception cref="T:System.MissingMethodException">The `TOptions` does not have a public parameterless constructor or `TOptions` is `abstract`.</exception>
  public TOptions CurrentValue { get; }

  /// <summary>Initializes a new instance of `Microsoft.Extensions.Options.OptionsMonitor` with the specified factory, sources, and cache.</summary>
  /// <param name="factory">The factory to use to create options.</param>
  /// <param name="sources">The sources used to listen for changes to the options instance.</param>
  /// <param name="cache">The cache used to store options.</param>
  public OptionsMonitor(IOptionsFactory<TOptions> factory, IEnumerable<IOptionsChangeTokenSource<TOptions>> sources, IOptionsMonitorCache<TOptions> cache);

  /// <summary>Removes all change registration subscriptions.</summary>
  public void Dispose();

  /// <summary>Returns a configured `TOptions` instance with the given `name`.</summary>
  /// <param name="name">The name of the `TOptions` instance. If `null`, `Microsoft.Extensions.Options.Options.DefaultName`, which is the empty string, is used.</param>
  /// <returns>The `TOptions` instance that matches the given `name`.</returns>
  /// <exception cref="T:Microsoft.Extensions.Options.OptionsValidationException">One or more `Microsoft.Extensions.Options.IValidateOptions` return failed `Microsoft.Extensions.Options.ValidateOptionsResult` when validating the `TOptions` instance created.</exception>
  /// <exception cref="T:System.MissingMethodException">The `TOptions` does not have a public parameterless constructor or `TOptions` is `abstract`.</exception>
  public TOptions Get(string name);

  /// <summary>Registers a listener to be called whenever `TOptions` changes.</summary>
  /// <param name="listener">The action to be invoked when `TOptions` has changed.</param>
  /// <returns>An `System.IDisposable` that should be disposed to stop listening for changes.</returns>
  public IDisposable OnChange(Action<TOptions,string> listener);
}
