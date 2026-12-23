using Microsoft.Extensions.Options;

/// <summary>Provides synchronous options validation during host startup.</summary>
public interface IStartupValidator {

  /// <summary>Validates options during host startup.</summary>
  /// <exception cref="T:Microsoft.Extensions.Options.OptionsValidationException">One or more `Microsoft.Extensions.Options.IValidateOptions` return failed `Microsoft.Extensions.Options.ValidateOptionsResult` when validating.</exception>
  public void Validate();
}
