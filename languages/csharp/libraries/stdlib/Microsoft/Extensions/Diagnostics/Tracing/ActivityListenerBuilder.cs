using Microsoft.Extensions.Diagnostics.Tracing;

/// <summary>Describes the user-configurable surface of an `System.Diagnostics.ActivityListener` registered with an `Microsoft.Extensions.Diagnostics.Tracing.ITracingBuilder`. The tracing infrastructure consumes the values set on the builder and constructs the underlying `System.Diagnostics.ActivityListener`; subscription to `System.Diagnostics.ActivitySource` instances is controlled entirely by the configuration-driven `Microsoft.Extensions.Diagnostics.Tracing.TracingRule` set.</summary>
public class ActivityListenerBuilder {

  /// <summary>Gets the name used by configuration-based filtering to target rules at this listener.</summary>
  public string Name { get; }

  /// <summary>Gets or sets the callback invoked when an `System.Diagnostics.Activity` is sampled from an `System.Diagnostics.ActivityContext`.</summary>
  public SampleActivity<ActivityContext> Sample { get; set; }

  /// <summary>Gets or sets the callback invoked when an `System.Diagnostics.Activity` is sampled from a parent identifier string.</summary>
  public SampleActivity<string> SampleUsingParentId { get; set; }

  /// <summary>Gets or sets the callback invoked when a sampled `System.Diagnostics.Activity` starts.</summary>
  public Action<Activity> ActivityStarted { get; set; }

  /// <summary>Gets or sets the callback invoked when a sampled `System.Diagnostics.Activity` stops.</summary>
  public Action<Activity> ActivityStopped { get; set; }

  /// <summary>Gets or sets the callback invoked when an exception is recorded on a sampled `System.Diagnostics.Activity`.</summary>
  public ExceptionRecorder ExceptionRecorder { get; set; }
}
