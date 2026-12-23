using System.Diagnostics.Metrics;

/// <summary>ObservableInstrument{T} is the base class from which all metrics observable instruments will inherit.</summary>
public class ObservableInstrument<T> : Instrument {

  /// <summary>Gets a value that indicates if the instrument is an observable instrument.</summary>
  /// <returns>`true` if the instrument is metrics-observable; `false` otherwise.</returns>
  public bool IsObservable { get; }
}
