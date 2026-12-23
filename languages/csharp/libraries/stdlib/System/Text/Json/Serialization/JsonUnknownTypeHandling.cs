using System.Text.Json.Serialization;

/// <summary>Defines how deserializing a type declared as an `System.Object` is handled during deserialization.</summary>
public enum JsonUnknownTypeHandling {

  /// <summary>A type declared as `System.Object` is deserialized as a `System.Text.Json.Serialization.JsonUnknownTypeHandling.JsonElement`.</summary>
  JsonElement,

  /// <summary>A type declared as `System.Object` is deserialized as a `System.Text.Json.Serialization.JsonUnknownTypeHandling.JsonNode`.</summary>
  JsonNode,
}
