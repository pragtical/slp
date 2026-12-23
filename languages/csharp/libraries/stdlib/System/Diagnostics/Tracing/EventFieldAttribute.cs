using System.Diagnostics.Tracing;

/// <summary>The `System.Diagnostics.Tracing.EventFieldAttribute` is placed on fields of user-defined types that are passed as `System.Diagnostics.Tracing.EventSource` payloads.</summary>
public class EventFieldAttribute : Attribute {

  /// <summary>Gets or sets the value that specifies how to format the value of a user-defined type.</summary>
  /// <returns>The value that specifies how to format the value of a user-defined type.</returns>
  public EventFieldFormat Format { get; set; }

  /// <summary>Gets or sets the user-defined `System.Diagnostics.Tracing.EventFieldTags` value that is required for fields that contain data that isn't one of the supported types.</summary>
  /// <returns>Returns `System.Diagnostics.Tracing.EventFieldTags`.</returns>
  public EventFieldTags Tags { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.Tracing.EventFieldAttribute` class.</summary>
  public EventFieldAttribute();
}
