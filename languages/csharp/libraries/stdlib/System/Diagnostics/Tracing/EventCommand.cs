using System.Diagnostics.Tracing;

/// <summary>Describes the command (`System.Diagnostics.Tracing.EventCommandEventArgs.Command` property) that is passed to the `System.Diagnostics.Tracing.EventSource.OnEventCommand(System.Diagnostics.Tracing.EventCommandEventArgs)` callback.</summary>
public enum EventCommand {

  /// <summary>Disable the event.</summary>
  Disable,

  /// <summary>Enable the event.</summary>
  Enable,

  /// <summary>Send the manifest.</summary>
  SendManifest,

  /// <summary>Update the event.</summary>
  Update,
}
