using System.Diagnostics.Tracing;

/// <summary>Specifies a type to be passed to the `System.Diagnostics.Tracing.EventSource.Write(System.String,System.Diagnostics.Tracing.EventSourceOptions,)` method.</summary>
public class EventDataAttribute : Attribute {

  /// <summary>Gets or sets the name to apply to an event if the event type or property is not explicitly named.</summary>
  /// <returns>The name to apply to the event or property.</returns>
  public string Name { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.Tracing.EventDataAttribute` class.</summary>
  public EventDataAttribute();
}
