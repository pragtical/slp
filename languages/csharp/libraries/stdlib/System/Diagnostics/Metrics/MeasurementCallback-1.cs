using System.Diagnostics.Metrics;

/// <summary>A delegate to represent the Meterlistener callbacks that are used when recording measurements.</summary>
/// <param name="instrument">The instrument that sent the measurement.</param>
/// <param name="measurement">The measurement value.</param>
/// <param name="tags">A span of key-value pair tags associated with the measurement.</param>
/// <param name="state">The state object originally passed to `System.Diagnostics.Metrics.MeterListener.EnableMeasurementEvents(System.Diagnostics.Metrics.Instrument,System.Object)` method.</param>
public class MeasurementCallback<T> : MulticastDelegate {

  /// <summary>Call `new MeasurementCallback(object, method)`.</summary>
  public MeasurementCallback(object object, IntPtr method);

  /// <summary>Call `Invoke(instrument, measurement, tags, state)`.</summary>
  public void Invoke(Instrument instrument, T measurement, ReadOnlySpan<KeyValuePair<string,object>> tags, object state);

  /// <summary>Call `BeginInvoke(instrument, measurement, tags, state, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(Instrument instrument, T measurement, ReadOnlySpan<KeyValuePair<string,object>> tags, object state, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
