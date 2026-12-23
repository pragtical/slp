using System.Diagnostics.Metrics;

/// <summary>The base class for all non-observable instruments.</summary>
public class Instrument<T> : Instrument {

  /// <summary>Gets the `System.Diagnostics.Metrics.InstrumentAdvice` associated with the instrument.</summary>
  public InstrumentAdvice<T> Advice { get; }
}
