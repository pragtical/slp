using System.Diagnostics.Tracing;

/// <summary>Defines the standard keywords that apply to events.</summary>
public enum EventKeywords {

  /// <summary>All the bits are set to 1, representing every possible group of events.</summary>
  All,

  /// <summary>No filtering on keywords is performed when the event is published.</summary>
  None,

  /// <summary>Attached to all Microsoft telemetry events.</summary>
  MicrosoftTelemetry,

  /// <summary>Attached to all Windows Diagnostics Infrastructure (WDI) context events.</summary>
  WdiContext,

  /// <summary>Attached to all Windows Diagnostics Infrastructure (WDI) diagnostic events.</summary>
  WdiDiagnostic,

  /// <summary>Attached to all Service Quality Mechanism (SQM) events.</summary>
  Sqm,

  /// <summary>Attached to all failed security audit events. Use this keyword only for events in the security log.</summary>
  AuditFailure,

  /// <summary>Attached to transfer events where the related activity ID (correlation ID) is a computed value and is not guaranteed to be unique (that is, it is not a real GUID).</summary>
  CorrelationHint,

  /// <summary>Attached to all successful security audit events. Use this keyword only for events in the security log.</summary>
  AuditSuccess,

  /// <summary>Attached to events that are raised by using the `RaiseEvent` function.</summary>
  EventLogClassic,
}
