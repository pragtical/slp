using System.Text.Json.Serialization;

/// <summary>Determines how deserialization will handle object creation for fields or properties.</summary>
public enum JsonObjectCreationHandling {

  /// <summary>A new instance will always be created when deserializing a field or property.</summary>
  Replace,

  /// <summary>Attempt to populate any instances already found on a deserialized field or property.</summary>
  Populate,
}
