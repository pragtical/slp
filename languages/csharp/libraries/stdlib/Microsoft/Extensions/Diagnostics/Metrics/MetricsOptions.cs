using Microsoft.Extensions.Diagnostics.Metrics;

/// <summary>Represents options for configuring the metrics system.</summary>
public class MetricsOptions {

  /// <summary>Gets a list of instrument rules that identifies which metrics, instruments, and listeners are enabled.</summary>
  public IList<InstrumentRule> Rules { get; }

  /// <summary>Call `new MetricsOptions()`.</summary>
  public MetricsOptions();
}
