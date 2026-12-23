using System.Text.Json.Serialization;

/// <summary>Specifies the property name that is present in the JSON when serializing and deserializing.</summary>
public class JsonPropertyNameAttribute : JsonAttribute {

  /// <summary>Gets the name of the property.</summary>
  /// <returns>The name of the property.</returns>
  public string Name { get; }

  /// <summary>Initializes a new instance of `System.Text.Json.Serialization.JsonPropertyNameAttribute` with the specified property name.</summary>
  /// <param name="name">The name of the property.</param>
  public JsonPropertyNameAttribute(string name);
}
