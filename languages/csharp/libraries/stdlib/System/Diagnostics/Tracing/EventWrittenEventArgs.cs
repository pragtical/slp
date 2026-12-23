using System.Diagnostics.Tracing;

/// <summary>Provides data for the `System.Diagnostics.Tracing.EventListener.OnEventWritten(System.Diagnostics.Tracing.EventWrittenEventArgs)` callback.</summary>
public class EventWrittenEventArgs : EventArgs {

  /// <summary>Gets the activity ID on the thread that the event was written to.</summary>
  /// <returns>The activity ID on the thread that the event was written to.</returns>
  public Guid ActivityId { get; }

  /// <summary>Gets the channel for the event.</summary>
  /// <returns>The channel for the event.</returns>
  public EventChannel Channel { get; }

  /// <summary>Gets the event identifier.</summary>
  /// <returns>The event identifier.</returns>
  public int EventId { get; }

  /// <summary>Gets the name of the event.</summary>
  /// <returns>The name of the event.</returns>
  public string EventName { get; }

  /// <summary>Gets the event source object.</summary>
  /// <returns>The event source object.</returns>
  public EventSource EventSource { get; }

  /// <summary>Gets the keywords for the event.</summary>
  /// <returns>The keywords for the event.</returns>
  public EventKeywords Keywords { get; }

  /// <summary>Gets the level of the event.</summary>
  /// <returns>The level of the event.</returns>
  public EventLevel Level { get; }

  /// <summary>Gets the message for the event.</summary>
  /// <returns>The message for the event.</returns>
  public string Message { get; }

  /// <summary>Gets the operation code for the event.</summary>
  /// <returns>The operation code for the event.</returns>
  public EventOpcode Opcode { get; }

  /// <summary>Gets the thread identifier for the OS thread that wrote the event. (.NET Core 2.2 and later only.)</summary>
  /// <returns>The thread identifier for the OS thread that wrote the event.</returns>
  public long OSThreadId { get; }

  /// <summary>Gets the payload for the event.</summary>
  /// <returns>The payload for the event.</returns>
  public ReadOnlyCollection<object> Payload { get; }

  /// <summary>Returns a list of strings that represent the property names of the event.</summary>
  /// <returns>Returns `System.Collections.ObjectModel.ReadOnlyCollection`.</returns>
  public ReadOnlyCollection<string> PayloadNames { get; }

  /// <summary>Gets the identifier of an activity that is related to the activity represented by the current instance.</summary>
  /// <returns>The identifier of the related activity, or `System.Guid.Empty` if there is no related activity.</returns>
  public Guid RelatedActivityId { get; }

  /// <summary>Returns the tags specified in the call to the `System.Diagnostics.Tracing.EventSource.Write(System.String,System.Diagnostics.Tracing.EventSourceOptions)` method.</summary>
  /// <returns>Returns `System.Diagnostics.Tracing.EventTags`.</returns>
  public EventTags Tags { get; }

  /// <summary>Gets the task for the event.</summary>
  /// <returns>The task for the event.</returns>
  public EventTask Task { get; }

  /// <summary>Gets the time that the event was originally generated as a `System.DateTime` timestamp. (.NET Core 2.2 and later only.)</summary>
  /// <returns>The date and time when the event was logged. The system tries to be as precise as possible.</returns>
  public DateTime TimeStamp { get; }

  /// <summary>Gets the version of the event.</summary>
  /// <returns>The version of the event.</returns>
  public byte Version { get; }
}
