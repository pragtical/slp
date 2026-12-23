using System.Text.Json;

/// <summary>Specifies scenario-based default serialization options that can be used to construct a `System.Text.Json.JsonSerializerOptions` instance.</summary>
public enum JsonSerializerDefaults {

  /// <summary>General-purpose option values. These are the same settings that are applied if a `System.Text.Json.JsonSerializerDefaults` member isn't specified. For information about the default property values that are applied, see JsonSerializerOptions properties.</summary>
  General,

  /// <summary>Option values appropriate to Web-based scenarios. This member implies that: - Property names are treated as case-insensitive. - "camelCase" name formatting should be employed. - Quoted numbers (JSON strings for number properties) are allowed.</summary>
  Web,

  /// <summary>Specifies that stricter policies should be applied when deserializing from JSON.</summary>
  Strict,
}
