using Microsoft.Extensions.Options;

/// <summary>Implements `Microsoft.Extensions.Options.IOptions` and `Microsoft.Extensions.Options.IOptionsSnapshot`.</summary>
public class OptionsManager<TOptions> {

  /// <summary>Gets the default configured `TOptions` instance (equivalent to `Get(Options.DefaultName)`).</summary>
  public TOptions Value { get; }

  /// <summary>Initializes a new instance with the specified options configurations.</summary>
  /// <param name="factory">The factory to use to create options.</param>
  public OptionsManager(IOptionsFactory<TOptions> factory);

  /// <summary>Returns a configured `TOptions` instance with the given `name`.</summary>
  /// <param name="name">The name of the `TOptions` instance. If `null`, `Microsoft.Extensions.Options.Options.DefaultName`, which is the empty string, is used.</param>
  /// <returns>The `TOptions` instance that matches the given `name`.</returns>
  /// <exception cref="T:Microsoft.Extensions.Options.OptionsValidationException">One or more `Microsoft.Extensions.Options.IValidateOptions` return failed `Microsoft.Extensions.Options.ValidateOptionsResult` when validating the `TOptions` instance created.</exception>
  /// <exception cref="T:System.MissingMethodException">The `TOptions` does not have a public parameterless constructor or `TOptions` is `abstract`.</exception>
  public TOptions Get(string name);
}
