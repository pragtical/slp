using Microsoft.Extensions.Options;

/// <summary>Implementation of `Microsoft.Extensions.Options.IOptionsFactory`.</summary>
public class OptionsFactory<TOptions> {

  /// <summary>Initializes a new instance with the specified options configurations.</summary>
  /// <param name="setups">The configuration actions to run.</param>
  /// <param name="postConfigures">The initialization actions to run.</param>
  public OptionsFactory(IEnumerable<IConfigureOptions<TOptions>> setups, IEnumerable<IPostConfigureOptions<TOptions>> postConfigures);

  /// <summary>Initializes a new instance with the specified options configurations.</summary>
  /// <param name="setups">The configuration actions to run.</param>
  /// <param name="postConfigures">The initialization actions to run.</param>
  /// <param name="validations">The validations to run.</param>
  public OptionsFactory(IEnumerable<IConfigureOptions<TOptions>> setups, IEnumerable<IPostConfigureOptions<TOptions>> postConfigures, IEnumerable<IValidateOptions<TOptions>> validations);

  /// <summary>Returns a configured `TOptions` instance with the given `name`.</summary>
  /// <param name="name">The name of the `TOptions` instance to create.</param>
  /// <returns>The created `TOptions` instance with the given `name`.</returns>
  /// <exception cref="T:Microsoft.Extensions.Options.OptionsValidationException">One or more `Microsoft.Extensions.Options.IValidateOptions` return failed `Microsoft.Extensions.Options.ValidateOptionsResult` when validating the `TOptions` instance created.</exception>
  /// <exception cref="T:System.MissingMethodException">The `TOptions` does not have a public parameterless constructor or `TOptions` is `abstract`.</exception>
  public TOptions Create(string name);
}
