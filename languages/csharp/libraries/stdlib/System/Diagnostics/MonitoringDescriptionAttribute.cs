using System.Diagnostics;

/// <summary>Specifies a description for a property or event.</summary>
public class MonitoringDescriptionAttribute : DescriptionAttribute {

  /// <summary>Gets description text associated with the item monitored.</summary>
  /// <returns>An application-defined description.</returns>
  public string Description { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.MonitoringDescriptionAttribute` class, using the specified description.</summary>
  /// <param name="description">The application-defined description text.</param>
  public MonitoringDescriptionAttribute(string description);
}
