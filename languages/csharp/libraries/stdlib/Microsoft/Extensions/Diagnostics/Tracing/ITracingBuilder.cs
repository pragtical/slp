using Microsoft.Extensions.Diagnostics.Tracing;

/// <summary>Configures the tracing system by registering `System.Diagnostics.ActivityListener` instances and using rules to determine which `System.Diagnostics.ActivitySource` and `System.Diagnostics.Activity` instances are enabled.</summary>
public interface ITracingBuilder {

  /// <summary>Gets the application service collection that's used by extension methods to register services.</summary>
  public IServiceCollection Services { get; }
}
