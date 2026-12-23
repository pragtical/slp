using System.Diagnostics.Tracing;

/// <summary>Provides methods for enabling and disabling events from event sources.</summary>
public class EventListener {

  /// <summary>Occurs when an event source (`System.Diagnostics.Tracing.EventSource` object) is attached to the dispatcher.</summary>
  public event EventHandler<EventSourceCreatedEventArgs> EventSourceCreated;

  /// <summary>Occurs when an event has been written by an event source (`System.Diagnostics.Tracing.EventSource` object) for which the event listener has enabled events.</summary>
  public event EventHandler<EventWrittenEventArgs> EventWritten;

  /// <summary>Disables all events for the specified event source.</summary>
  /// <param name="eventSource">The event source to disable events for.</param>
  public void DisableEvents(EventSource eventSource);

  /// <summary>Releases the resources used by the current instance of the `System.Diagnostics.Tracing.EventListener` class.</summary>
  public void Dispose();

  /// <summary>Enables events for the specified event source that has the specified verbosity level or lower.</summary>
  /// <param name="eventSource">The event source to enable events for.</param>
  /// <param name="level">The level of events to enable. Using EventLevel.LogAlways includes events of all levels.</param>
  public void EnableEvents(EventSource eventSource, EventLevel level);

  /// <summary>Enables events for the specified event source that has the specified verbosity level or lower, and matching keyword flags.</summary>
  /// <param name="eventSource">The event source to enable events for.</param>
  /// <param name="level">The level of events to enable. Using EventLevel.LogAlways includes events of all levels.</param>
  /// <param name="matchAnyKeyword">The keyword flags necessary to enable the events.</param>
  public void EnableEvents(EventSource eventSource, EventLevel level, EventKeywords matchAnyKeyword);

  /// <summary>Enables events for the specified event source that has the specified verbosity level or lower, matching event keyword flag, and matching arguments.</summary>
  /// <param name="eventSource">The event source to enable events for.</param>
  /// <param name="level">The level of events to enable. Using EventLevel.LogAlways includes events of all levels.</param>
  /// <param name="matchAnyKeyword">The keyword flags necessary to enable the events.</param>
  /// <param name="arguments">The arguments to be matched to enable the events.</param>
  public void EnableEvents(EventSource eventSource, EventLevel level, EventKeywords matchAnyKeyword, IDictionary<string,string> arguments);
}
