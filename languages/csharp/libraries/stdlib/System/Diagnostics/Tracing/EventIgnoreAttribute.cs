using System.Diagnostics.Tracing;

/// <summary>Specifies a property should be ignored when writing an event type with the `System.Diagnostics.Tracing.EventSource.Write(System.String,System.Diagnostics.Tracing.EventSourceOptions@,@)` method.</summary>
public class EventIgnoreAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Diagnostics.Tracing.EventIgnoreAttribute` class.</summary>
  public EventIgnoreAttribute();
}
