using System.Text.Json.Serialization;

/// <summary>Defines how the `System.Text.Json.JsonSerializer` deals with references on serialization and deserialization.</summary>
public class ReferenceHandler<T> : ReferenceHandler {

  /// <summary>Initializes a new instance of the `System.Text.Json.Serialization.ReferenceHandler` generic class that can create a `System.Text.Json.Serialization.ReferenceResolver` instance of the specified type.</summary>
  public ReferenceHandler();

  /// <summary>Creates a new `System.Text.Json.Serialization.ReferenceResolver` of type `T` used for each serialization call.</summary>
  /// <returns>The new resolver to use for serialization and deserialization.</returns>
  public ReferenceResolver CreateResolver();
}
