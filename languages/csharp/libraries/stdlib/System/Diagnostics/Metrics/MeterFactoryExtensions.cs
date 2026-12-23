using System.Diagnostics.Metrics;

/// <summary>Extension methods for `System.Diagnostics.Metrics.Meter` and `System.Diagnostics.Metrics.IMeterFactory`.</summary>
public class MeterFactoryExtensions {

  /// <summary>Creates a `System.Diagnostics.Metrics.Meter` with the specified `name`, `version`, and `tags`.</summary>
  /// <param name="meterFactory">The `System.Diagnostics.Metrics.IMeterFactory` to use to create the `System.Diagnostics.Metrics.Meter`.</param>
  /// <param name="name">The name of the `System.Diagnostics.Metrics.Meter`.</param>
  /// <param name="version">The version of the `System.Diagnostics.Metrics.Meter`.</param>
  /// <param name="tags">The tags to associate with the `System.Diagnostics.Metrics.Meter`.</param>
  /// <returns>A `System.Diagnostics.Metrics.Meter` with the specified `name`, `version`, and `tags`.</returns>
  public static Meter Create(IMeterFactory meterFactory, string name, string version = default, IEnumerable<KeyValuePair<string,object>> tags = default);
}
