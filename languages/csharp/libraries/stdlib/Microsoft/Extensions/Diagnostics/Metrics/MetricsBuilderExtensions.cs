using Microsoft.Extensions.Diagnostics.Metrics;

/// <summary>Extension methods for `Microsoft.Extensions.Diagnostics.Metrics.IMetricsBuilder` to add or clear `Microsoft.Extensions.Diagnostics.Metrics.IMetricsListener` registrations, and to enable or disable metrics.</summary>
public class MetricsBuilderExtensions {

  /// <summary>Registers a new `Microsoft.Extensions.Diagnostics.Metrics.IMetricsListener` of type `T`.</summary>
  /// <param name="builder">The `Microsoft.Extensions.Diagnostics.Metrics.IMetricsBuilder`.</param>
  /// <returns>Returns the original `Microsoft.Extensions.Diagnostics.Metrics.IMetricsBuilder` for chaining.</returns>
  public static IMetricsBuilder AddListener<T>(IMetricsBuilder builder);

  /// <summary>Registers a new `Microsoft.Extensions.Diagnostics.Metrics.IMetricsListener` instance.</summary>
  /// <param name="listener">The implementation type of the listener.</param>
  /// <param name="builder">The `Microsoft.Extensions.Diagnostics.Metrics.IMetricsBuilder`.</param>
  /// <returns>Returns the original `Microsoft.Extensions.Diagnostics.Metrics.IMetricsBuilder` for chaining.</returns>
  public static IMetricsBuilder AddListener(IMetricsBuilder builder, IMetricsListener listener);

  /// <summary>Removes all `Microsoft.Extensions.Diagnostics.Metrics.IMetricsListener` registrations from the dependency injection container.</summary>
  /// <param name="builder">The `Microsoft.Extensions.Diagnostics.Metrics.IMetricsBuilder`.</param>
  /// <returns>Returns the original `Microsoft.Extensions.Diagnostics.Metrics.IMetricsBuilder` for chaining.</returns>
  public static IMetricsBuilder ClearListeners(IMetricsBuilder builder);

  /// <summary>Enables all instruments for the given meter, for all registered listeners.</summary>
  /// <param name="builder">The `Microsoft.Extensions.Diagnostics.Metrics.IMetricsBuilder`.</param>
  /// <param name="meterName">The `System.Diagnostics.Metrics.Meter.Name` or prefix. A null value matches all meters.</param>
  /// <returns>The original `Microsoft.Extensions.Diagnostics.Metrics.IMetricsBuilder` for chaining.</returns>
  public static IMetricsBuilder EnableMetrics(IMetricsBuilder builder, string meterName);

  /// <summary>Enables a specified `System.Diagnostics.Metrics.Instrument` for the given `System.Diagnostics.Metrics.Meter` and `Microsoft.Extensions.Diagnostics.Metrics.IMetricsListener`.</summary>
  /// <param name="builder">The `Microsoft.Extensions.Diagnostics.Metrics.IMetricsBuilder`.</param>
  /// <param name="meterName">The `System.Diagnostics.Metrics.Meter.Name` or prefix. A null value matches all meters.</param>
  /// <param name="instrumentName">The `System.Diagnostics.Metrics.Instrument.Name`. A null value matches all instruments.</param>
  /// <param name="listenerName">The `Microsoft.Extensions.Diagnostics.Metrics.IMetricsListener`.Name. A null value matches all listeners.</param>
  /// <param name="scopes">Indicates which meter scopes to consider. Defaults to all scopes.</param>
  /// <returns>The original `Microsoft.Extensions.Diagnostics.Metrics.IMetricsBuilder` for chaining.</returns>
  public static IMetricsBuilder EnableMetrics(IMetricsBuilder builder, string meterName, string instrumentName = default, string listenerName = default, MeterScope scopes = 3);

  /// <summary>Enables all instruments for the given meter, for all registered listeners.</summary>
  /// <param name="options">The `Microsoft.Extensions.Diagnostics.Metrics.MetricsOptions`.</param>
  /// <param name="meterName">The `System.Diagnostics.Metrics.Meter.Name` or prefix. A null value matches all meters.</param>
  /// <returns>The original `Microsoft.Extensions.Diagnostics.Metrics.MetricsOptions` for chaining.</returns>
  public static MetricsOptions EnableMetrics(MetricsOptions options, string meterName);

  /// <summary>Enables a specified `System.Diagnostics.Metrics.Instrument` for the given `System.Diagnostics.Metrics.Meter` and `Microsoft.Extensions.Diagnostics.Metrics.IMetricsListener`.</summary>
  /// <param name="options">The `Microsoft.Extensions.Diagnostics.Metrics.MetricsOptions`.</param>
  /// <param name="meterName">The `System.Diagnostics.Metrics.Meter.Name` or prefix. A null value matches all meters.</param>
  /// <param name="instrumentName">The `System.Diagnostics.Metrics.Instrument.Name`. A null value matches all instruments.</param>
  /// <param name="listenerName">The `Microsoft.Extensions.Diagnostics.Metrics.IMetricsListener`.Name. A null value matches all listeners.</param>
  /// <param name="scopes">Indicates which meter scopes to consider. Default to all scopes.</param>
  /// <returns>The original `Microsoft.Extensions.Diagnostics.Metrics.MetricsOptions` for chaining.</returns>
  public static MetricsOptions EnableMetrics(MetricsOptions options, string meterName, string instrumentName = default, string listenerName = default, MeterScope scopes = 3);

  /// <summary>Disables all instruments for the given meter, for all registered listeners.</summary>
  /// <param name="builder">The `Microsoft.Extensions.Diagnostics.Metrics.IMetricsBuilder`.</param>
  /// <param name="meterName">The `System.Diagnostics.Metrics.Meter.Name` or prefix. A null value matches all meters.</param>
  /// <returns>The original `Microsoft.Extensions.Diagnostics.Metrics.IMetricsBuilder` for chaining.</returns>
  public static IMetricsBuilder DisableMetrics(IMetricsBuilder builder, string meterName);

  /// <summary>Disables a specified `System.Diagnostics.Metrics.Instrument` for the given `System.Diagnostics.Metrics.Meter` and `Microsoft.Extensions.Diagnostics.Metrics.IMetricsListener`.</summary>
  /// <param name="builder">The `Microsoft.Extensions.Diagnostics.Metrics.IMetricsBuilder`.</param>
  /// <param name="meterName">The `System.Diagnostics.Metrics.Meter.Name` or prefix. A null value matches all meters.</param>
  /// <param name="instrumentName">The `System.Diagnostics.Metrics.Instrument.Name`. A null value matches all instruments.</param>
  /// <param name="listenerName">The `Microsoft.Extensions.Diagnostics.Metrics.IMetricsListener`.Name. A null value matches all listeners.</param>
  /// <param name="scopes">Indicates which meter scopes to consider. Defaults to all scopes.</param>
  /// <returns>The original `Microsoft.Extensions.Diagnostics.Metrics.IMetricsBuilder` for chaining.</returns>
  public static IMetricsBuilder DisableMetrics(IMetricsBuilder builder, string meterName, string instrumentName = default, string listenerName = default, MeterScope scopes = 3);

  /// <summary>Disables all instruments for the given meter, for all registered listeners.</summary>
  /// <param name="options">The `Microsoft.Extensions.Diagnostics.Metrics.MetricsOptions`.</param>
  /// <param name="meterName">The `System.Diagnostics.Metrics.Meter.Name` or prefix. A null value matches all meters.</param>
  /// <returns>The original `Microsoft.Extensions.Diagnostics.Metrics.MetricsOptions` for chaining.</returns>
  public static MetricsOptions DisableMetrics(MetricsOptions options, string meterName);

  /// <summary>Disables a specified `System.Diagnostics.Metrics.Instrument` for the given `System.Diagnostics.Metrics.Meter` and `Microsoft.Extensions.Diagnostics.Metrics.IMetricsListener`.</summary>
  /// <param name="options">The `Microsoft.Extensions.Diagnostics.Metrics.MetricsOptions`.</param>
  /// <param name="meterName">The `System.Diagnostics.Metrics.Meter.Name` or prefix. A null value matches all meters.</param>
  /// <param name="instrumentName">The `System.Diagnostics.Metrics.Instrument.Name`. A null value matches all instruments.</param>
  /// <param name="listenerName">The `Microsoft.Extensions.Diagnostics.Metrics.IMetricsListener`.Name. A null value matches all listeners.</param>
  /// <param name="scopes">Indicates which meter scopes to consider. Defaults to all scopes.</param>
  /// <returns>The original `Microsoft.Extensions.Diagnostics.Metrics.MetricsOptions` for chaining.</returns>
  public static MetricsOptions DisableMetrics(MetricsOptions options, string meterName, string instrumentName = default, string listenerName = default, MeterScope scopes = 3);
}
