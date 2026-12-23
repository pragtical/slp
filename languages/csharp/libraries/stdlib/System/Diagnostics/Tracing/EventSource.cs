using System.Diagnostics.Tracing;

/// <summary>Provides the ability to create events for event tracing across platforms.</summary>
public class EventSource {

  /// <summary>Gets any exception that was thrown during the construction of the event source.</summary>
  /// <returns>The exception that was thrown during the construction of the event source, or `null` if no exception was thrown.</returns>
  public Exception ConstructionException { get; }

  /// <summary>Gets the activity ID of the current thread.</summary>
  /// <returns>The activity ID of the current thread.</returns>
  public static Guid CurrentThreadActivityId { get; }

  /// <summary>The unique identifier for the event source.</summary>
  /// <returns>A unique identifier for the event source.</returns>
  public Guid Guid { get; }

  /// <summary>The friendly name of the class that is derived from the event source.</summary>
  /// <returns>The friendly name of the derived class. The default is the simple name of the class.</returns>
  public string Name { get; }

  /// <summary>Gets the settings applied to this event source.</summary>
  /// <returns>The settings applied to this event source.</returns>
  public EventSourceSettings Settings { get; }

  /// <summary>Occurs when a command comes from an event listener.</summary>
  public event EventHandler<EventCommandEventArgs> EventCommandExecuted;

  /// <summary>Creates a new instance of the `System.Diagnostics.Tracing.EventSource` class with the specified name.</summary>
  /// <param name="eventSourceName">The name to apply to the event source. Must not be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`eventSourceName` is `null`.</exception>
  public EventSource(string eventSourceName);

  /// <summary>Creates a new instance of the `System.Diagnostics.Tracing.EventSource` class with the specified name and settings.</summary>
  /// <param name="eventSourceName">The name to apply to the event source. Must not be `null`.</param>
  /// <param name="config">A bitwise combination of the enumeration values that specify the configuration settings to apply to the event source.</param>
  /// <exception cref="T:System.ArgumentNullException">`eventSourceName` is `null`.</exception>
  public EventSource(string eventSourceName, EventSourceSettings config);

  /// <summary>Creates a new instance of the `System.Diagnostics.Tracing.EventSource` class with the specified configuration settings.</summary>
  /// <param name="eventSourceName">The name to apply to the event source. Must not be `null`.</param>
  /// <param name="config">A bitwise combination of the enumeration values that specify the configuration settings to apply to the event source.</param>
  /// <param name="traits">The key-value pairs that specify traits for the event source.</param>
  /// <exception cref="T:System.ArgumentNullException">`eventSourceName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`traits` is not specified in key-value pairs.</exception>
  public EventSource(string eventSourceName, EventSourceSettings config, params string[] traits);

  /// <summary>Call `new EventSource(eventSourceName, eventSourceGuid)`.</summary>
  public EventSource(string eventSourceName, Guid eventSourceGuid);

  /// <summary>Call `new EventSource(eventSourceName, eventSourceGuid, settings, traits)`.</summary>
  public EventSource(string eventSourceName, Guid eventSourceGuid, EventSourceSettings settings, string[] traits = default);

  /// <summary>Releases all resources used by the current instance of the `System.Diagnostics.Tracing.EventSource` class.</summary>
  public void Dispose();

  /// <summary>Returns a string of the XML manifest that is associated with the current event source.</summary>
  /// <param name="eventSourceType">The type of the event source.</param>
  /// <param name="assemblyPathToIncludeInManifest">The path to the assembly file (.dll) to include in the provider element of the manifest.</param>
  /// <returns>The XML data string.</returns>
  public static string GenerateManifest(Type eventSourceType, string assemblyPathToIncludeInManifest);

  /// <summary>Returns a string of the XML manifest that is associated with the current event source.</summary>
  /// <param name="eventSourceType">The type of the event source.</param>
  /// <param name="assemblyPathToIncludeInManifest">The path to the assembly file (.dll) file to include in the provider element of the manifest.</param>
  /// <param name="flags">A bitwise combination of the enumeration values that specify how the manifest is generated.</param>
  /// <returns>The XML data string or `null`.</returns>
  public static string GenerateManifest(Type eventSourceType, string assemblyPathToIncludeInManifest, EventManifestOptions flags);

  /// <summary>Gets the unique identifier for this implementation of the event source.</summary>
  /// <param name="eventSourceType">The type of the event source.</param>
  /// <returns>A unique identifier for this event source type.</returns>
  public static Guid GetGuid(Type eventSourceType);

  /// <summary>Gets the friendly name of the event source.</summary>
  /// <param name="eventSourceType">The type of the event source.</param>
  /// <returns>The friendly name of the event source. The default is the simple name of the class.</returns>
  public static string GetName(Type eventSourceType);

  /// <summary>Gets a snapshot of all the event sources for the application domain.</summary>
  /// <returns>An enumeration of all the event sources in the application domain.</returns>
  public static IEnumerable<EventSource> GetSources();

  /// <summary>Gets the trait value associated with the specified key.</summary>
  /// <param name="key">The key of the trait to get.</param>
  /// <returns>The trait value associated with the specified key. If the key is not found, returns `null`.</returns>
  public string GetTrait(string key);

  /// <summary>Determines whether the current event source is enabled.</summary>
  /// <returns>`true` if the current event source is enabled; otherwise, `false`.</returns>
  public bool IsEnabled();

  /// <summary>Determines whether the current event source that has the specified level and keyword is enabled.</summary>
  /// <param name="level">The level of the event source.</param>
  /// <param name="keywords">The keyword of the event source.</param>
  /// <returns>`true` if the event source is enabled; otherwise, `false`.</returns>
  public bool IsEnabled(EventLevel level, EventKeywords keywords);

  /// <summary>Determines whether the current event source is enabled for events with the specified level, keywords and channel.</summary>
  /// <param name="level">The event level to check. An event source will be considered enabled when its level is greater than or equal to `level`.</param>
  /// <param name="keywords">The event keywords to check.</param>
  /// <param name="channel">The event channel to check.</param>
  /// <returns>`true` if the event source is enabled for the specified event level, keywords and channel; otherwise, `false`. The result of this method is only an approximation of whether a particular event is active. Use it to avoid expensive computation for logging when logging is disabled. Event sources may have additional filtering that determines their activity.</returns>
  public bool IsEnabled(EventLevel level, EventKeywords keywords, EventChannel channel);

  /// <summary>Sends a command to a specified event source.</summary>
  /// <param name="eventSource">The event source to send the command to.</param>
  /// <param name="command">The event command to send.</param>
  /// <param name="commandArguments">The arguments for the event command.</param>
  public static void SendCommand(EventSource eventSource, EventCommand command, IDictionary<string,string> commandArguments);

  /// <summary>Sets the activity ID on the current thread.</summary>
  /// <param name="activityId">The current thread's new activity ID, or `System.Guid.Empty` to indicate that work on the current thread is not associated with any activity.</param>
  public static void SetCurrentThreadActivityId(Guid activityId);

  /// <summary>Sets the activity ID on the current thread, and returns the previous activity ID.</summary>
  /// <param name="activityId">The current thread's new activity ID, or `System.Guid.Empty` to indicate that work on the current thread is not associated with any activity.</param>
  /// <param name="oldActivityThatWillContinue">When this method returns, contains the previous activity ID on the current thread.</param>
  public static void SetCurrentThreadActivityId(Guid activityId, out Guid oldActivityThatWillContinue);

  /// <summary>Obtains a string representation of the current event source instance.</summary>
  /// <returns>The name and unique identifier that identify the current event source.</returns>
  public string ToString();

  /// <summary>Writes an event without fields, but with the specified name and default options.</summary>
  /// <param name="eventName">The name of the event to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`eventName` is `null`.</exception>
  public void Write(string eventName);

  /// <summary>Writes an event without fields, but with the specified name and options.</summary>
  /// <param name="eventName">The name of the event to write.</param>
  /// <param name="options">The options such as level, keywords and operation code for the event.</param>
  /// <exception cref="T:System.ArgumentNullException">`eventName` is `null`.</exception>
  public void Write(string eventName, EventSourceOptions options);

  /// <summary>Writes an event with the specified name, event data and options.</summary>
  /// <param name="eventName">The name of the event.</param>
  /// <param name="options">The event options.</param>
  /// <param name="data">The event data. This type must be an anonymous type or marked with the `System.Diagnostics.Tracing.EventDataAttribute` attribute.</param>
  public void Write<T>(string eventName, EventSourceOptions options, T data);

  /// <summary>Writes an event with the specified name, options, related activity and event data.</summary>
  /// <param name="eventName">The name of the event.</param>
  /// <param name="options">The event options.</param>
  /// <param name="activityId">The ID of the activity associated with the event.</param>
  /// <param name="relatedActivityId">The ID of an associated activity, or `System.Guid.Empty` if there is no associated activity.</param>
  /// <param name="data">The event data. This type must be an anonymous type or marked with the `System.Diagnostics.Tracing.EventDataAttribute` attribute.</param>
  public void Write<T>(string eventName, ref EventSourceOptions options, ref Guid activityId, ref Guid relatedActivityId, ref T data);

  /// <summary>Writes an event with the specified name, options and event data.</summary>
  /// <param name="eventName">The name of the event.</param>
  /// <param name="options">The event options.</param>
  /// <param name="data">The event data. This type must be an anonymous type or marked with the `System.Diagnostics.Tracing.EventDataAttribute` attribute.</param>
  public void Write<T>(string eventName, ref EventSourceOptions options, ref T data);

  /// <summary>Writes an event with the specified name and data.</summary>
  /// <param name="eventName">The name of the event.</param>
  /// <param name="data">The event data. This type must be an anonymous type or marked with the `System.Diagnostics.Tracing.EventDataAttribute` attribute.</param>
  public void Write<T>(string eventName, T data);

  /// <summary>A wrapper type for separating primitive types (for example, int, long, and string) from other types in the EventSource API. This type shouldn't be used directly, but just as implicit conversions when using the WriteEvent API.</summary>
  public struct EventSourcePrimitive {
  }
}
