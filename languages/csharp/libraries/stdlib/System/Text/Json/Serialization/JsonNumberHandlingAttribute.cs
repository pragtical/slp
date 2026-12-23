using System.Text.Json.Serialization;

/// <summary>When placed on a type, property, or field, indicates what `System.Text.Json.Serialization.JsonNumberHandling` settings should be used when serializing or deserializing numbers.</summary>
public class JsonNumberHandlingAttribute : JsonAttribute {

  /// <summary>Indicates what settings should be used when serializing or deserializing numbers.</summary>
  /// <returns>An object that determines the number serialization and deserialization settings.</returns>
  public JsonNumberHandling Handling { get; }

  /// <summary>Initializes a new instance of `System.Text.Json.Serialization.JsonNumberHandlingAttribute`.</summary>
  /// <param name="handling">A bitwise combination of the enumeration values that specify how number types should be handled when serializing or deserializing.</param>
  public JsonNumberHandlingAttribute(JsonNumberHandling handling);
}
