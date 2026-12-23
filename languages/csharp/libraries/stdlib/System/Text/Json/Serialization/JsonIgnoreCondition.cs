using System.Text.Json.Serialization;

/// <summary>Controls how the `System.Text.Json.Serialization.JsonIgnoreAttribute` ignores properties on serialization and deserialization.</summary>
public enum JsonIgnoreCondition {

  /// <summary>Property is always serialized and deserialized, regardless of `System.Text.Json.JsonSerializerOptions.IgnoreNullValues` configuration.</summary>
  Never,

  /// <summary>Property is always ignored.</summary>
  Always,

  /// <summary>Property is ignored only if it equals the default value for its type.</summary>
  WhenWritingDefault,

  /// <summary>Property is ignored if its value is `null`. This is applied only to reference-type properties and fields.</summary>
  WhenWritingNull,

  /// <summary>Property is ignored during serialization</summary>
  WhenWriting,

  /// <summary>Property is ignored during deserialization</summary>
  WhenReading,
}
