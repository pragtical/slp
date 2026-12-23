using System.Text.Json.Serialization;

/// <summary>Determines how deserialization handles object creation for fields or properties.</summary>
public class JsonObjectCreationHandlingAttribute : JsonAttribute {

  /// <summary>Gets the configuration to use when deserializing members.</summary>
  public JsonObjectCreationHandling Handling { get; }

  /// <summary>Initializes a new instance of `System.Text.Json.Serialization.JsonObjectCreationHandlingAttribute`.</summary>
  /// <param name="handling">The handling to apply to the current member.</param>
  public JsonObjectCreationHandlingAttribute(JsonObjectCreationHandling handling);
}
