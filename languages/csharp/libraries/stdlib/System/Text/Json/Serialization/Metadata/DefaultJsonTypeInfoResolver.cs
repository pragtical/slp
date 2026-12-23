using System.Text.Json.Serialization.Metadata;

/// <summary>Defines the default, reflection-based JSON contract resolver used by System.Text.Json.</summary>
public class DefaultJsonTypeInfoResolver {

  /// <summary>Gets a list of user-defined callbacks that can be used to modify the initial contract.</summary>
  public IList<Action<JsonTypeInfo>> Modifiers { get; }

  /// <summary>Creates a mutable `System.Text.Json.Serialization.Metadata.DefaultJsonTypeInfoResolver` instance.</summary>
  public DefaultJsonTypeInfoResolver();

  /// <summary>Resolves a JSON contract for a given `type` and `options` configuration.</summary>
  /// <param name="type">The type for which to resolve a JSON contract.</param>
  /// <param name="options">A `System.Text.Json.JsonSerializerOptions` instance used to determine contract configuration.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` or `options` is `null`.</exception>
  /// <returns>A `System.Text.Json.Serialization.Metadata.JsonTypeInfo` defining a reflection-derived JSON contract for `type`.</returns>
  public JsonTypeInfo GetTypeInfo(Type type, JsonSerializerOptions options);
}
