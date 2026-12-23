using System.Diagnostics;

/// <summary>Represents an event containing a name and a timestamp, as well as an optional list of tags.</summary>
public struct ActivityEvent {

  /// <summary>Gets the activity event name.</summary>
  /// <returns>A string representing the activity event name.</returns>
  public string Name { get; }

  /// <summary>Gets the activity event timestamp.</summary>
  /// <returns>A datetime offset representing the activity event timestamp.</returns>
  public DateTimeOffset Timestamp { get; }

  /// <summary>Gets the collection of tags associated with the event.</summary>
  /// <returns>A key-value pair enumeration containing the tags associated with the event.</returns>
  public IEnumerable<KeyValuePair<string,object>> Tags { get; }

  /// <summary>Initializes a new activity event instance using the specified name and the current time as the event timestamp.</summary>
  /// <param name="name">The event name.</param>
  public ActivityEvent(string name);

  /// <summary>Initializes a new activity event instance using the specified name, timestamp and tags.</summary>
  /// <param name="name">The event name.</param>
  /// <param name="timestamp">The event timestamp. Timestamp must only be used for the events that happened in the past, not at the moment of this call.</param>
  /// <param name="tags">The event tags.</param>
  public ActivityEvent(string name, DateTimeOffset timestamp = default, ActivityTagsCollection tags = default);

  /// <summary>Enumerate the tags attached to this `System.Diagnostics.ActivityEvent` object.</summary>
  /// <returns>`System.Diagnostics.Activity.Enumerator`.</returns>
  public Enumerator<KeyValuePair<string,object>> EnumerateTagObjects();
}
