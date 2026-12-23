using System.Diagnostics;

/// <summary>Provides an abstract base class to create new debugging and tracing switches.</summary>
public class Switch {

  /// <summary>Gets the custom switch attributes defined in the application configuration file.</summary>
  /// <returns>A `System.Collections.Specialized.StringDictionary` containing the case-insensitive custom attributes for the trace switch.</returns>
  public StringDictionary Attributes { get; }

  /// <summary>Gets the default value assigned in the constructor.</summary>
  public string DefaultValue { get; }

  /// <summary>Gets a description of the switch.</summary>
  /// <returns>The description of the switch. The default value is an empty string ("").</returns>
  public string Description { get; }

  /// <summary>Gets a name used to identify the switch.</summary>
  /// <returns>The name used to identify the switch. The default value is an empty string ("").</returns>
  public string DisplayName { get; }

  /// <summary>Gets or sets the value of the switch.</summary>
  /// <exception cref="T:System.Configuration.ConfigurationErrorsException">The value is `null`. -or- The value does not consist solely of an optional negative sign followed by a sequence of digits ranging from 0 to 9. -or- The value represents a number less than `System.Int32.MinValue` or greater than `System.Int32.MaxValue`.</exception>
  /// <returns>A string representing the value of the switch.</returns>
  public string Value { get; set; }

  /// <summary>Occurs when a `System.Diagnostics.Switch` needs to be initialized.</summary>
  public static event EventHandler<InitializingSwitchEventArgs> Initializing;

  /// <summary>Refreshes the trace configuration data.</summary>
  public void Refresh();
}
