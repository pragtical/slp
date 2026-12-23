using Microsoft.Extensions.Diagnostics.Metrics;

/// <summary>Listens to metrics emitted from the system.</summary>
public interface IMetricsListener {

  /// <summary>Gets the name of the listener. This is used to identify the listener in the rules configuration.</summary>
  public string Name { get; }

  /// <summary>Called once by the runtime to provide a `Microsoft.Extensions.Diagnostics.Metrics.IObservableInstrumentsSource` used to pull for fresh metrics data.</summary>
  /// <param name="source">A `Microsoft.Extensions.Diagnostics.Metrics.IObservableInstrumentsSource` that can be called to request current metrics.</param>
  public void Initialize(IObservableInstrumentsSource source);

  /// <summary>Called when a new instrument is created and enabled by a matching rule.</summary>
  /// <param name="instrument">The new `System.Diagnostics.Metrics.Instrument`.</param>
  /// <param name="userState">Listener state associated with this instrument. This will be returned to `System.Diagnostics.Metrics.MeasurementCallback` and `Microsoft.Extensions.Diagnostics.Metrics.IMetricsListener.MeasurementsCompleted(System.Diagnostics.Metrics.Instrument,System.Object)`.</param>
  /// <returns>`true` if the listener wants to subscribe to this instrument, otherwise `false`.</returns>
  public bool InstrumentPublished(Instrument instrument, out object userState);

  /// <summary>Called when a instrument is disabled by the producer or a rules change.</summary>
  /// <param name="instrument">The `System.Diagnostics.Metrics.Instrument` being disabled.</param>
  /// <param name="userState">The original listener state returned by `Microsoft.Extensions.Diagnostics.Metrics.IMetricsListener.InstrumentPublished(System.Diagnostics.Metrics.Instrument,System.Object@)`.</param>
  public void MeasurementsCompleted(Instrument instrument, object userState);

  /// <summary>Called once to get the `Microsoft.Extensions.Diagnostics.Metrics.MeasurementHandlers` that will be used to process measurements.</summary>
  /// <returns>The `Microsoft.Extensions.Diagnostics.Metrics.MeasurementHandlers`.</returns>
  public MeasurementHandlers GetMeasurementHandlers();
}
