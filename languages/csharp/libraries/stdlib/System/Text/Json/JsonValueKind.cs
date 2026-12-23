using System.Text.Json;

/// <summary>Specifies the data type of a JSON value.</summary>
public enum JsonValueKind {

  /// <summary>There is no value (as distinct from `System.Text.Json.JsonValueKind.Null`).</summary>
  Undefined,

  /// <summary>A JSON object.</summary>
  Object,

  /// <summary>A JSON array.</summary>
  Array,

  /// <summary>A JSON string.</summary>
  String,

  /// <summary>A JSON number.</summary>
  Number,

  /// <summary>The JSON value true.</summary>
  True,

  /// <summary>The JSON value false.</summary>
  False,

  /// <summary>The JSON value null.</summary>
  Null,
}
