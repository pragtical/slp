using System.Diagnostics.Metrics;

/// <summary>A factory for creating `System.Diagnostics.Metrics.Meter` instances.</summary>
public interface IMeterFactory {

  /// <summary>Creates a new `System.Diagnostics.Metrics.Meter` instance.</summary>
  /// <param name="options">The `System.Diagnostics.Metrics.MeterOptions` to use when creating the meter.</param>
  /// <returns>A new `System.Diagnostics.Metrics.Meter` instance.</returns>
  public Meter Create(MeterOptions options);
}
