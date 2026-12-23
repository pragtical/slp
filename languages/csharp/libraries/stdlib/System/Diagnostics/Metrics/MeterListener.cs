using System.Diagnostics.Metrics;

/// <summary>The MeterListener is class used to listen to the metrics instrument measurements recording.</summary>
public class MeterListener {

  /// <summary>Gets or sets the callback to get notified when an instrument is published.</summary>
  /// <returns>The callback to get notified when an instrument is published.</returns>
  public Action<Instrument,MeterListener> InstrumentPublished { get; set; }

  /// <summary>Gets or sets the callback to get notified when the measurement is stopped on some instrument. This can happen when the Meter or the Listener is disposed or calling `System.Diagnostics.Metrics.MeterListener.Dispose` on the listener.</summary>
  /// <returns>The callback to get notified when the measurement is stopped on some instrument.</returns>
  public Action<Instrument,object> MeasurementsCompleted { get; set; }

  /// <summary>Stops listening to a specific instrument measurement recording.</summary>
  /// <param name="instrument">The instrument to stop listening to.</param>
  /// <returns>The state object originally passed to `System.Diagnostics.Metrics.MeterListener.EnableMeasurementEvents(System.Diagnostics.Metrics.Instrument,System.Object)` method.</returns>
  public object DisableMeasurementEvents(Instrument instrument);

  /// <summary>Disposes the listeners which will stop it from listening to any instrument.</summary>
  public void Dispose();

  /// <summary>Starts listening to a specific instrument measurement recording.</summary>
  /// <param name="instrument">The instrument to listen to.</param>
  /// <param name="state">A state object that will be passed back to the callback getting measurements events.</param>
  public void EnableMeasurementEvents(Instrument instrument, object state = default);

  /// <summary>Initializes a new instance of the `System.Diagnostics.Metrics.MeterListener` class.</summary>
  public MeterListener();

  /// <summary>Calls all Observable instruments that the listener is listening to, and calls `System.Diagnostics.Metrics.MeterListener.SetMeasurementEventCallback(System.Diagnostics.Metrics.MeasurementCallback{})` with every collected measurement.</summary>
  public void RecordObservableInstruments();

  /// <summary>Sets a callback for a specific numeric type to get the measurement recording notification from all instruments that enabled listening and were created with the same specified numeric type. If a measurement of type T is recorded and a callback of type T is registered, that callback will be used.</summary>
  /// <param name="measurementCallback">The callback that can be used to get measurement recording of numeric type T.</param>
  public void SetMeasurementEventCallback<T>(MeasurementCallback<T> measurementCallback);

  /// <summary>Enables the listener to start listening to instruments measurement recording.</summary>
  public void Start();
}
