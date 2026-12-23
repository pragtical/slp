using Microsoft.Extensions.Diagnostics.Metrics;

/// <summary>Represents scopes used by `Microsoft.Extensions.Diagnostics.Metrics.InstrumentRule` to distinguish between meters created via `System.Diagnostics.Metrics.Meter` constructors (`Microsoft.Extensions.Diagnostics.Metrics.MeterScope.Global`) and those created via Dependency Injection with `System.Diagnostics.Metrics.IMeterFactory.Create(System.Diagnostics.Metrics.MeterOptions)` (`Microsoft.Extensions.Diagnostics.Metrics.MeterScope.Local`).</summary>
public enum MeterScope {

  /// <summary>No scope is specified. This field should not be used.</summary>
  None,

  /// <summary>Indicates `System.Diagnostics.Metrics.Meter` instances created via `System.Diagnostics.Metrics.Meter` constructors.</summary>
  Global,

  /// <summary>Indicates `System.Diagnostics.Metrics.Meter` instances created via Dependency Injection with `System.Diagnostics.Metrics.IMeterFactory.Create(System.Diagnostics.Metrics.MeterOptions)`.</summary>
  Local,
}
