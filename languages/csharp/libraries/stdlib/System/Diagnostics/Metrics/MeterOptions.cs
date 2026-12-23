using System.Diagnostics.Metrics;

/// <summary>The options for creating a `System.Diagnostics.Metrics.Meter`.</summary>
public class MeterOptions {

  /// <summary>The Meter name.</summary>
  public string Name { get; set; }

  /// <summary>The optional Meter version.</summary>
  public string Version { get; set; }

  /// <summary>The optional list of key-value pair tags associated with the Meter.</summary>
  public IEnumerable<KeyValuePair<string,object>> Tags { get; set; }

  /// <summary>The optional opaque object to attach to the Meter. The scope object can be attached to multiple meters for scoping purposes.</summary>
  public object Scope { get; set; }

  /// <summary>Gets the location of a Schema File that can be retrieved using HTTP or HTTPS protocol.</summary>
  public string TelemetrySchemaUrl { get; set; }

  /// <summary>Constructs a new instance of `System.Diagnostics.Metrics.MeterOptions`.</summary>
  /// <param name="name">The Meter name.</param>
  public MeterOptions(string name);
}
