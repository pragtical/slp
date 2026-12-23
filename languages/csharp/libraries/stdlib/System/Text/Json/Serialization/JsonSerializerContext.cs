using System.Text.Json.Serialization;

/// <summary>Provides metadata about a set of types that is relevant to JSON serialization.</summary>
public class JsonSerializerContext {

  /// <summary>Gets the run-time specified options of the context. If no options were passed when instantiating the context, then a new instance is bound and returned.</summary>
  public JsonSerializerOptions Options { get; }

  /// <summary>Gets metadata for the specified type.</summary>
  /// <param name="type">The type to fetch metadata for.</param>
  /// <returns>The metadata for the specified type, or `null` if the context has no metadata for the type.</returns>
  public JsonTypeInfo GetTypeInfo(Type type);
}
