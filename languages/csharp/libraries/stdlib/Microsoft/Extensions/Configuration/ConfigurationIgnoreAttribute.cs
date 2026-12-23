using Microsoft.Extensions.Configuration;

/// <summary>Specifies that a configuration property should be excluded from binding.</summary>
public class ConfigurationIgnoreAttribute : Attribute {

  /// <summary>Call `new ConfigurationIgnoreAttribute()`.</summary>
  public ConfigurationIgnoreAttribute();
}
