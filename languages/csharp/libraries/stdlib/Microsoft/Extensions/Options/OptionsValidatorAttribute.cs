using Microsoft.Extensions.Options;

/// <summary>Triggers the automatic generation of validation members for `Microsoft.Extensions.Options.IValidateOptions` at compile time.</summary>
public class OptionsValidatorAttribute : Attribute {

  /// <summary>Call `new OptionsValidatorAttribute()`.</summary>
  public OptionsValidatorAttribute();
}
