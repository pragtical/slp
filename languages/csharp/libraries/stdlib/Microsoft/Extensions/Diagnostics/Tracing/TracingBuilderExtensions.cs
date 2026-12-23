using Microsoft.Extensions.Diagnostics.Tracing;

/// <summary>Extension methods for `Microsoft.Extensions.Diagnostics.Tracing.ITracingBuilder` to add or clear `System.Diagnostics.ActivityListener` registrations.</summary>
public class TracingBuilderExtensions {

  /// <summary>Registers a new `System.Diagnostics.ActivityListener` identified by `name` and described by the supplied `configure` callback.</summary>
  /// <param name="builder">The `Microsoft.Extensions.Diagnostics.Tracing.ITracingBuilder`.</param>
  /// <param name="name">A name used by configuration-based filtering to identify this listener for rule matching.</param>
  /// <param name="configure">A callback that configures the delegate properties of the supplied `Microsoft.Extensions.Diagnostics.Tracing.ActivityListenerBuilder`.</param>
  /// <returns>Returns the original `Microsoft.Extensions.Diagnostics.Tracing.ITracingBuilder` for chaining.</returns>
  public static ITracingBuilder AddListener(ITracingBuilder builder, string name, Action<ActivityListenerBuilder> configure);

  /// <summary>Registers a new `System.Diagnostics.ActivityListener` identified by `name` and described by the supplied `configure` callback, which also receives the resolved `System.IServiceProvider`.</summary>
  /// <param name="builder">The `Microsoft.Extensions.Diagnostics.Tracing.ITracingBuilder`.</param>
  /// <param name="name">A name used by configuration-based filtering to identify this listener for rule matching.</param>
  /// <param name="configure">A callback that configures the supplied `Microsoft.Extensions.Diagnostics.Tracing.ActivityListenerBuilder`, with access to the resolved `System.IServiceProvider`.</param>
  /// <returns>Returns the original `Microsoft.Extensions.Diagnostics.Tracing.ITracingBuilder` for chaining.</returns>
  public static ITracingBuilder AddListener(ITracingBuilder builder, string name, Action<IServiceProvider,ActivityListenerBuilder> configure);

  /// <summary>Removes all `Microsoft.Extensions.Diagnostics.Tracing.ActivityListenerBuilder` registrations from the dependency injection container.</summary>
  /// <param name="builder">The `Microsoft.Extensions.Diagnostics.Tracing.ITracingBuilder`.</param>
  /// <returns>Returns the original `Microsoft.Extensions.Diagnostics.Tracing.ITracingBuilder` for chaining.</returns>
  public static ITracingBuilder ClearListeners(ITracingBuilder builder);

  /// <summary>Enables all activities for the given source, operation, listener, and scopes.</summary>
  /// <param name="builder">The `Microsoft.Extensions.Diagnostics.Tracing.ITracingBuilder`.</param>
  /// <param name="sourceName">The `System.Diagnostics.ActivitySource.Name`, prefix, or pattern with a single `*` wildcard. A `null` or empty value matches all activity sources.</param>
  /// <param name="operationName">The `System.Diagnostics.Activity.OperationName`, exact match. A null or empty value matches all activities within the matching sources.</param>
  /// <param name="listenerName">The `Microsoft.Extensions.Diagnostics.Tracing.ActivityListenerBuilder.Name`. A null or empty value matches all listeners.</param>
  /// <param name="scopes">A bitwise combination of the enumeration values that specifies the scopes to consider. Defaults to all scopes.</param>
  /// <returns>The original `Microsoft.Extensions.Diagnostics.Tracing.ITracingBuilder` for chaining.</returns>
  public static ITracingBuilder EnableTracing(ITracingBuilder builder, string sourceName = default, string operationName = default, string listenerName = default, ActivitySourceScopes scopes = 3);

  /// <summary>Enables all activities for the given source, operation, listener, and scopes.</summary>
  /// <param name="options">The `Microsoft.Extensions.Diagnostics.Tracing.TracingOptions`.</param>
  /// <param name="sourceName">The `System.Diagnostics.ActivitySource.Name`, prefix, or pattern with a single `*` wildcard. A `null` or empty value matches all activity sources.</param>
  /// <param name="operationName">The `System.Diagnostics.Activity.OperationName`, exact match. A null or empty value matches all activities within the matching sources.</param>
  /// <param name="listenerName">The `Microsoft.Extensions.Diagnostics.Tracing.ActivityListenerBuilder.Name`. A null or empty value matches all listeners.</param>
  /// <param name="scopes">A bitwise combination of the enumeration values that specifies the scopes to consider. Defaults to all scopes.</param>
  /// <returns>The original `Microsoft.Extensions.Diagnostics.Tracing.TracingOptions` for chaining.</returns>
  public static TracingOptions EnableTracing(TracingOptions options, string sourceName = default, string operationName = default, string listenerName = default, ActivitySourceScopes scopes = 3);

  /// <summary>Disables all activities for the given source, operation, listener, and scopes.</summary>
  /// <param name="builder">The `Microsoft.Extensions.Diagnostics.Tracing.ITracingBuilder`.</param>
  /// <param name="sourceName">The `System.Diagnostics.ActivitySource.Name`, prefix, or pattern with a single `*` wildcard. A `null` or empty value matches all activity sources.</param>
  /// <param name="operationName">The `System.Diagnostics.Activity.OperationName`, exact match. A null or empty value matches all activities within the matching sources.</param>
  /// <param name="listenerName">The `Microsoft.Extensions.Diagnostics.Tracing.ActivityListenerBuilder.Name`. A null or empty value matches all listeners.</param>
  /// <param name="scopes">A bitwise combination of the enumeration values that specifies the scopes to consider. Defaults to all scopes.</param>
  /// <returns>The original `Microsoft.Extensions.Diagnostics.Tracing.ITracingBuilder` for chaining.</returns>
  public static ITracingBuilder DisableTracing(ITracingBuilder builder, string sourceName = default, string operationName = default, string listenerName = default, ActivitySourceScopes scopes = 3);

  /// <summary>Disables all activities for the given source, operation, listener, and scopes.</summary>
  /// <param name="options">The `Microsoft.Extensions.Diagnostics.Tracing.TracingOptions`.</param>
  /// <param name="sourceName">The `System.Diagnostics.ActivitySource.Name`, prefix, or pattern with a single `*` wildcard. A `null` or empty value matches all activity sources.</param>
  /// <param name="operationName">The `System.Diagnostics.Activity.OperationName`, exact match. A null or empty value matches all activities within the matching sources.</param>
  /// <param name="listenerName">The `Microsoft.Extensions.Diagnostics.Tracing.ActivityListenerBuilder.Name`. A null or empty value matches all listeners.</param>
  /// <param name="scopes">A bitwise combination of the enumeration values that specifies the scopes to consider. Defaults to all scopes.</param>
  /// <returns>The original `Microsoft.Extensions.Diagnostics.Tracing.TracingOptions` for chaining.</returns>
  public static TracingOptions DisableTracing(TracingOptions options, string sourceName = default, string operationName = default, string listenerName = default, ActivitySourceScopes scopes = 3);
}
