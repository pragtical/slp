using Microsoft.Extensions.Options;

/// <summary>Validates options.</summary>
public interface IValidateOptions<TOptions> {

  /// <summary>Validates a specified named options instance (or all if `name` is `null`).</summary>
  /// <param name="name">The name of the options instance being validated.</param>
  /// <param name="options">The options instance.</param>
  /// <returns>The `Microsoft.Extensions.Options.ValidateOptionsResult` result.</returns>
  public ValidateOptionsResult Validate(string name, TOptions options);
}
