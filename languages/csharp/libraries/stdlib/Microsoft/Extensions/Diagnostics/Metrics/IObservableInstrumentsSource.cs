using Microsoft.Extensions.Diagnostics.Metrics;

/// <summary>An interface registered with each IMetricsListener using `Microsoft.Extensions.Diagnostics.Metrics.IMetricsListener.Initialize(Microsoft.Extensions.Diagnostics.Metrics.IObservableInstrumentsSource)`.</summary>
public interface IObservableInstrumentsSource {

  /// <summary>Requests that the current set of metrics for enabled instruments be sent to the listener's `System.Diagnostics.Metrics.MeasurementCallback` objects.</summary>
  public void RecordObservableInstruments();
}
