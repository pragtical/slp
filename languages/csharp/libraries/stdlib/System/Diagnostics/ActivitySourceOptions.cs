using System.Diagnostics;

/// <summary>Options for creating an `System.Diagnostics.ActivitySource`.</summary>
public class ActivitySourceOptions {

  /// <summary>Gets or sets the `System.Diagnostics.ActivitySourceOptions` object name. Cannot be `null`.</summary>
  public string Name { get; set; }

  /// <summary>Gets or sets the `System.Diagnostics.ActivitySourceOptions` version.</summary>
  /// <returns>The `System.Diagnostics.ActivitySourceOptions` version. The default value is the empty string.</returns>
  public string Version { get; set; }

  /// <summary>Gets or sets the optional list of key-value pair tags associated with the `System.Diagnostics.ActivitySourceOptions`.</summary>
  public IEnumerable<KeyValuePair<string,object>> Tags { get; set; }

  /// <summary>Access the `object` property `ActivitySourceOptions.Scope`.</summary>
  public object Scope { get; set; }

  /// <summary>Gets or sets the location of a Schema file that can be retrieved using HTTP or HTTPS protocol.</summary>
  public string TelemetrySchemaUrl { get; set; }

  /// <summary>Constructs a new instance of `System.Diagnostics.ActivitySourceOptions`.</summary>
  /// <param name="name">The name of the `System.Diagnostics.ActivitySourceOptions` object</param>
  public ActivitySourceOptions(string name);
}
