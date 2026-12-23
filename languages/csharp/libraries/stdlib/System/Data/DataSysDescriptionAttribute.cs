using System.Data;

/// <summary>Marks a property, event, or extender with a description. Visual designers can display this description when referencing the member.</summary>
public class DataSysDescriptionAttribute : DescriptionAttribute {

  /// <summary>Gets the text for the description.</summary>
  /// <returns>The description string.</returns>
  public string Description { get; }

  /// <summary>Initializes a new instance of the `System.Data.DataSysDescriptionAttribute` class using the specified description string.</summary>
  /// <param name="description">The description string.</param>
  public DataSysDescriptionAttribute(string description);
}
