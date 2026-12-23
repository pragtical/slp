using System.Diagnostics.Contracts;

/// <summary>Enables you to set contract and tool options at assembly, type, or method granularity.</summary>
public class ContractOptionAttribute : Attribute {

  /// <summary>Gets the category of the option.</summary>
  /// <returns>The category of the option.</returns>
  public string Category { get; }

  /// <summary>Determines if an option is enabled.</summary>
  /// <returns>`true` if the option is enabled; otherwise, `false`.</returns>
  public bool Enabled { get; }

  /// <summary>Gets the setting for the option.</summary>
  /// <returns>The setting for the option.</returns>
  public string Setting { get; }

  /// <summary>Gets the value for the option.</summary>
  /// <returns>The value for the option.</returns>
  public string Value { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.Contracts.ContractOptionAttribute` class by using the provided category, setting, and enable/disable value.</summary>
  /// <param name="category">The category for the option to be set.</param>
  /// <param name="setting">The option setting.</param>
  /// <param name="enabled">`true` to enable the option; `false` to disable the option.</param>
  public ContractOptionAttribute(string category, string setting, bool enabled);

  /// <summary>Initializes a new instance of the `System.Diagnostics.Contracts.ContractOptionAttribute` class by using the provided category, setting, and value.</summary>
  /// <param name="category">The category of the option to be set.</param>
  /// <param name="setting">The option setting.</param>
  /// <param name="value">The value for the setting.</param>
  public ContractOptionAttribute(string category, string setting, string value);
}
