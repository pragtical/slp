using System.Text.Json.Serialization;

/// <summary>Determines how `System.Text.Json.JsonSerializer` handles JSON properties that cannot be mapped to a specific .NET member when deserializing object types.</summary>
public enum JsonUnmappedMemberHandling {

  /// <summary>Silently skips any unmapped properties. This is the default behavior.</summary>
  Skip,

  /// <summary>Throws an exception when an unmapped property is encountered.</summary>
  Disallow,
}
