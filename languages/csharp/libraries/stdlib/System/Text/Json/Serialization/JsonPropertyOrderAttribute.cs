using System.Text.Json.Serialization;

/// <summary>Specifies the property order that is present in the JSON when serializing. Lower values are serialized first. If the attribute is not specified, the default value is 0.</summary>
public class JsonPropertyOrderAttribute : JsonAttribute {

  /// <summary>Gets the serialization order of the property.</summary>
  /// <returns>The serialization order of the property.</returns>
  public int Order { get; }

  /// <summary>Initializes a new instance of `System.Text.Json.Serialization.JsonPropertyNameAttribute` with the specified order.</summary>
  /// <param name="order">The order of the property.</param>
  public JsonPropertyOrderAttribute(int order);
}
