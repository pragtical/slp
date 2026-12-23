using Microsoft.Extensions.Diagnostics.Metrics;

/// <summary>Configures the metrics system by registering IMetricsListeners and using rules to determine which metrics are enabled.</summary>
public interface IMetricsBuilder {

  /// <summary>Gets the application service collection that's used by extension methods to register services.</summary>
  public IServiceCollection Services { get; }
}
