using System.Timers;

/// <summary>Sets the description that visual designers can display when referencing an event, extender, or property.</summary>
public class TimersDescriptionAttribute : DescriptionAttribute {

  /// <summary>Gets the description that visual designers can display when referencing an event, extender, or property.</summary>
  /// <returns>The description for the event, extender, or property.</returns>
  public string Description { get; }

  /// <summary>Initializes a new instance of the `System.Timers.TimersDescriptionAttribute` class.</summary>
  /// <param name="description">The description to use.</param>
  public TimersDescriptionAttribute(string description);
}
