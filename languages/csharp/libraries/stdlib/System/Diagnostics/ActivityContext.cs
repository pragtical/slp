using System.Diagnostics;

/// <summary>A representation that conforms to the W3C TraceContext specification. It contains two identifiers: a TraceId and a SpanId, along with a set of common TraceFlags and system-specific TraceState values.</summary>
public struct ActivityContext {

  /// <summary>The trace identifier.</summary>
  /// <returns>The tracing identifier in the context.</returns>
  public ActivityTraceId TraceId { get; }

  /// <summary>The Id of the request as known by the caller.</summary>
  /// <returns>The Span Id in the context.</returns>
  public ActivitySpanId SpanId { get; }

  /// <summary>The flags defined by the W3C standard along with the ID for the activity.</summary>
  /// <returns>The context tracing flags.</returns>
  public ActivityTraceFlags TraceFlags { get; }

  /// <summary>Holds the W3C 'tracestate' header.</summary>
  /// <returns>A string representing the W3C 'tracestate' header.</returns>
  public string TraceState { get; }

  /// <summary>Indicates if the activity context was propagated from a remote parent.</summary>
  /// <returns>`true` if it was propagated from a remote parent; `false` otherwise.</returns>
  public bool IsRemote { get; }

  /// <summary>Construct a new activity context instance using the specified arguments.</summary>
  /// <param name="traceId">A trace identifier.</param>
  /// <param name="spanId">A span identifier.</param>
  /// <param name="traceFlags">Contain details about the trace.</param>
  /// <param name="traceState">Carries system-specific configuration data.</param>
  /// <param name="isRemote">Indicates if the context is propagated from a remote parent.</param>
  public ActivityContext(ActivityTraceId traceId, ActivitySpanId spanId, ActivityTraceFlags traceFlags, string traceState = default, bool isRemote = false);

  /// <summary>Tries to parse the W3C trace context headers to an `System.Diagnostics.ActivityContext` object.</summary>
  /// <param name="traceParent">The W3C trace parent header.</param>
  /// <param name="traceState">The W3C trace state.</param>
  /// <param name="context">When this method returns `true`, the `System.Diagnostics.ActivityContext` object created from the parsing operation.</param>
  /// <returns>`true` if the parsing was successful; `false` otherwise.</returns>
  public static bool TryParse(string traceParent, string traceState, out ActivityContext context);

  /// <summary>Tries to parse the W3C trace context headers to the `System.Diagnostics.ActivityContext` object.</summary>
  /// <param name="traceParent">The W3C trace parent header.</param>
  /// <param name="traceState">The W3C trace state.</param>
  /// <param name="isRemote">`true` to propagate the context from the remote parent; otherwise, `false`.</param>
  /// <param name="context">When this method returns, contains the `System.Diagnostics.ActivityContext` object created from the parsing operation.</param>
  /// <returns>`true` if the operation succeeds; `false` otherwise.</returns>
  public static bool TryParse(string traceParent, string traceState, bool isRemote, out ActivityContext context);

  /// <summary>Parses a W3C trace context headers to an `System.Diagnostics.ActivityContext` object.</summary>
  /// <param name="traceParent">The W3C trace parent header.</param>
  /// <param name="traceState">The trace state.</param>
  /// <exception cref="T:System.ArgumentException">The trace parent is invalid.</exception>
  /// <returns>The `System.Diagnostics.ActivityContext` object created from the parsing operation.</returns>
  public static ActivityContext Parse(string traceParent, string traceState);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="value">The object to compare to this instance.</param>
  /// <returns>`true` if the current object is equal to the `value` parameter; otherwise, `false`.</returns>
  public bool Equals(ActivityContext value);

  /// <summary>Determines whether this instance and a specified `ActivityContext` object have the same value.</summary>
  /// <param name="obj">The object to compare to this instance.</param>
  /// <returns>`true` if the current object is equal to the `obj` parameter; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Provides a hash function for the current `ActivityContext` that's suitable for hashing algorithms and data structures, such as hash tables.</summary>
  /// <returns>A hash code for the current `ActivityContext`.</returns>
  public int GetHashCode();
}
