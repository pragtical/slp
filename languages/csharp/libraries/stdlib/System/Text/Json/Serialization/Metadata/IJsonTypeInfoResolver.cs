using System.Text.Json.Serialization.Metadata;

/// <summary>Used to resolve the JSON serialization contract for requested types.</summary>
public interface IJsonTypeInfoResolver {

  /// <summary>Resolves a `System.Text.Json.Serialization.Metadata.JsonTypeInfo` contract for the requested type and options.</summary>
  /// <param name="type">Type to be resolved.</param>
  /// <param name="options">Configuration used when resolving the metadata.</param>
  /// <returns>A `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance matching the requested type, or `null` if no contract could be resolved.</returns>
  public JsonTypeInfo GetTypeInfo(Type type, JsonSerializerOptions options);
}
