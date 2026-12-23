using System.Diagnostics.Metrics;

/// <summary>Meter is the class responsible for creating and tracking the Instruments.</summary>
public class Meter {

  /// <summary>Gets the Meter name.</summary>
  /// <returns>The Meter name</returns>
  public string Name { get; }

  /// <summary>Gets the Meter version.</summary>
  /// <returns>The Meter version.</returns>
  public string Version { get; }

  /// <summary>Returns the tags associated with the Meter.</summary>
  public IEnumerable<KeyValuePair<string,object>> Tags { get; }

  /// <summary>Returns the Meter scope object.</summary>
  public object Scope { get; }

  /// <summary>Gets the location of a Schema File that can be retrieved using HTTP or HTTPS protocol.</summary>
  public string TelemetrySchemaUrl { get; }

  /// <summary>Create a metrics Counter object.</summary>
  /// <param name="name">The instrument name. Cannot be `null`.</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <returns>A new counter.</returns>
  public Counter<T> CreateCounter<T>(string name, string unit = default, string description = default);

  /// <summary>Creates a metrics Counter object.</summary>
  /// <param name="name">The instrument name. It cannot be `null`.</param>
  /// <param name="unit">An optional instrument unit of measurements.</param>
  /// <param name="description">An optional instrument description.</param>
  /// <param name="tags">The tags to attach to the counter.</param>
  /// <returns>A new counter.</returns>
  public Counter<T> CreateCounter<T>(string name, string unit, string description, IEnumerable<KeyValuePair<string,object>> tags);

  /// <summary>Creates a Gauge instrument, which can be used to record non-additive values.</summary>
  /// <param name="name">The instrument name. cannot be `null`.</param>
  public Gauge<T> CreateGauge<T>(string name);

  /// <summary>Create a metrics Gauge object.</summary>
  /// <param name="name">The instrument name. cannot be `null`.</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <param name="tags">tags to attach to the Gauge.</param>
  public Gauge<T> CreateGauge<T>(string name, string unit = default, string description = default, IEnumerable<KeyValuePair<string,object>> tags = default);

  /// <summary>Create a metrics UpDownCounter object.</summary>
  /// <param name="name">The instrument name. Cannot be `null`.</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <returns>A new up down counter.</returns>
  public UpDownCounter<T> CreateUpDownCounter<T>(string name, string unit = default, string description = default);

  /// <summary>Create a metrics UpDownCounter object.</summary>
  /// <param name="name">The instrument name. Cannot be `null`.</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <param name="tags">tags to attach to the counter.</param>
  /// <returns>A new up down counter.</returns>
  public UpDownCounter<T> CreateUpDownCounter<T>(string name, string unit, string description, IEnumerable<KeyValuePair<string,object>> tags);

  /// <summary>Histogram is an Instrument which can be used to report arbitrary values that are likely to be statistically meaningful. It is intended for statistics such as histograms, summaries, and percentile.</summary>
  /// <param name="name">The instrument name. Cannot be `null`.</param>
  public Histogram<T> CreateHistogram<T>(string name);

  /// <summary>Creates a Histogram, which is an instrument that can be used to report arbitrary values that are likely to be statistically meaningful. It is intended for statistics such as histograms, summaries, and percentiles.</summary>
  /// <param name="name">The instrument name. Cannot be `null`.</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <returns>A new histogram.</returns>
  public Histogram<T> CreateHistogram<T>(string name, string unit, string description);

  /// <summary>Creates an Histogram instance, which is an Instrument that can be used to report arbitrary values that are likely to be statistically meaningful. It is intended for statistics such as histograms, summaries, and percentile.</summary>
  /// <param name="name">The instrument name. It cannot be `null`.</param>
  /// <param name="unit">An optional instrument unit of measurements.</param>
  /// <param name="description">An optional instrument description.</param>
  /// <param name="tags">The tags to attach to the counter.</param>
  /// <returns>A new histogram.</returns>
  public Histogram<T> CreateHistogram<T>(string name, string unit, string description, IEnumerable<KeyValuePair<string,object>> tags);

  /// <summary>Histogram is an Instrument which can be used to report arbitrary values that are likely to be statistically meaningful. It is intended for statistics such as histograms, summaries, and percentile.</summary>
  /// <param name="name">The instrument name. Cannot be `null`.</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <param name="tags">Optional tags to attach to the histogram.</param>
  /// <param name="advice">Optional `System.Diagnostics.Metrics.InstrumentAdvice` to attach to the histogram.</param>
  public Histogram<T> CreateHistogram<T>(string name, string unit = default, string description = default, IEnumerable<KeyValuePair<string,object>> tags = default, InstrumentAdvice<T> advice = default);

  /// <summary>Creates an ObservableCounter, which is an instrument that reports monotonically increasing values when the instrument is being observed.</summary>
  /// <param name="name">The instrument name. Cannot be `null`.</param>
  /// <param name="observeValue">The callback to call to get the measurements when `ObservableCounter{T}.Observe()` is called by `System.Diagnostics.Metrics.MeterListener.RecordObservableInstruments`.</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <returns>A new observable counter.</returns>
  public ObservableCounter<T> CreateObservableCounter<T>(string name, Func<T> observeValue, string unit = default, string description = default);

  /// <summary>Creates an ObservableCounter instance, which is an Instrument that reports monotonically increasing value(s) when the instrument is being observed.</summary>
  /// <param name="name">The instrument name. It cannot be `null`.</param>
  /// <param name="observeValue">The callback to call to get the measurements when the `System.Diagnostics.Metrics.ObservableInstrument.Observe` is called by `System.Diagnostics.Metrics.MeterListener.RecordObservableInstruments`.</param>
  /// <param name="unit">An optional instrument unit of measurements.</param>
  /// <param name="description">An optional instrument description.</param>
  /// <param name="tags">The tags to attach to the counter.</param>
  /// <returns>A new observable counter.</returns>
  public ObservableCounter<T> CreateObservableCounter<T>(string name, Func<T> observeValue, string unit, string description, IEnumerable<KeyValuePair<string,object>> tags);

  /// <summary>Creates an ObservableCounter, which is an instrument that reports monotonically increasing values when the instrument is being observed.</summary>
  /// <param name="name">The instrument name. Cannot be `null`.</param>
  /// <param name="observeValue">The callback to call to get the measurements when `ObservableCounter{T}.Observe()` is called by `System.Diagnostics.Metrics.MeterListener.RecordObservableInstruments`</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <returns>A new observable counter.</returns>
  public ObservableCounter<T> CreateObservableCounter<T>(string name, Func<Measurement<T>> observeValue, string unit = default, string description = default);

  /// <summary>Creates an ObservableCounter instance, which is an Instrument that reports monotonically increasing value(s) when the instrument is being observed.</summary>
  /// <param name="name">The instrument name. It cannot be `null`.</param>
  /// <param name="observeValue">The callback to call to get the measurements when the `System.Diagnostics.Metrics.ObservableInstrument.Observe` is called by `System.Diagnostics.Metrics.MeterListener.RecordObservableInstruments`</param>
  /// <param name="unit">An optional instrument unit of measurements.</param>
  /// <param name="description">An optional instrument description.</param>
  /// <param name="tags">The tags to attach to the counter.</param>
  /// <returns>A new observable counter.</returns>
  public ObservableCounter<T> CreateObservableCounter<T>(string name, Func<Measurement<T>> observeValue, string unit, string description, IEnumerable<KeyValuePair<string,object>> tags);

  /// <summary>Creates an ObservableCounter, which is an instrument that reports monotonically increasing values when the instrument is being observed.</summary>
  /// <param name="name">The instrument name. Cannot be `null`.</param>
  /// <param name="observeValues">The callback to call to get the measurements when `ObservableCounter{T}.Observe()` is called by `System.Diagnostics.Metrics.MeterListener.RecordObservableInstruments`.</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <returns>A new observable counter.</returns>
  public ObservableCounter<T> CreateObservableCounter<T>(string name, Func<IEnumerable<Measurement<T>>> observeValues, string unit = default, string description = default);

  /// <summary>Creates an ObservableCounter instance, which is an Instrument that reports monotonically increasing value(s) when the instrument is being observed.</summary>
  /// <param name="name">The instrument name. It cannot be `null`.</param>
  /// <param name="observeValues">The callback to call to get the measurements when the `System.Diagnostics.Metrics.ObservableInstrument.Observe` is called by `System.Diagnostics.Metrics.MeterListener.RecordObservableInstruments`.</param>
  /// <param name="unit">An optional instrument unit of measurements.</param>
  /// <param name="description">An optional instrument description.</param>
  /// <param name="tags">The tags to attach to the counter.</param>
  /// <returns>A new observable counter.</returns>
  public ObservableCounter<T> CreateObservableCounter<T>(string name, Func<IEnumerable<Measurement<T>>> observeValues, string unit, string description, IEnumerable<KeyValuePair<string,object>> tags);

  /// <summary>Creates an ObservableUpDownCounter object. ObservableUpDownCounter is an Instrument that reports increasing or decreasing values when the instrument is being observed.</summary>
  /// <param name="name">The instrument name. Cannot be `null`.</param>
  /// <param name="observeValue">The callback to call to get the measurements when the `System.Diagnostics.Metrics.ObservableInstrument.Observe` is called by `System.Diagnostics.Metrics.MeterListener.RecordObservableInstruments`.</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <returns>A new observable up down counter.</returns>
  public ObservableUpDownCounter<T> CreateObservableUpDownCounter<T>(string name, Func<T> observeValue, string unit = default, string description = default);

  /// <summary>Create an ObservableUpDownCounter object. ObservableUpDownCounter is an Instrument which reports increasing or decreasing value(s) when the instrument is being observed.</summary>
  /// <param name="name">The instrument name. Cannot be `null`.</param>
  /// <param name="observeValue">The callback to call to get the measurements when the `System.Diagnostics.Metrics.ObservableInstrument.Observe` is called by `System.Diagnostics.Metrics.MeterListener.RecordObservableInstruments`.</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <param name="tags">tags to attach to the counter.</param>
  /// <returns>A new observable up down counter.</returns>
  public ObservableUpDownCounter<T> CreateObservableUpDownCounter<T>(string name, Func<T> observeValue, string unit, string description, IEnumerable<KeyValuePair<string,object>> tags);

  /// <summary>Creates an ObservableUpDownCounter object. ObservableUpDownCounter is an Instrument that reports increasing or decreasing values when the instrument is being observed.</summary>
  /// <param name="name">The instrument name. Cannot be `null`.</param>
  /// <param name="observeValue">The callback to call to get the measurements when the `System.Diagnostics.Metrics.ObservableInstrument.Observe` is called by `System.Diagnostics.Metrics.MeterListener.RecordObservableInstruments`</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <returns>A new observable up down counter.</returns>
  public ObservableUpDownCounter<T> CreateObservableUpDownCounter<T>(string name, Func<Measurement<T>> observeValue, string unit = default, string description = default);

  /// <summary>Create an ObservableUpDownCounter object. ObservableUpDownCounter is an Instrument which reports increasing or decreasing value(s) when the instrument is being observed.</summary>
  /// <param name="name">The instrument name. Cannot be `null`.</param>
  /// <param name="observeValue">The callback to call to get the measurements when the `System.Diagnostics.Metrics.ObservableInstrument.Observe` is called by `System.Diagnostics.Metrics.MeterListener.RecordObservableInstruments`</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <param name="tags">tags to attach to the counter.</param>
  /// <returns>A new observable up down counter.</returns>
  public ObservableUpDownCounter<T> CreateObservableUpDownCounter<T>(string name, Func<Measurement<T>> observeValue, string unit, string description, IEnumerable<KeyValuePair<string,object>> tags);

  /// <summary>Creates an ObservableUpDownCounter object. ObservableUpDownCounter is an Instrument that reports increasing or decreasing values when the instrument is being observed.</summary>
  /// <param name="name">The instrument name. Cannot be `null`.</param>
  /// <param name="observeValues">The callback to call to get the measurements when the `System.Diagnostics.Metrics.ObservableInstrument.Observe` is called by `System.Diagnostics.Metrics.MeterListener.RecordObservableInstruments`.</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <returns>A new observable up down counter.</returns>
  public ObservableUpDownCounter<T> CreateObservableUpDownCounter<T>(string name, Func<IEnumerable<Measurement<T>>> observeValues, string unit = default, string description = default);

  /// <summary>Create an ObservableUpDownCounter object. ObservableUpDownCounter is an Instrument which reports increasing or decreasing value(s) when the instrument is being observed.</summary>
  /// <param name="name">The instrument name. Cannot be `null`.</param>
  /// <param name="observeValues">The callback to call to get the measurements when the `System.Diagnostics.Metrics.ObservableInstrument.Observe` is called by `System.Diagnostics.Metrics.MeterListener.RecordObservableInstruments`.</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <param name="tags">tags to attach to the counter.</param>
  /// <returns>A new observable up down counter.</returns>
  public ObservableUpDownCounter<T> CreateObservableUpDownCounter<T>(string name, Func<IEnumerable<Measurement<T>>> observeValues, string unit, string description, IEnumerable<KeyValuePair<string,object>> tags);

  /// <summary>Creates an ObservableGauge, which is an asynchronous instrument that reports non-additive values when the instrument is being observed.</summary>
  /// <param name="name">The instrument name. Cannot be `null`.</param>
  /// <param name="observeValue">The callback to call to get the measurements when `ObservableCounter{T}.Observe()` is called by `System.Diagnostics.Metrics.MeterListener.RecordObservableInstruments`.</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <returns>A new observable gauge.</returns>
  public ObservableGauge<T> CreateObservableGauge<T>(string name, Func<T> observeValue, string unit = default, string description = default);

  /// <summary>ObservableGauge is an asynchronous Instrument which reports non-additive value(s) (e.g. the room temperature - it makes no sense to report the temperature value from multiple rooms and sum them up) when the instrument is being observed.</summary>
  /// <param name="name">The instrument name. cannot be `null`.</param>
  /// <param name="observeValue">The callback to call to get the measurements when the `System.Diagnostics.Metrics.ObservableInstrument.Observe` is called by `System.Diagnostics.Metrics.MeterListener.RecordObservableInstruments`.</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <param name="tags">tags to attach to the counter.</param>
  /// <returns>A new observable gauge.</returns>
  public ObservableGauge<T> CreateObservableGauge<T>(string name, Func<T> observeValue, string unit, string description, IEnumerable<KeyValuePair<string,object>> tags);

  /// <summary>Creates an ObservableGauge, which is an asynchronous instrument that reports non-additive values when the instrument is being observed.</summary>
  /// <param name="name">The instrument name. Cannot be `null`.</param>
  /// <param name="observeValue">The callback to call to get the measurements when `ObservableCounter{T}.Observe()` is called by `System.Diagnostics.Metrics.MeterListener.RecordObservableInstruments`.</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <returns>A new observable gauge.</returns>
  public ObservableGauge<T> CreateObservableGauge<T>(string name, Func<Measurement<T>> observeValue, string unit = default, string description = default);

  /// <summary>ObservableGauge is an asynchronous Instrument which reports non-additive value(s) (e.g. the room temperature - it makes no sense to report the temperature value from multiple rooms and sum them up) when the instrument is being observed.</summary>
  /// <param name="name">The instrument name. cannot be `null`.</param>
  /// <param name="observeValue">The callback to call to get the measurements when the `System.Diagnostics.Metrics.ObservableInstrument.Observe` is called by `System.Diagnostics.Metrics.MeterListener.RecordObservableInstruments`.</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <param name="tags">tags to attach to the counter.</param>
  /// <returns>A new observable gauge.</returns>
  public ObservableGauge<T> CreateObservableGauge<T>(string name, Func<Measurement<T>> observeValue, string unit, string description, IEnumerable<KeyValuePair<string,object>> tags);

  /// <summary>Creates an ObservableGauge, which is an asynchronous instrument that reports non-additive values when the instrument is being observed.</summary>
  /// <param name="name">The instrument name. Cannot be `null`.</param>
  /// <param name="observeValues">The callback to call to get the measurements when `ObservableCounter{T}.Observe()` is called by `System.Diagnostics.Metrics.MeterListener.RecordObservableInstruments`.</param>
  /// <param name="unit">Optional instrument unit of measurements.</param>
  /// <param name="description">Optional instrument description.</param>
  /// <returns>A new observable gauge.</returns>
  public ObservableGauge<T> CreateObservableGauge<T>(string name, Func<IEnumerable<Measurement<T>>> observeValues, string unit = default, string description = default);

  /// <summary>Creates an ObservableGauge instance, which is an asynchronous Instrument that reports non-additive value(s) when the instrument is being observed.</summary>
  /// <param name="name">The instrument name. It cannot be `null`.</param>
  /// <param name="observeValues">The callback to call to get the measurements when the `System.Diagnostics.Metrics.ObservableInstrument.Observe` is called by `System.Diagnostics.Metrics.MeterListener.RecordObservableInstruments`.</param>
  /// <param name="unit">An optional instrument unit of measurements.</param>
  /// <param name="description">An optional instrument description.</param>
  /// <param name="tags">The tags to attach to the counter.</param>
  /// <returns>A new observable gauge.</returns>
  public ObservableGauge<T> CreateObservableGauge<T>(string name, Func<IEnumerable<Measurement<T>>> observeValues, string unit, string description, IEnumerable<KeyValuePair<string,object>> tags);

  /// <summary>Dispose the Meter which will disable all instruments created by this meter.</summary>
  public void Dispose();

  /// <summary>Initialize a new instance of the Meter using the `System.Diagnostics.Metrics.MeterOptions`.</summary>
  /// <param name="options">The options object that is used to create a meter using its properties.</param>
  public Meter(MeterOptions options);

  /// <summary>Initializes a new instance of `System.Diagnostics.Metrics.Meter` using the specified meter name.</summary>
  /// <param name="name">The Meter name.</param>
  public Meter(string name);

  /// <summary>Initializes a new instance of `System.Diagnostics.Metrics.Meter` using the specified meter name and version.</summary>
  /// <param name="name">The Meter name.</param>
  /// <param name="version">The optional Meter version.</param>
  public Meter(string name, string version);

  /// <summary>Initializes a new instance of the Meter using the meter name and version.</summary>
  /// <param name="name">The Meter name.</param>
  /// <param name="version">The optional Meter version.</param>
  /// <param name="tags">The optional Meter tags.</param>
  /// <param name="scope">The optional Meter scope.</param>
  public Meter(string name, string version, IEnumerable<KeyValuePair<string,object>> tags, object scope = default);
}
