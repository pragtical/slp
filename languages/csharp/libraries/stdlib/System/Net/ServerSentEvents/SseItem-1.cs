using System.Net.ServerSentEvents;

/// <summary>Represents a server-sent event.</summary>
public struct SseItem<T> {

  /// <summary>Gets the event's payload.</summary>
  public T Data { get; }

  /// <summary>Gets the event's id.</summary>
  /// <exception cref="T:System.ArgumentException">Thrown when the value contains a line break.</exception>
  public string EventId { get; set; }

  /// <summary>Gets the event's type.</summary>
  public string EventType { get; }

  /// <summary>Gets the event's retry interval.</summary>
  public Nullable<TimeSpan> ReconnectionInterval { get; set; }

  /// <summary>Initializes the server-sent event.</summary>
  /// <param name="data">The event's payload.</param>
  /// <param name="eventType">The event's type.</param>
  /// <exception cref="T:System.ArgumentException">Thrown when `eventType` contains a line break.</exception>
  public SseItem(T data, string eventType = default);
}
