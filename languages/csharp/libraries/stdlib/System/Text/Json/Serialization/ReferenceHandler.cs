using System.Text.Json.Serialization;

/// <summary>Defines how the `System.Text.Json.JsonSerializer` deals with references on serialization and deserialization.</summary>
public class ReferenceHandler {

  /// <summary>Gets an object that indicates whether an object is ignored when a reference cycle is detected during serialization.</summary>
  public static ReferenceHandler IgnoreCycles { get; }

  /// <summary>Gets an object that indicates whether metadata properties are honored when JSON objects and arrays are deserialized into reference types, and written when reference types are serialized. This is necessary to create round-trippable JSON from objects that contain cycles or duplicate references.</summary>
  public static ReferenceHandler Preserve { get; }

  /// <summary>Returns the `System.Text.Json.Serialization.ReferenceResolver` used for each serialization call.</summary>
  /// <returns>The resolver to use for serialization and deserialization.</returns>
  public ReferenceResolver CreateResolver();
}
