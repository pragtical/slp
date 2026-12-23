using System.Diagnostics.Tracing;

/// <summary>Provides the arguments for the `System.Diagnostics.Tracing.EventSource.OnEventCommand(System.Diagnostics.Tracing.EventCommandEventArgs)` callback.</summary>
public class EventCommandEventArgs : EventArgs {

  /// <summary>Gets the array of arguments for the callback.</summary>
  /// <returns>An array of callback arguments.</returns>
  public IDictionary<string,string> Arguments { get; }

  /// <summary>Gets the command for the callback.</summary>
  /// <returns>The callback command.</returns>
  public EventCommand Command { get; }

  /// <summary>Disables the event that have the specified identifier.</summary>
  /// <param name="eventId">The identifier of the event to disable.</param>
  /// <returns>`true` if `eventId` is in range; otherwise, `false`.</returns>
  public bool DisableEvent(int eventId);

  /// <summary>Enables the event that has the specified identifier.</summary>
  /// <param name="eventId">The identifier of the event to enable.</param>
  /// <returns>`true` if `eventId` is in range; otherwise, `false`.</returns>
  public bool EnableEvent(int eventId);
}
