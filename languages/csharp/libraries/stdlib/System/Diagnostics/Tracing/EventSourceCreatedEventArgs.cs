using System.Diagnostics.Tracing;

/// <summary>Provides data for the `System.Diagnostics.Tracing.EventListener.EventSourceCreated` event.</summary>
public class EventSourceCreatedEventArgs : EventArgs {

  /// <summary>Get the event source that is attaching to the listener.</summary>
  /// <returns>The event source that is attaching to the listener.</returns>
  public EventSource EventSource { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.Tracing.EventSourceCreatedEventArgs` class.</summary>
  public EventSourceCreatedEventArgs();
}
