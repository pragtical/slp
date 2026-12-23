using System.Diagnostics.Tracing;

/// <summary>Specifies configuration options for an event source.</summary>
public enum EventSourceSettings {

  /// <summary>None of the special configuration options are enabled.</summary>
  Default,

  /// <summary>The event source throws an exception when an error occurs.</summary>
  ThrowOnEventWriteErrors,

  /// <summary>The ETW listener should use a manifest-based format when raising events. Setting this option is a directive to the ETW listener should use manifest-based format when raising events. This is the default option when defining a type derived from `System.Diagnostics.Tracing.EventSource` using one of the protected `System.Diagnostics.Tracing.EventSource` constructors.</summary>
  EtwManifestEventFormat,

  /// <summary>The ETW listener should use self-describing event format. This is the default option when creating a new instance of the `System.Diagnostics.Tracing.EventSource` using one of the public `System.Diagnostics.Tracing.EventSource` constructors.</summary>
  EtwSelfDescribingEventFormat,
}
