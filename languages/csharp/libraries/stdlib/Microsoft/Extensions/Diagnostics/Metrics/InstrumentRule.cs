using Microsoft.Extensions.Diagnostics.Metrics;

/// <summary>Contains a set of parameters used to determine which instruments are enabled for which listeners. Unspecified parameters match anything.</summary>
/// <param name="meterName">The `System.Diagnostics.Metrics.Meter.Name` or prefix.</param>
/// <param name="instrumentName">The `System.Diagnostics.Metrics.Instrument.Name`.</param>
/// <param name="listenerName">The `Microsoft.Extensions.Diagnostics.Metrics.IMetricsListener.Name`.</param>
/// <param name="scopes">A bitwise combination of the enumeration values that specifies the scopes to consider.</param>
/// <param name="enable">`true` to enable the matched instrument for this listener; otherwise, `false`.</param>
public class InstrumentRule {

  /// <summary>Gets the `System.Diagnostics.Metrics.Meter.Name`, either an exact match or the longest prefix match. Only full segment matches are considered.</summary>
  public string MeterName { get; }

  /// <summary>Gets the `System.Diagnostics.Metrics.Instrument.Name`, an exact match.</summary>
  public string InstrumentName { get; }

  /// <summary>Gets the `Microsoft.Extensions.Diagnostics.Metrics.IMetricsListener.Name`, an exact match.</summary>
  public string ListenerName { get; }

  /// <summary>Gets the `Microsoft.Extensions.Diagnostics.Metrics.MeterScope`.</summary>
  public MeterScope Scopes { get; }

  /// <summary>Gets a value that indicates whether the instrument should be enabled for the listener.</summary>
  public bool Enable { get; }

  /// <summary>Contains a set of parameters used to determine which instruments are enabled for which listeners. Unspecified parameters match anything.</summary>
  /// <param name="meterName">The `System.Diagnostics.Metrics.Meter.Name` or prefix.</param>
  /// <param name="instrumentName">The `System.Diagnostics.Metrics.Instrument.Name`.</param>
  /// <param name="listenerName">The `Microsoft.Extensions.Diagnostics.Metrics.IMetricsListener.Name`.</param>
  /// <param name="scopes">A bitwise combination of the enumeration values that specifies the scopes to consider.</param>
  /// <param name="enable">`true` to enable the matched instrument for this listener; otherwise, `false`.</param>
  public InstrumentRule(string meterName, string instrumentName, string listenerName, MeterScope scopes, bool enable);
}
