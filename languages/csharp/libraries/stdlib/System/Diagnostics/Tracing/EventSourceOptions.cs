using System.Diagnostics.Tracing;

/// <summary>Specifies overrides of default event settings such as the log level, keywords and operation code when the `System.Diagnostics.Tracing.EventSource.Write(System.String,System.Diagnostics.Tracing.EventSourceOptions,)` method is called.</summary>
public struct EventSourceOptions {

  /// <summary>The activity options defined for this event source.</summary>
  /// <returns>Returns `System.Diagnostics.Tracing.EventActivityOptions`.</returns>
  public EventActivityOptions ActivityOptions { get; set; }

  /// <summary>Gets or sets the keywords applied to the event. If this property is not set, the event's keywords will be `None`.</summary>
  /// <returns>The keywords applied to the event, or `None` if no keywords are set.</returns>
  public EventKeywords Keywords { get; set; }

  /// <summary>Gets or sets the event level applied to the event.</summary>
  /// <returns>The event level for the event. If not set, the default is Verbose (5).</returns>
  public EventLevel Level { get; set; }

  /// <summary>Gets or sets the operation code to use for the specified event.</summary>
  /// <returns>The operation code to use for the specified event. If not set, the default is `Info` (0).</returns>
  public EventOpcode Opcode { get; set; }

  /// <summary>The event tags defined for this event source.</summary>
  /// <returns>Returns `System.Diagnostics.Tracing.EventTags`.</returns>
  public EventTags Tags { get; set; }
}
