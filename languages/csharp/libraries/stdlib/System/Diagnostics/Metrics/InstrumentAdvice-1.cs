using System.Diagnostics.Metrics;

/// <summary>Contains configuration settings advised to be used by metrics consumers when recording measurements for a given `System.Diagnostics.Metrics.Instrument`.</summary>
public class InstrumentAdvice<T> {

  /// <summary>Gets the explicit bucket boundaries advised to be used with histogram instruments.</summary>
  public IReadOnlyList<T> HistogramBucketBoundaries { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.Metrics.InstrumentAdvice` class.</summary>
  public InstrumentAdvice();
}
