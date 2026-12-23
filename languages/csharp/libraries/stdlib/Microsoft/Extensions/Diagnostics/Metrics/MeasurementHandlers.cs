using Microsoft.Extensions.Diagnostics.Metrics;

/// <summary>Represents a set of supported measurement types. If a listener does not support a given type, the measurement is skipped.</summary>
public class MeasurementHandlers {

  /// <summary>Gets or sets a `System.Diagnostics.Metrics.MeasurementCallback` for `System.Byte`. If `null`, byte measurements are skipped.</summary>
  public MeasurementCallback<byte> ByteHandler { get; set; }

  /// <summary>Gets or sets a `System.Diagnostics.Metrics.MeasurementCallback` for `System.Int16`. If `null`, short measurements are skipped.</summary>
  public MeasurementCallback<short> ShortHandler { get; set; }

  /// <summary>Gets or sets a `System.Diagnostics.Metrics.MeasurementCallback` for `System.Int32`. If `null`, int measurements are skipped.</summary>
  public MeasurementCallback<int> IntHandler { get; set; }

  /// <summary>Gets or sets a `System.Diagnostics.Metrics.MeasurementCallback` for `System.Int64`. If `null`, long measurements are skipped.</summary>
  public MeasurementCallback<long> LongHandler { get; set; }

  /// <summary>Gets or sets a `System.Diagnostics.Metrics.MeasurementCallback` for `System.Single`. If `null`, float measurements are skipped.</summary>
  public MeasurementCallback<float> FloatHandler { get; set; }

  /// <summary>Gets or sets a `System.Diagnostics.Metrics.MeasurementCallback` for `System.Double`. If `null`, double measurements are skipped.</summary>
  public MeasurementCallback<double> DoubleHandler { get; set; }

  /// <summary>Gets or sets a `System.Diagnostics.Metrics.MeasurementCallback` for `System.Decimal`. If `null`, decimal measurements are skipped.</summary>
  public MeasurementCallback<decimal> DecimalHandler { get; set; }

  /// <summary>Call `new MeasurementHandlers()`.</summary>
  public MeasurementHandlers();
}
