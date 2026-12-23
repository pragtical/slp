using Microsoft.Extensions.Diagnostics.Tracing;

/// <summary>Contains a set of parameters used to determine which activities are enabled for which listeners. An unspecified `Microsoft.Extensions.Diagnostics.Tracing.TracingRule.SourceName` matches all activity sources, an unspecified `Microsoft.Extensions.Diagnostics.Tracing.TracingRule.OperationName` matches all activities within the matching sources, and an unspecified `Microsoft.Extensions.Diagnostics.Tracing.TracingRule.ListenerName` matches all listeners.</summary>
public class TracingRule {

  /// <summary>Gets the `System.Diagnostics.ActivitySource.Name`, either an exact match, the longest prefix match, or a wildcard pattern using a single `*`.</summary>
  public string SourceName { get; }

  /// <summary>Gets the `System.Diagnostics.Activity.OperationName`, an exact match.</summary>
  public string OperationName { get; }

  /// <summary>Gets the `Microsoft.Extensions.Diagnostics.Tracing.ActivityListenerBuilder.Name`, an exact match.</summary>
  public string ListenerName { get; }

  /// <summary>Gets the `Microsoft.Extensions.Diagnostics.Tracing.ActivitySourceScopes`.</summary>
  public ActivitySourceScopes Scopes { get; }

  /// <summary>Gets a value that indicates whether matched activities are enabled for this listener.</summary>
  public bool Enable { get; }

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.Diagnostics.Tracing.TracingRule` class.</summary>
  /// <param name="sourceName">The `System.Diagnostics.ActivitySource.Name`, prefix, or pattern with a single `*` wildcard. A `null` or empty value matches all activity sources.</param>
  /// <param name="operationName">The `System.Diagnostics.Activity.OperationName`, exact match. A `null` or empty value matches all activities within the matching sources.</param>
  /// <param name="listenerName">The `Microsoft.Extensions.Diagnostics.Tracing.ActivityListenerBuilder.Name`. A `null` or empty value matches all listeners.</param>
  /// <param name="scopes">A bitwise combination of the enumeration values that specifies the scopes to consider.</param>
  /// <param name="enable">`true` to enable matched activities for this listener; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">`sourceName` contains more than one `*` wildcard.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`scopes` is `Microsoft.Extensions.Diagnostics.Tracing.ActivitySourceScopes.None`.</exception>
  public TracingRule(string sourceName, string operationName, string listenerName, ActivitySourceScopes scopes, bool enable);
}
